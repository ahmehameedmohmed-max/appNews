part of 'load_data_cubit.dart';

@immutable
sealed class LoadDataState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class LoadDataInitial extends LoadDataState {}
final class LoadDataExecuit extends LoadDataState {}
final class LoadDataSuccess extends LoadDataState {
List<Article> articles;
  LoadDataSuccess({required this.articles});


}

final class LoadDataFailure extends LoadDataState {
  final String errorMessage;
  LoadDataFailure({required this.errorMessage});  
}