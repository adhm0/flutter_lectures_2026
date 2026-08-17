import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/counter_provider/home_controller.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    print('Re Build =====================');
    return ChangeNotifierProvider(
      create: (context) => HomeController(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo.shade200,
          title: Text('Home Page'),
        ),

        body: Counter(),
      ),
    );
  }
}

class Counter extends StatelessWidget {
  Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  onPressed: () {
                    context.read<HomeController>().decrement();
                  },
                  child: Text(
                    'Decrement',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Consumer<HomeController>(
                  builder: (context, value, child) => Text(
                    value.counter.toString(),
                    style: TextStyle(fontSize: 24),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    context.read<HomeController>().increment();
                  },
                  child: Text(
                    'Increment',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              onPressed: () {
                context.read<HomeController>().reset();
              },
              child: Text('Reset', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
