import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

/// Menampilkan [error] lewat SnackBar. Pada status 401 sesi lokal dihapus
/// dan fungsi ini mengembalikan `true` agar pemanggil meminta login ulang.
Future<bool> showApiError(
  ScaffoldMessengerState messenger,
  AuthState auth,
  ApiException error,
) async {
  messenger.hideCurrentSnackBar();
  if (error.statusCode == 401) {
    await auth.logout();
    messenger.showSnackBar(
      const SnackBar(content: Text('Sesi berakhir. Silakan login lagi.')),
    );
    return true;
  }
  messenger.showSnackBar(SnackBar(content: Text(error.message)));
  return false;
}
