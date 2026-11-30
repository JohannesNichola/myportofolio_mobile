import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/palette.dart';
import 'package:myportofolio_mobile/utils/validators.dart';
import 'package:myportofolio_mobile/widgets/form_inputs.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/summary_dialog.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/screens/education_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/api_error.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

/// Halaman form untuk menambahkan Education (field mengikuti model Django).
class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Pilihan kategori mengikuti EDUCATION_CHOICES pada model Django.
  static const String _defaultCategory = 'formal-edu';
  static const Map<String, String> _categories = {
    'formal-edu': 'Formal-Edu',
    'certification': 'Certification',
    'course-bootcamp': 'Course-Bootcamp',
    'academic-project': 'Academic-project',
    'award-honor': 'Award-Honor',
  };

  String _title = '';
  String _institution = '';
  String _description = '';
  String _category = _defaultCategory;
  String _thumbnail = '';
  DateTime? _startedAt;
  DateTime? _endedAt;
  bool _isSaving = false;

  /// Memvalidasi form, mengirim ke backend dengan token, lalu membuka daftar
  /// Education yang sudah memuat entri baru.
  Future<void> _save() async {
    if (_isSaving || !_formKey.currentState!.validate()) return;

    final auth = context.read<AuthState>();
    final api = context.read<ApiClient>();
    final messenger = ScaffoldMessenger.of(context);

    // Jaga-jaga jika pengguna sudah logout saat halaman ini terbuka.
    if (!await ensureLoggedIn(context)) return;
    if (!mounted) return;

    final thumbnail = _thumbnail.trim();
    setState(() {
      _isSaving = true;
    });
    try {
      await api.createEducation(
        Education(
          title: _title.trim(),
          institution: _institution.trim(),
          description: _description.trim(),
          category: _category,
          thumbnail: thumbnail.isEmpty ? null : thumbnail,
          startedAt: formatDate(_startedAt!),
          endedAt: _endedAt == null ? null : formatDate(_endedAt!),
        ),
        token: auth.token!,
      );
      if (!mounted) return;

      await showSummaryDialog(
        context: context,
        title: 'Education berhasil ditambahkan!',
        data: {
          'Title': _title.trim(),
          'Institution': _institution.trim(),
          'Description': orDash(_description),
          'Category': _categories[_category]!,
          'Thumbnail': orDash(_thumbnail),
          'Start Date': formatDate(_startedAt!),
          'End Date': _endedAt == null ? 'Ongoing' : formatDate(_endedAt!),
        },
      );
      if (!mounted) return;

      // Daftar baru memuat ulang data, jadi entri yang baru dibuat langsung tampil.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const EducationListScreen()),
      );
    } on ApiException catch (e) {
      final sessionExpired = await showApiError(messenger, auth, e);
      if (sessionExpired && mounted) {
        await ensureLoggedIn(context);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Education Form',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        shape: const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FormHeader(
                    kicker: 'Education',
                    title: 'Add New Education',
                  ),
                  FormTextField(
                    label: 'Education Title',
                    hint: 'S1 Sistem Informasi',
                    onChanged: (value) => _title = value,
                    validator: (value) =>
                        Validators.requiredText(value, 'Judul pendidikan'),
                  ),
                  FormTextField(
                    label: 'Institution',
                    hint: 'Universitas Indonesia',
                    onChanged: (value) => _institution = value,
                    validator: (value) =>
                        Validators.requiredText(value, 'Nama institusi'),
                  ),
                  FormTextField(
                    label: 'Description (optional)',
                    hint: 'Tell me about this education',
                    maxLines: 4,
                    onChanged: (value) => _description = value,
                  ),
                  FormDropdown(
                    label: 'Category',
                    options: _categories,
                    initialValue: _defaultCategory,
                    onChanged: (value) => _category = value,
                  ),
                  FormTextField(
                    label: 'Thumbnail URL (optional)',
                    hint: 'https://drive.google.com/thumbnail?id=...',
                    keyboardType: TextInputType.url,
                    onChanged: (value) => _thumbnail = value,
                    validator: Validators.optionalUrl,
                  ),
                  FormDateField(
                    label: 'Start Date',
                    onChanged: (date) => _startedAt = date,
                    validator: (date) =>
                        Validators.requiredDate(date, 'Tanggal mulai'),
                  ),
                  FormDateField(
                    label: 'End Date (optional)',
                    clearable: true,
                    onChanged: (date) => _endedAt = date,
                    validator: (date) => Validators.endDate(date, _startedAt),
                  ),
                  FormSaveButton(onPressed: _save),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
