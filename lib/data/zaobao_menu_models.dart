/// Models for [https://nsdd.zaobao.com/appapi/v2/navigation/menu](https://nsdd.zaobao.com/appapi/v2/navigation/menu)
class NavMenuItem {
  const NavMenuItem({
    required this.code,
    required this.name,
    required this.feed,
    required this.level,
    required this.sort,
    required this.hidden,
    this.targetUrl,
    this.subsection = const [],
  });

  final String code;
  final String name;
  final String feed;
  final int level;
  final int sort;
  final int hidden;
  final String? targetUrl;
  final List<NavMenuItem> subsection;

  factory NavMenuItem.fromJson(Map<String, dynamic> json) {
    final raw = json['subsection'];
    final children = <NavMenuItem>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map<String, dynamic>) {
          children.add(NavMenuItem.fromJson(e));
        }
      }
    }
    return NavMenuItem(
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      feed: json['feed']?.toString() ?? '',
      level: _asInt(json['level']),
      sort: _asInt(json['sort']),
      hidden: _asInt(json['hidden']),
      targetUrl: json['targetUrl']?.toString(),
      subsection: children,
    );
  }

  static int _asInt(Object? v) {
    if (v is int) return v;
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }
}

class MenuApiEnvelope {
  const MenuApiEnvelope({required this.items});

  final List<NavMenuItem> items;

  factory MenuApiEnvelope.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final list = <NavMenuItem>[];
    if (data is List) {
      for (final e in data) {
        if (e is Map<String, dynamic>) {
          list.add(NavMenuItem.fromJson(e));
        }
      }
    }
    return MenuApiEnvelope(items: list);
  }
}
