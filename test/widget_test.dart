import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:flutter_study_demo/data/menu_repository.dart';
import 'package:flutter_study_demo/ui/news_home_page.dart';

void main() {
  testWidgets('News home loads mocked tabs', (WidgetTester tester) async {
    final mockClient = MockClient((request) async {
      return http.Response(_mockMenuJson, 200, headers: {
        'content-type': 'application/json; charset=utf-8',
      });
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B1F1F)),
          useMaterial3: true,
        ),
        home: NewsHomePage(
          repository: MenuRepository(client: mockClient),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('首页'), findsWidgets);
    expect(find.text('即时'), findsOneWidget);
    expect(find.text('财经'), findsOneWidget);
  });
}

/// Minimal menu payload: level-1 首页 with level-2 tabs (names align with product UI).
const String _mockMenuJson = '''
{
  "code": "200",
  "message": "Success",
  "data": [
    {
      "code": "home-root",
      "name": "首页",
      "feed": "",
      "level": 1,
      "type": "menu",
      "sort": 1,
      "hidden": 0,
      "subsection": [
        {"code": "t1", "name": "首页", "feed": "/homepage", "level": 2, "sort": 1, "hidden": 0, "subsection": []},
        {"code": "t2", "name": "即时", "feed": "/news", "level": 2, "sort": 2, "hidden": 0, "subsection": []},
        {"code": "t3", "name": "新闻", "feed": "/news", "level": 2, "sort": 3, "hidden": 0, "subsection": []},
        {"code": "t4", "name": "观点", "feed": "/forum", "level": 2, "sort": 4, "hidden": 0, "subsection": []},
        {"code": "t5", "name": "专题", "feed": "/special", "level": 2, "sort": 5, "hidden": 0, "subsection": []},
        {"code": "t6", "name": "财经", "feed": "/finance", "level": 2, "sort": 6, "hidden": 0, "subsection": []}
      ]
    }
  ]
}
''';
