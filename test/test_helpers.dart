import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

Future<http.Response> _defaultHandler(http.Request request) async {
  if (request.url.path == '/api/v1/auth/token/') {
    return http.Response('{"token": "abc"}', 200);
  }
  return http.Response('[]', 200);
}

/// Menjalankan aplikasi di layar besar dengan server palsu.
Future<void> pumpApp(WidgetTester tester, {MockClientHandler? handler}) {
  tester.view.physicalSize = const Size(1200, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final client = MockClient(handler ?? _defaultHandler);
  return tester.pumpWidget(MyApp(apiClient: ApiClient(client: client)));
}

/// Mengisi dan mengirim form login yang sedang terbuka.
Future<void> signIn(WidgetTester tester) async {
  await tester.enterText(find.byType(TextFormField).at(0), 'admin');
  await tester.enterText(find.byType(TextFormField).at(1), 'secret');
  await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
  await tester.pumpAndSettle();
}
