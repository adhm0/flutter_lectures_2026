
import 'package:flutter/material.dart';
import 'package:flutter_lectures/home.dart';

void main() {
runApp(MyApp());
}

class MyApp extends StatelessWidget{



  @override
 Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:
   Home()
    );
  }
}


class ItemWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return 
      
     Column(
       children: [
         Container(
           margin: EdgeInsets.only(left: 8),
           // color: Colors.teal.shade100,
           width: 180,
           height: 100,
           child: Stack(
             children: [
               Container(
                 margin: EdgeInsets.all(8),
                 width: 150,height: 80,decoration: BoxDecoration(
                 image: DecorationImage(
                     fit: BoxFit.contain,
                     image: AssetImage('assets/images/bike.png')),
               ),
               ),
               Positioned(
                 left: 130,
                 top: 50,
                 child: Container(
                   child: Center(child: Text('30%',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,
                   ),
                   ),),
                   margin: EdgeInsets.all(8),
                   width: 40,height: 40,decoration: BoxDecoration(color: Colors.red,

                     borderRadius: BorderRadius.circular(20),
                     border: Border.all(color: Colors.white,width: 4)
                 ),
                 ),
               ),

             ],
           ),
         ),
         MyText('Bike for Sale'),
         Text('Bike for Sale this is the description'),
       ],
     );
  }

}


class RowAndColumn extends StatelessWidget {
  const RowAndColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(

      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      child: Row(


        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly
        ,

        children: [

          Text('First'),
          Text('Second'),
          Text('Third'),


        ],)

      ,);
  }
}

class MyText extends StatelessWidget{

  final String data;
  MyText(this.data);
  @override
  Widget build(BuildContext context) {
   return Container(
       padding: EdgeInsets.symmetric(horizontal: 10),
       child: Text(this.data,style: TextStyle(fontSize: 20),));
  }
}

class WrapWidget extends StatelessWidget {
  const WrapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return   Container(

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
      ),);
  }
}


class RowWithExpanded extends StatelessWidget {
  const RowWithExpanded({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      padding: EdgeInsets.all(10),
      child:
      Container(
        height: 70,
        color: Colors.grey.shade200,
        child: Row(
          children: [
            IconButton(onPressed: () {

            }, icon: Icon(Icons.image_outlined)),
            Expanded(
              child:
              Container(color: Colors.grey.shade400,
              child: MyText('Hello '
              ),
            ),
            ),
            IconButton(onPressed: () {

            }, icon: Icon(Icons.send)),
          ],
        ),
      ),
    );
  }
}
