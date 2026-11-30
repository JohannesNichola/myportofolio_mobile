import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('menampilkan identitas dan semua kartu aksi', (tester) async {
    await pumpApp(tester);

    expect(find.text('2406495930'), findsOneWidget);
    expect(find.text('Johannes Nichola Simatupang'), findsOneWidget);
    expect(find.text('PBP C'), findsOneWidget);

    for (final name in [
      'Experience',
      'Education',
      'Project',
      'Add Experience',
      'Add Education',
      'Add Project',
      'Logout',
    ]) {
      expect(find.text(name), findsOneWidget);
    }
  });

  // Setiap kartu Add meminta login lebih dulu, lalu membuka formulirnya.
  const forms = {
    'Add Experience': 'Add New Experience',
    'Add Education': 'Add New Education',
    'Add Project': 'Add New Project',
  };
  forms.forEach((card, header) {
    testWidgets('kartu $card meminta login lalu membuka formulir', (
      tester,
    ) async {
      await pumpApp(tester);

      await tester.tap(find.text(card));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text(header), findsNothing);

      await signIn(tester);
      expect(find.byType(LoginScreen), findsNothing);
      expect(find.text(header), findsOneWidget);
    });
  });

  testWidgets('menampilkan pesan error saat Simpan dengan input kosong', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Add Experience'));
    await tester.pumpAndSettle();
    await signIn(tester);
    await tester.tap(find.text('Simpan'));
    await tester.pump();

    expect(find.text('Judul pengalaman tidak boleh kosong!'), findsOneWidget);
    expect(find.text('Nama perusahaan tidak boleh kosong!'), findsOneWidget);
    expect(find.text('Deskripsi tidak boleh kosong!'), findsOneWidget);
    expect(find.text('Tanggal mulai wajib dipilih!'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets(
    'drawer meminta login untuk Add Education, Home kembali ke menu',
    (tester) async {
      await pumpApp(tester);

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(Drawer),
          matching: find.text('Add Education'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);

      await signIn(tester);
      expect(find.text('Add New Education'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: find.byType(Drawer), matching: find.text('Home')),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Selamat datang di MyPortfolio Mobile!'),
        findsOneWidget,
      );
    },
  );

  testWidgets('drawer menampilkan Login saat belum masuk', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(Drawer), matching: find.text('Login')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: find.byType(Drawer), matching: find.text('Logout')),
      findsNothing,
    );
  });

  test('setiap kartu aksi punya warna yang berbeda', () {
    final colors = MyHomePage().items.map((item) => item.color).toSet();
    expect(colors.length, MyHomePage().items.length);
  });
}
