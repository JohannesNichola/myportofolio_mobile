import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/palette.dart';
import 'package:myportofolio_mobile/screens/education_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/async_states.dart';
import 'package:myportofolio_mobile/widgets/entry_card.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

/// Daftar Education dari backend. Dapat dilihat tanpa login.
class EducationListScreen extends StatefulWidget {
  const EducationListScreen({super.key});

  @override
  State<EducationListScreen> createState() => _EducationListScreenState();
}

class _EducationListScreenState extends State<EducationListScreen> {
  // Future dibuat sekali di initState agar build() tidak memicu request baru.
  late Future<List<Education>> _educations;

  @override
  void initState() {
    super.initState();
    _educations = context.read<ApiClient>().getEducations();
  }

  /// Memuat ulang data; dipakai oleh tarik-untuk-refresh dan tombol Retry.
  Future<void> _refresh() async {
    final future = context.read<ApiClient>().getEducations();
    setState(() {
      _educations = future;
    });
    try {
      await future;
    } catch (_) {
      // Kesalahan ditampilkan oleh FutureBuilder.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Educations',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        shape: const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Education>>(
        future: _educations,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorRetryView(
              message: '${snapshot.error}',
              onRetry: _refresh,
            );
          }

          final items = snapshot.data!;
          if (items.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: const EmptyRefreshView(message: 'No educations found.'),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final education = items[index];
                return EntryCard(
                  title: education.title,
                  subtitle:
                      '${education.institution} · '
                      '${education.categoryLabel} · ${education.period}',
                  description: education.description,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            EducationDetailScreen(education: education),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
