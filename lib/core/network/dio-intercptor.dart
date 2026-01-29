import 'package:dio/dio.dart';

class DioInterceptor extends Interceptor {
  // @override
  // void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
  //   options.headers[ApiKey.token] =
  //       CacheHelper().getData(key: ApiKey.token) != null
  //           ? 'FOODAPI ${CacheHelper().getData(key: ApiKey.token)}'
  //           : null;
  //   super.onRequest(options, handler);
  // }
  }

  // @override
  // void onResponse(Response response, ResponseInterceptorHandler handler) {
  //   // You can modify the response here if needed
  //   super.onResponse(response, handler);
  // }

  // @override
  // void onError(DioException err, ErrorInterceptorHandler handler) {
  //   // Handle errors globally
  //   ApiException(ApiErrorModel.fromJson(err.response?.data)).handlerDioExcption(err);
  //   super.onError(err, handler);
  // }
// }