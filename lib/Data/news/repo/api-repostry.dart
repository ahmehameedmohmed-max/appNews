import 'package:dartz/dartz.dart';
import 'package:rell_news/core/network/api-error-model.dart';
import 'package:rell_news/Data/news/model/news-responce-model.dart';
import 'package:rell_news/core/network/api-service.dart';
import 'package:rell_news/Data/news/model/articals-news-model.dart';
import 'package:rell_news/core/constant/endpoint.dart';

class ApiRepostry {

final ApiServise apiServise;


ApiRepostry({required this.apiServise , required  });

Future< Either> getTopHeadlines() async {
	 Either response = await apiServise.get(path: NewsEndpoint.topHeadlinesPath);



return response.fold((l) =>  left((l as ApiErrorModel).message), (r)
     => right(NewsResponse.fromJson(r.data).articles));

}
}