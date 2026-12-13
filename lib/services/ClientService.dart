import 'package:dio/dio.dart';

class Clientservice {
  Dio dio;

  Clientservice({required this.dio});

  Future<Response> getAllClient() async {
    return await dio.get('/saluto');
  }
  
}
