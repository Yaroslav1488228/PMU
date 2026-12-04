
import 'package:flutter/material.dart';
import '../../domain/models/card_data.dart';
import '../dtos/media_dto.dart';

extension MediaDataDtoToModel on MediaDataDto {
  CardData toDomain() {
    final image = attributes?.image;

    return CardData(
      id: id ?? -1,
      text: attributes?.title ?? 'Без названия',
      imageUrl: image == null || image.isEmpty
          ? null
          : 'assets/images/${image.split('/').last}',
      icon: type == 'SERIES' ? Icons.tv : Icons.movie,
      descriptionText: _makeDescription(attributes),
    );
  }
}

String _makeDescription(MediaAttributesDto? attributes) {
  if (attributes == null) return '';

  final parts = <String>[
    if (attributes.genre != null) attributes.genre!,
    if (attributes.year != null) '${attributes.year} г.',
    if (attributes.rating != null)
      'Рейтинг: ${attributes.rating}',
    if (attributes.description != null &&
        attributes.description!.isNotEmpty)
      attributes.description!,
  ];

  return parts.join(' • ');
}
