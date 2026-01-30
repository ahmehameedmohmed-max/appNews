import 'package:flutter_bloc/flutter_bloc.dart';
import 'stories_event.dart';
import 'stories_state.dart';

class StoriesBloc extends Bloc<StoriesEvent, StoriesState> {
  StoriesBloc() : super(StoriesInitial()) {
    on<LoadStories>((e, emit) => emit(StoriesLoaded([])));
  }
}
