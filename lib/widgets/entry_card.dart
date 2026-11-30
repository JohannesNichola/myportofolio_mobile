import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/palette.dart';

/// Kartu satu entri pada halaman daftar (judul, baris info, deskripsi singkat).
class EntryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final VoidCallback onTap;

  const EntryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.paper,
      margin: const EdgeInsets.only(bottom: 12.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: const BorderSide(color: AppColors.line),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16.0),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4.0),
            Text(subtitle, style: const TextStyle(color: AppColors.accentDark)),
            if (description.isNotEmpty) ...[
              const SizedBox(height: 8.0),
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ],
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
