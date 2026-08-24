/// Parses `uplert://` deep links into go_router paths.
abstract final class DeepLinkParser {
  static String? toRoute(String? deepLink) {
    if (deepLink == null || deepLink.isEmpty) return null;
    final uri = Uri.tryParse(deepLink);
    if (uri == null || uri.scheme != 'uplert') return null;

    final segments = [uri.host, ...uri.pathSegments]
        .where((s) => s.isNotEmpty)
        .toList();
    if (segments.isEmpty) return null;

    final resource = segments.first;
    final id = segments.length > 1 ? segments[1] : null;
    if (id == null) return null;

    return switch (resource) {
      'monitors' => '/app/monitors/$id',
      'incidents' => '/app/incidents/$id',
      _ => null,
    };
  }
}
