import '../../domain/models/card_data.dart';
import '../../domain/repositories/api_interface.dart';

// Аналог MockRepository из лекции: работает без сервера.
class MockRepository extends ApiInterface {
  @override
  Future<List<CardData>?> loadData({String? q}) async {
    final items = <CardData>[
      const CardData(id: 1, text: 'Матрица', descriptionText: 'Фантастика • 1999'),
      const CardData(id: 2, text: 'Интерстеллар', descriptionText: 'Фантастика • 2014'),
      const CardData(id: 3, text: 'Во все тяжкие', descriptionText: 'Сериал'),
    ];
    if (q == null || q.trim().isEmpty) return items;
    return items.where((e) => e.text.toLowerCase().contains(q.toLowerCase())).toList();
  }
}
