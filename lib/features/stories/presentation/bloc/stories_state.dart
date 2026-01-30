abstract class StoriesState {}
class StoriesInitial extends StoriesState {}
class StoriesLoaded extends StoriesState { final List items; StoriesLoaded(this.items); }
