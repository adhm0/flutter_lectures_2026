import 'package:flutter/material.dart';
import 'package:flutter_lectures/main.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return    Scaffold(
        appBar: AppBar(
          title: Text('Hello First App'),
          backgroundColor: Colors.teal,
          actions: [
            Container(

              child: IconButton(onPressed:(){}, icon: Icon(Icons.search,

              ),

              ),


            )
          ],
        ),
        body:Container(
          height: 180,

          child: ItemWidget(),
        )



    );
  }
}
