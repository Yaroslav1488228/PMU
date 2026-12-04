import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../domain/models/card_data.dart';
import '../../domain/repositories/api_interface.dart';
import '../dtos/media_dto.dart';
import '../mappers/media_mapper.dart';

// Аналог PotterRepository из лекции, но подключён к Spring Boot пользователя.
class MediaRepository extends ApiInterface {
  static const String _baseUrl = 'http://10.0.2.2:8080';
  static final Dio _dio = Dio(BaseOptions(baseUrl: _baseUrl))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: false,
    ));

  String? _token;

  // Spring Boot требует JWT. В лекции с публичным API вход не нужен.
  Future<void> login(String login, String password) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'login': login, 'password': password},
    );
    final token = response.data?['accessToken'];
    if (token is! String || token.isEmpty) {
      throw StateError('Сервер не вернул accessToken');
    }
    _token = token;
  }

  @override
  Future<List<CardData>?> loadData({String? q}) async {
    if (_token == null) throw StateError('Сначала необходимо войти');
    try {
      const String url = '/api/1.0/media';
      final Response<dynamic> response = await _dio.get(
        url,
        queryParameters: q != null && q.trim().isNotEmpty ? {'q': q.trim()} : null,
        options: Options(headers: {'Authorization': 'Bearer $_token'}),
      );

      // В API Гарри Поттера ответ вложенный: {data: [{attributes: {...}}]}.
      // Наш Spring Boot отдаёт плоский JSON-массив. Приводим только форму ответа
      // к примеру из лекции, НЕ изменяя Java API.
      final items = response.data as List<dynamic>;
      final normalized = <String, dynamic>{
        'data': items.map((item) {
          final media = item as Map<String, dynamic>;
          return <String, dynamic>{
            'id': media['id'],
            'type': media['type'],
            'attributes': media,
          };
        }).toList(),
      };

      final MediaResponseDto dto = MediaResponseDto.fromJson(normalized);
      final List<CardData>? data = dto.data?.map((e) => e.toDomain()).toList();
      return data;
    } on DioException {
      rethrow;
    }
  }
}
