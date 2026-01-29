import 'package:dio/dio.dart';
import 'package:rell_news/core/network/api-error-model.dart';

class ApiException implements Exception {

final ApiErrorModel apiErrorModel;

ApiException(this.apiErrorModel);



static void handlerDioExcption(DioException e){

  switch(e.type){
    case DioExceptionType.connectionTimeout:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    case DioExceptionType.sendTimeout:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    case DioExceptionType.receiveTimeout:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    case DioExceptionType.connectionError:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    case DioExceptionType.badCertificate:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    case DioExceptionType.unknown:
       throw ApiException(ApiErrorModel.fromJson(e.response?.data));

     case DioExceptionType.cancel:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
     case DioExceptionType.badResponse:
     switch(e.response?.statusCode){
      case 400:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
      case 401:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
      case 403:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
      case 404:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
      case 500:
        throw ApiException(ApiErrorModel.fromJson(e.response?.data));
    
        
     }

 

}
}}