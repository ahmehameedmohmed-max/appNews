
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:rell_news/core/network/api-cunsomer.dart';
import 'package:rell_news/core/network/api-error-model.dart';
import 'package:rell_news/Data/news/model/news-responce-model.dart';
import 'package:rell_news/core/constant/endpoint.dart';
import 'package:rell_news/core/network/api-excption.dart';

class ApiServise extends ApiCunsomer{


// Endpoint endpoint;

  final Dio dio;

  ApiServise({required this.dio,}){
dio.options.baseUrl=NewsEndpoint.baseUrl;
dio.options.connectTimeout= const Duration(seconds: 60);
dio.options.receiveTimeout= const Duration(seconds: 60);




  }
  
  @override
  Future<void> delete({String? path, Map<String, dynamic>? queryParameters, data}) {
    // TODO: implement delete
    throw UnimplementedError();
  }
  
 
  
  @override
  Future<void> patch({String? path, Map<String, dynamic>? queryParameters, data}) {
    // TODO: implement patch
    throw UnimplementedError();
  }
  
  @override
  Future<void> post({String? path, Map<String, dynamic>? queryParameters, data}) {
    // TODO: implement post
    throw UnimplementedError();
  }
  
  @override
  Future<Either> get({String? path, Map<String, dynamic>? queryParameters, data}) async {

try{
      final response = await dio.get(path!);
  return right(response.data);
}on DioException catch (e){
     
ApiException.handlerDioExcption(e);
     
   
  }catch (e){
    rethrow;
  }

  return left(ApiErrorModel(message: "Something went wrong"));
  }
}