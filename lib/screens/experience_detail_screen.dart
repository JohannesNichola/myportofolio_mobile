import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/palette.dart';
import 'package:myportofolio_mobile/widgets/attribute_row.dart';
import 'package:myportofolio_mobile/widgets/form_inputs.dart';

/// Detail satu Experience: semua field dari server ditampilkan.
class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    final thumbnail = experience.thumbnail;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Experience Detail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        shape: const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FormHeader(
                  kicker: experience.categoryLabel,
                  title: experience.title,
                ),
                AttributeRow(label: 'Company', value: experience.company),
                AttributeRow(label: 'Period', value: experience.period),
                AttributeRow(
                  label: 'Description',
                  value: experience.description.isEmpty
                      ? '-'
                      : experience.description,
                ),
                AttributeRow(label: 'Stars', value: '${experience.starCount}'),
                if (experience.starredByNames.isNotEmpty)
                  AttributeRow(
                    label: 'Starred by',
                    value: experience.starredByNames,
                  ),
                if (thumbnail != null && thumbnail.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.network(
                      thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
