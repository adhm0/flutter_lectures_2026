import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_lectures/user/user_cubit.dart';
import 'package:flutter_lectures/user/users_state.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit()..getData(),
      child: UsersWidget(),
    );
  }
}

class UsersWidget extends StatelessWidget {
  const UsersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final usersCubit = context.read<UserCubit>();
    return BlocConsumer<UserCubit, UsersState>(
      listener: (context, state) {
        if (state is UsersSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: Duration(seconds: 1),
              backgroundColor: Colors.green,
              content: Text('Data Fetched Successfully'),
            ),
          );
        }
        if (state is UsersErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: Duration(seconds: 1),
              backgroundColor: Colors.red,
              content: Text(state.msg),
            ),
          );
        }
      },

      builder: (context, state) {
        return Scaffold(
          body: state is UsersLoadingState
              ? Center(child: CircularProgressIndicator())
              : state is UsersErrorState
              ? Center(
                  child: Text(
                    state.msg,
                    style: TextStyle(fontSize: 24, color: Colors.red),
                  ),
                )
              : state is UsersSuccessState
              ? ListView.builder(
                  itemCount: usersCubit.users.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('${state.users[index].firstName}'),
                      subtitle: Text('${usersCubit.users[index].phone}'),
                    );
                  },
                )
              : Container(),
        );
      },
    );
  }
}
