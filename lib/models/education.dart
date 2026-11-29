import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

/// Education dari backend Django (`/api/v1/educations/`).
/// Field `includeToJson: false` hanya dibaca dari server, tidak dikirim.
@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String institution;
  @JsonKey(defaultValue: '')
  final String description;
  final String category;
  @JsonKey(includeToJson: false)
  final String? categoryDisplay;
  final String? thumbnail;

  /// Dibaca sebagai "Agustus 2024", dikirim sebagai `yyyy-MM-dd`.
  final String startedAt;
  final String? endedAt;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  const Education({
    this.id,
    required this.title,
    required this.institution,
    this.description = '',
    required this.category,
    this.categoryDisplay,
    this.thumbnail,
    required this.startedAt,
    this.endedAt,
    this.isOngoing = false,
    this.starCount = 0,
    this.starredByNames = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  Map<String, dynamic> toJson() => _$EducationToJson(this);

  String get categoryLabel => categoryDisplay ?? category;

  String get period =>
      '$startedAt - ${isOngoing ? 'Ongoing' : (endedAt ?? '-')}';
}
