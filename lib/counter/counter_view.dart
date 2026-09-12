import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_lectures/counter/counter_cubit.dart';
import 'package:flutter_lectures/counter/counter_state.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: CounterView(),
    );
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterCubit, CounterState>(
      builder: (context, state) {
        final myCubit = context.read<CounterCubit>();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Counter Using Cubit '),
            centerTitle: true,
          ),
          body: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    myCubit.decrement();
                  },
                  child: const Icon(Icons.remove),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    '${myCubit.counter}',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    myCubit.increment();
                  },
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is IncrementCounterState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: Duration(seconds: 2),
              backgroundColor: Colors.green,
              content: Text(state.msg),
            ),
          );
        }

        if (state is DecrementCounterState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
              content: Text(state.msg),
            ),
          );
        }
      },
    );
  }
}
