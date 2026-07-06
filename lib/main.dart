
import 'package:flutter/material.dart';

void main() {
runApp(MyApp());
}

class MyApp extends StatelessWidget{


  sayHello(int a , int b){
    print('hello world');
  }
  @override
 Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Hello First App'),
          backgroundColor: Colors.green,
          actions: [
            Container(

              child: IconButton(onPressed:sayHello(2,2), icon: Icon(Icons.search,
              
              ),
                
              ),
              
            
            )
          ],
        ),
        body: Container(
          margin: EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: Colors.teal.shade200,
            borderRadius:BorderRadius.only(topLeft: Radius.circular(16),
            bottomRight: Radius.circular(16)
            ),
            border: Border.all(color: Colors.teal.shade600,width: 2)
            
          ),
          width: 250,
          padding: EdgeInsets.symmetric(vertical: 8),
          child:
          Text('Hello World this is text form container in lecture 1 for level 3 flutter lectures ',
          maxLines: 2,
          overflow: TextOverflow.clip,
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
          ),
          ),

      ),
    );
  }
}
