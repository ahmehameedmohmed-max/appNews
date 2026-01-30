import 'package:flutter_bloc/flutter_bloc.dart';

abstract class UserEvent {}
abstract class UserState {}

class UserInitial extends UserState {}

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial());
}
