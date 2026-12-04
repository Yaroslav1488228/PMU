import 'package:json_annotation/json_annotation.dart';

part 'media_dto.g.dart';

@JsonSerializable(createToJson: false)
class MediaResponseDto {
  final List<MediaDataDto>? data;

  const MediaResponseDto({this.data});

  factory MediaResponseDto.fromJson(Map<String, dynamic> json) =>
      _$MediaResponseDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class MediaDataDto {
  final int? id;
  final String? type;
  final MediaAttributesDto? attributes;

  const MediaDataDto({this.id, this.type, this.attributes});

  factory MediaDataDto.fromJson(Map<String, dynamic> json) =>
      _$MediaDataDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class MediaAttributesDto {
  final String? title;
  final String? genre;
  final int? year;
  final double? rating;
  final String? ageRating;
  final String? image;
  final String? description;
  final String? director;
  final String? actors;
  final int? seasons;

  const MediaAttributesDto({
    this.title,
    this.genre,
    this.year,
    this.rating,
    this.ageRating,
    this.image,
    this.description,
    this.director,
    this.actors,
    this.seasons,
  });

  factory MediaAttributesDto.fromJson(Map<String, dynamic> json) =>
      _$MediaAttributesDtoFromJson(json);
}
