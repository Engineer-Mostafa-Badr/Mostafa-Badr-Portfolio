# Mostafa Badr — Portfolio

The source of [mostafabadr.com](https://mostafabadr.com), my portfolio as a Flutter Developer. The whole site is one Flutter web app.

![Mostafa Badr, Flutter Developer](web/og-image.png)

## What is in it

- **Arabic and English**, with the layout fully mirrored for Arabic, and light and dark themes. Both choices are remembered.
- **Links that open the right thing:** `?lang=ar` opens the Arabic site and `?project=saqqar` opens one project.
- **A case window for every project**, with its screens, stack and store links.
- **A backdrop drawn by a fragment shader** (`shaders/backdrop.frag`). It respects the system's "reduce motion" setting.
- **A contact form that explains its errors** and can hand the message over to WhatsApp.
- **A plain HTML copy of the content** in `web/index.html`, for search engines and visitors without JavaScript.

## Built with

Flutter and Dart · `flutter_animate` · `google_fonts` · `font_awesome_flutter` · `http` · `url_launcher` · `web`

## Layout

| Path | Holds |
|---|---|
| `lib/sections/` | One file for each section of the page |
| `lib/widgets/` | Shared pieces: the laptop scene, project panels, dialogs |
| `lib/data/projects_data.dart` | Every project: text, screens and links |
| `lib/utils/app_locale.dart` | All interface text in both languages |
| `lib/core/` | Constants, services and utilities |
| `web/` | HTML shell, CV, icons and response headers |

## Run it

```bash
flutter pub get
flutter run -d chrome
```

## Deploy

Cloudflare serves the committed `build/web` folder and does not build Flutter itself, so build before every push:

```bash
flutter build web --release
git add -A
git commit -m "Describe the change"
git push origin main
```

## Contact

[LinkedIn](https://www.linkedin.com/in/engineer-mostafa-badr/) · [engineermostafabadr@gmail.com](mailto:engineermostafabadr@gmail.com) · [CV (PDF)](web/cv/Mostafa-Badr-CV.pdf)
