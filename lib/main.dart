import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: Scaffold(body: MyButton())));

class MyButton extends StatefulWidget {
  const MyButton({super.key});
  @override
  MyButtonState createState() => MyButtonState();
}

class MyButtonState extends State<MyButton> {
  String text = 'Hello!';
  int? index ;

  List<String> paths= [
    'assets/images/jay1.jpg',
    'assets/images/jay2.jpg',
    'assets/images/jay3.jpg',
    'assets/images/jay4.jpg',
    'assets/images/jay5.jpg',
    'assets/images/jay6.jpg',

  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( 
      child:SizedBox( 
      width: double.infinity,
      child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text),
        ElevatedButton(
          onPressed: () => setState(() 
          { if(index==null){
            index=0;
          }
          else{ index = (index! + 1) % paths.length;}}
          
           
             ),
             child: Row(
              mainAxisSize:MainAxisSize.min,
              children: [Text('Load'),Icon(Icons.image),])
              
        ),
          
        SizedBox(height: 50),
        if(index!=null)
        Image.asset(paths[index!],height: 400 ,width: 400,),


        ElevatedButton(onPressed:()=>setState(() {
          
        index=null;
        }), child: Text('X'))
       
      ],
    ),
    ),
    );
  }
}

