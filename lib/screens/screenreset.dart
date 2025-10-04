import 'package:flutter/material.dart';
import 'package:mindyour/widget/makebutton.dart';

class Screenreset extends StatefulWidget {
  const Screenreset({super.key});

  @override
  State<Screenreset> createState() => _ScreenresetState();
}

class _ScreenresetState extends State<Screenreset> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Reset Password'),
        leading: IconButton(onPressed:(){
          print('sad');
        }, icon: Icon(Icons.arrow_back_ios)),

      ),
      body:
      Expanded(child:
        Container(
          padding: EdgeInsets.all(16.0),
          child: 
             Column(
                children: [  
                maketextfiled('New Password', Icons.lock_outline_rounded) , 
                maketextfiled('Confirm Password', Icons.lock_outline_rounded) , 


                MakeButton(onPressed: (){
                  Navigator.pushNamed(context, '/resetpage2');
                }, text: 'Confirm Reset Password') ,      
                ],
              ),      
        )
      ) 
      
    );
    
  }


  Widget maketextfiled(String text ,  IconData icondata) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      

      children: [
      Padding(padding: EdgeInsetsGeometry.directional(top: 35)) , 
      Text(text ,textAlign: TextAlign.left) , 
      Padding(padding: EdgeInsetsGeometry.directional(top: 15)) , 

        TextField(
          decoration: InputDecoration(
            labelText: text,
            prefixIcon: Icon(icondata, color: Colors.amber), // иконка слева
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20), // скругление
              borderSide: BorderSide(color: Colors.amber, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.amber, width: 2), // обычная рамка
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.amber, width: 2.5), // при фокусе
            ),
          ),


        ) ,

      ],
    );
       }
}