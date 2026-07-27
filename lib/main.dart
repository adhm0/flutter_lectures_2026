import 'package:flutter/material.dart';
import 'package:flutter_lectures/home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class RowAndColumn extends StatelessWidget {
  const RowAndColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: [Text('First'), Text('Second'), Text('Third')],
      ),
    );
  }
}

class MyText extends StatelessWidget {
  final String data;
  MyText(this.data);
  @override
  Widget build(BuildContext context) {
    return Container(
    
      child: Text(this.data, style: TextStyle(fontSize: 12)),
    );
  }
}

class WrapWidget extends StatelessWidget {
  const WrapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.start,
        direction: Axis.horizontal,
        children: [
          MyText('First'),
          MyText('Second'),
          MyText('Third'),
          MyText('First'),
          MyText('Second'),
          MyText('Third'),
          MyText('First'),
          MyText('Second'),
          MyText('Third'),
          MyText('First'),
          MyText('Second'),
          MyText('Third'),
        ],
      ),
    );
  }
}

