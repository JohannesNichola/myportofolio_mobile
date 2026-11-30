import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/palette.dart';

/// Satu baris "Label: nilai" pada halaman detail.
class AttributeRow extends StatelessWidget {
  final String label;
  final String value;

  const AttributeRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accentDark,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
