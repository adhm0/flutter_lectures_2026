import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_lectures/user/user_model.dart';
import 'package:flutter_lectures/user/users_state.dart';

class UserCubit extends Cubit<UsersState> {
  UserCubit() : super(UsersInitialState());
  final dio = Dio();

  List<UserModel> users = [];
  getData() async {
    emit(UsersLoadingState());

    try {
      final response = await dio.get('https://dummyjson.com/users');
      // throw new Exception();
      List rawData = response.data['users'];
      users = rawData.map((e) => UserModel.fromJson(e)).toList();
      emit(UsersSuccessState(users));
    } catch (e) {
      emit(UsersErrorState('Error happend, Try Later'));
    }
  }
}
