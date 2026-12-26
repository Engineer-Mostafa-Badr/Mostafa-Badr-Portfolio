import 'package:web/web.dart' as web;

/// Reads and writes the page's own query string.
///
/// `?project=saqqar` opens one project and `?lang=ar` opens the Arabic site, so
/// either can be sent to someone as a link.
class PageParams {
  const PageParams._();

  static const String project = 'project';
  static const String lang = 'lang';

  static String? read(String name) =>
      Uri.parse(web.window.location.href).queryParameters[name];

  /// Sets [name], or removes it when [value] is null. Replaces the current
  /// history entry, so the visitor's Back button is not affected.
  static void write(String name, String? value) {
    final uri = Uri.parse(web.window.location.href);
    final query = Map<String, String>.of(uri.queryParameters);
    if (value == null) {
      query.remove(name);
    } else {
      query[name] = value;
    }

    final search =
        query.isEmpty ? '' : '?${Uri(queryParameters: query).query}';
    final hash = uri.hasFragment ? '#${uri.fragment}' : '';
    final history = web.window.history;
    history.replaceState(history.state, '', '${uri.path}$search$hash');
  }
}
