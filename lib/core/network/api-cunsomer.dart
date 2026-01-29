import 'package:dartz/dartz.dart';
import 'package:rell_news/Data/news/model/news-responce-model.dart';

abstract class ApiCunsomer{

 Future<Either> get({String path,Map<String ,dynamic>? queryParameters, dynamic data});
Future<void> post({String path , Map<String ,dynamic>? queryParameters , dynamic data});
Future<void> delete({String path , Map<String ,dynamic>? queryParameters , dynamic data});
Future<void> patch({String path , Map<String ,dynamic>? queryParameters , dynamic data});

}