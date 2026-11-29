import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Experience dari backend Django (`/api/v1/experiences/`).
/// Field `includeToJson: false` hanya dibaca dari server, tidak dikirim.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String company;
  @JsonKey(defaultValue: '')
  final String description;
  final String category;
  @JsonKey(includeToJson: false)
  final String? categoryDisplay;
  final String? thumbnail;

  /// Dibaca sebagai "Juni 2025", dikirim sebagai `yyyy-MM-dd`.
  final String startedAt;
  final String? endedAt;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  const Experience({
    this.id,
    required this.title,
    required this.company,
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

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);

  String get categoryLabel => categoryDisplay ?? category;

  String get period =>
      '$startedAt - ${isOngoing ? 'Ongoing' : (endedAt ?? '-')}';
}
