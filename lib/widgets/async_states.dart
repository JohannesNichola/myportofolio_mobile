import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/palette.dart';

/// Tampilan error untuk daftar, lengkap dengan tombol Retry.
class ErrorRetryView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorRetryView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16.0),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.paper,
              ),
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tampilan daftar kosong. Letakkan di dalam `RefreshIndicator` agar tetap
/// dapat ditarik untuk memuat ulang.
class EmptyRefreshView extends StatelessWidget {
  final String message;

  const EmptyRefreshView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(48.0),
        child: Center(child: Text(message)),
      ),
    );
  }
}
