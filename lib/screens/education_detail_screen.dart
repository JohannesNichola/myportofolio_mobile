import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/palette.dart';
import 'package:myportofolio_mobile/widgets/attribute_row.dart';
import 'package:myportofolio_mobile/widgets/form_inputs.dart';

/// Detail satu Education: semua field dari server ditampilkan.
class EducationDetailScreen extends StatelessWidget {
  final Education education;

  const EducationDetailScreen({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    final thumbnail = education.thumbnail;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Education Detail',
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
                  kicker: education.categoryLabel,
                  title: education.title,
                ),
                AttributeRow(
                  label: 'Institution',
                  value: education.institution,
                ),
                AttributeRow(label: 'Period', value: education.period),
                AttributeRow(
                  label: 'Description',
                  value: education.description.isEmpty
                      ? '-'
                      : education.description,
                ),
                AttributeRow(label: 'Stars', value: '${education.starCount}'),
                if (education.starredByNames.isNotEmpty)
                  AttributeRow(
                    label: 'Starred by',
                    value: education.starredByNames,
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
