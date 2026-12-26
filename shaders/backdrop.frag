#version 460 core

#include <flutter/runtime_effect.glsl>

precision highp float;

// The page backdrop. Every movement is a sine of uTime with a whole number of
// cycles per loop, so the loop has no visible seam and the pace never changes.

uniform vec2 uSize;
uniform float uTime;  // 0 to 1 over one loop
uniform float uStyle; // 0: light beams over a fine grid, 1: glowing horizon
uniform float uLight; // 1 in light mode

out vec4 fragColor;

const float TURN = 6.2831853;
const float CELL = 72.0; // grid cell, in logical pixels
const float BEAM_LAPS = 3.0; // sways per loop (whole number)
const float PULSE_LAPS = 7.0; // pulse crossings per loop (whole number)

float hash(vec2 p) {
  p = fract(p * vec2(0.1031, 0.1130));
  p += dot(p, p.yx + 33.33);
  return fract((p.x + p.y) * p.x);
}

// Light travelling along one grid line. along is the position on the line,
// span the line's length and id the line's number. Every pulse moves at the
// same constant pace; only its starting point differs.
float pulse(float along, float span, float id, float seed) {
  float pick = hash(vec2(id, seed));
  float lit = step(0.42, pick); // a little over half of the lines carry one
  float trail = 230.0;
  float lap = span + trail * 2.0;
  float head = fract(uTime * PULSE_LAPS + hash(vec2(id, seed + 3.0))) * lap;
  float behind = head - along;
  float tail = exp(-max(behind, 0.0) / (trail * 0.36)) * step(0.0, behind);
  return lit * tail;
}

vec3 beams(vec2 px, vec2 size, float t) {
  float reach = max(size.y, size.x * 0.55);
  vec2 q = vec2(px.x - 0.5 * size.x, px.y) / reach;

  // Soft rays fanning out from a point above the page.
  float a = atan(q.x, q.y + 0.62);
  float wide = 0.5 + 0.5 * sin(a * 7.0 + t * BEAM_LAPS + 0.6);
  float fine = 0.5 + 0.5 * sin(a * 15.0 - t * BEAM_LAPS + 2.0);
  float ray = wide * 0.65 + wide * fine * 0.35;
  float fall = exp(-1.7 * q.y);
  vec3 tint = mix(vec3(0.10, 0.42, 0.95), vec3(0.40, 0.26, 0.92),
                  smoothstep(-0.75, 0.75, a));
  vec3 color = tint * (0.30 * ray + 0.10) * fall;

  // A crown of light at the top centre.
  color += vec3(0.24, 0.44, 1.0) * 0.20 * exp(-4.5 * length(q * vec2(0.75, 1.3)));

  // The grid: one-pixel lines with slightly brighter crossings.
  vec2 cell = vec2(px.x - 0.5 * size.x, px.y);
  vec2 dist = abs(fract(cell / CELL + 0.5) - 0.5) * CELL;
  vec2 line = 1.0 - smoothstep(0.35, 1.1, dist);
  float mask = exp(-1.9 * length(q * vec2(0.85, 0.95)));
  color += vec3(0.42, 0.60, 1.0) *
      (0.10 * max(line.x, line.y) + 0.24 * line.x * line.y) * mask;

  // Pulses of light flowing down and across the grid.
  vec2 id = floor(cell / CELL + 0.5);
  vec2 near = 1.0 - smoothstep(0.4, 1.7, dist);
  vec2 halo = exp(-dist * dist / 26.0);
  float down = pulse(px.y, size.y, id.x, 11.0);
  float across = pulse(px.x, size.x, id.y, 29.0) * step(0.68, hash(vec2(id.y, 5.0)));
  float flow = down * (near.x * 0.62 + halo.x * 0.13) +
      across * (near.y * 0.50 + halo.y * 0.10);
  color += mix(vec3(0.30, 0.62, 1.0), vec3(0.62, 0.48, 1.0),
               clamp(px.x / size.x, 0.0, 1.0)) * flow * (1.0 - 0.45 * q.y);
  return color;
}

vec3 horizon(vec2 px, vec2 size, float t) {
  float unit = max(size.y, size.x * 0.45);
  vec2 c = vec2(px.x - 0.5 * size.x, px.y - size.y) / unit;

  // The lit edge of a very large sphere rising from the bottom of the page.
  float d = length(c - vec2(0.0, 1.66)) - 1.82;
  float slide = 0.25 * sin(t);
  float spread = exp(-1.3 * (c.x - slide) * (c.x - slide));
  float edge = exp(-abs(d) * 150.0) * 0.42;
  float glow = exp(-max(d, 0.0) * 6.5) * smoothstep(-0.012, 0.004, d) * 0.36;
  vec3 tint = mix(vec3(0.16, 0.50, 1.0), vec3(0.48, 0.32, 1.0),
                  smoothstep(-0.9, 0.9, c.x + slide));
  vec3 color = tint * (edge + glow) * spread;

  vec2 q = vec2(px.x - 0.5 * size.x, px.y) / unit;
  color += vec3(0.10, 0.20, 0.55) * 0.42 *
      exp(-2.6 * length(q * vec2(0.7, 1.0)));
  return color;
}

void main() {
  vec2 px = FlutterFragCoord().xy;
  vec2 uv = px / uSize;
  float t = uTime * TURN;

  vec3 light = uStyle < 0.5 ? beams(px, uSize, t) : horizon(px, uSize, t);
  float mixing = uv.x * 0.6 + uv.y * 0.4;

  vec3 dark = mix(vec3(0.016, 0.027, 0.070), vec3(0.032, 0.028, 0.086), mixing);
  vec3 pale = mix(vec3(0.973, 0.980, 0.988), vec3(0.918, 0.925, 0.976), mixing);

  // In light mode the same shapes tint the page instead of lighting it.
  float peak = max(light.r, max(light.g, light.b));
  vec3 color = mix(dark + light, pale - (vec3(peak) - light) * 0.75, uLight);

  // Half a step of noise, invisible by itself, stops the gradients banding.
  color += (hash(px) - 0.5) / 180.0;
  fragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
