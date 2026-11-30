import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/palette.dart';
import 'package:myportofolio_mobile/screens/experience_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/async_states.dart';
import 'package:myportofolio_mobile/widgets/entry_card.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

/// Daftar Experience dari backend. Dapat dilihat tanpa login.
class ExperienceListScreen extends StatefulWidget {
  const ExperienceListScreen({super.key});

  @override
  State<ExperienceListScreen> createState() => _ExperienceListScreenState();
}

class _ExperienceListScreenState extends State<ExperienceListScreen> {
  // Future dibuat sekali di initState agar build() tidak memicu request baru.
  late Future<List<Experience>> _experiences;

  @override
  void initState() {
    super.initState();
    _experiences = context.read<ApiClient>().getExperiences();
  }

  /// Memuat ulang data; dipakai oleh tarik-untuk-refresh dan tombol Retry.
  Future<void> _refresh() async {
    final future = context.read<ApiClient>().getExperiences();
    setState(() {
      _experiences = future;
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
          'Experiences',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        shape: const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      drawer: const LeftDrawer(),
      body: FutureBuilder<List<Experience>>(
        future: _experiences,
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
              child: const EmptyRefreshView(message: 'No experiences found.'),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final experience = items[index];
                return EntryCard(
                  title: experience.title,
                  subtitle:
                      '${experience.company} · '
                      '${experience.categoryLabel} · ${experience.period}',
                  description: experience.description,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExperienceDetailScreen(experience: experience),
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
