import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:rell_news/Data/news/repo/api-repostry.dart';
import 'package:rell_news/core/network/api-service.dart';
import 'package:rell_news/Data/news/model/articals-news-model.dart';

part 'load_data_state.dart';

class LoadDataCubit extends Cubit<LoadDataState> {
  LoadDataCubit() : super(LoadDataInitial());


  getData()async{
    emit(LoadDataExecuit());
   var result=await ApiRepostry(apiServise: ApiServise(dio: Dio())).getTopHeadlines();
   print("================================");
   print(result);
    print("================================");
    result.fold((error) => emit(LoadDataFailure(errorMessage: error.message.toString())), (data) =>emit(LoadDataSuccess(articles: (data as List<Article>))  ));
  }
}
