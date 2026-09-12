import 'package:flutter_lectures/user/user_model.dart';

abstract class UsersState {}

class UsersInitialState extends UsersState {}

class UsersLoadingState extends UsersState {}

class UsersSuccessState extends UsersState {
  List<UserModel> users;
  UsersSuccessState(this.users);
}

class UsersErrorState extends UsersState {
  String msg;
  UsersErrorState(this.msg);
}
