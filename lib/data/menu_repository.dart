import 'dart:convert';

import 'package:http/http.dart' as http;

import 'zaobao_menu_models.dart';

/// Fetches navigation menu and extracts top horizontal tabs (level-2 items under 首页).
class MenuRepository {
  MenuRepository({http.Client? client}) : _client = client ?? http.Client();

  static const String menuUrl =
      'https://nsdd.zaobao.com/appapi/v2/navigation/menu';

  final http.Client _client;

  /// Returns sorted level-2 subsection entries under the first top-level 「首页」 block.
  Future<List<NavMenuItem>> fetchHomeTopTabs() async {
    final uri = Uri.parse(menuUrl);
    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw MenuRepositoryException(
        'HTTP ${response.statusCode}',
        statusCode: response.statusCode,
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const MenuRepositoryException('Invalid JSON root');
    }
    final code = decoded['code']?.toString();
    if (code != null && code != '200') {
      throw MenuRepositoryException(
        decoded['message']?.toString() ?? 'API error',
      );
    }
    final envelope = MenuApiEnvelope.fromJson(decoded);
    final home = _findHomeRoot(envelope.items);
    if (home == null) {
      return [];
    }
    final tabs = home.subsection
        .where((e) => e.level == 2)
        .toList()
      ..sort((a, b) => a.sort.compareTo(b.sort));
    return tabs;
  }

  NavMenuItem? _findHomeRoot(List<NavMenuItem> roots) {
    for (final item in roots) {
      if (item.name == '首页' && item.level == 1) {
        return item;
      }
    }
    return roots.isNotEmpty ? roots.first : null;
  }

  static const Map<String, String> _headers = {
    'Accept': 'application/json, text/plain, */*',
    'Accept-Language': 'zh-CN,zh;q=0.9',
    'Referer': 'https://www.zaobao.com/',
    'User-Agent':
        'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Mobile Safari/537.36',
  };
}

class MenuRepositoryException implements Exception {
  const MenuRepositoryException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'MenuRepositoryException: $message';
}
