import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/screens/login_screen.dart';

import 'test_helpers.dart';

void main() {
  final experiences = jsonEncode([
    {
      'id': 'e1',
      'title': 'Backend Intern',
      'company': 'PT Contoh',
      'description': 'Membangun API',
      'category': 'internship',
      'category_display': 'Internship',
      'thumbnail': null,
      'started_at': 'Juni 2025',
      'ended_at': null,
      'is_ongoing': true,
      'star_count': 0,
      'starred_by_names': '',
    },
  ]);

  testWidgets('daftar Experience tampil tanpa login dan item membuka detail', (
    tester,
  ) async {
    await pumpApp(
      tester,
      handler: (request) async => request.url.path == '/api/v1/experiences/'
          ? http.Response(experiences, 200)
          : http.Response('[]', 200),
    );

    await tester.tap(find.text('Experience'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsNothing);
    expect(find.text('Backend Intern'), findsOneWidget);

    await tester.tap(find.text('Backend Intern'));
    await tester.pumpAndSettle();
    expect(find.text('Experience Detail'), findsOneWidget);
  });

  testWidgets('daftar Education kosong menampilkan pesan empty', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Education'));
    await tester.pumpAndSettle();

    expect(find.text('No educations found.'), findsOneWidget);
  });

  testWidgets('error menampilkan Retry yang memuat ulang data', (tester) async {
    var calls = 0;
    await pumpApp(
      tester,
      handler: (request) async {
        if (request.url.path != '/api/v1/experiences/') {
          return http.Response('[]', 200);
        }
        calls++;
        return calls == 1
            ? http.Response('{"detail": "Server error"}', 500)
            : http.Response(experiences, 200);
      },
    );

    await tester.tap(find.text('Experience'));
    await tester.pumpAndSettle();
    expect(find.text('Server error'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Backend Intern'), findsOneWidget);
  });
}
