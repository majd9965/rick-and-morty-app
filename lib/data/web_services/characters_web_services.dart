import 'package:dio/dio.dart';

import '../../core/constants/app_strings.dart';

class CharactersWebServices {
  late Dio dio;

  CharactersWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(minutes: 1),
      receiveTimeout: Duration(minutes: 1),
    );
    dio = Dio(options);
  }

  Future<List<dynamic>> getAllCharacters() async {
    Response response = await dio.get('character');
    return response.data['results'];
  }

  Future<Map<String, dynamic>> getEpisodeById(int id) async {
    Response response = await dio.get('episode/$id');
    return response.data;
  }
}