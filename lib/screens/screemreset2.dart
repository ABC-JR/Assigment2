import 'package:flutter/material.dart';
import 'package:mindyour/widget/makebutton.dart';

class Screenreset2 extends StatefulWidget {
  const Screenreset2({super.key});

  @override
  State<Screenreset2> createState() => _Screenreset2State();
}

class _Screenreset2State extends State<Screenreset2> {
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
                  Text('Please fill in the field below to reset your current password.' , 
                  style: TextStyle(
                    color: Color.fromRGBO(105, 123, 122, 1) , 
                    fontWeight: FontWeight.w400 , 
                    fontSize: 14 , 
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.start,
                  )  , 

                  
                maketextfiled('Email', Icons.mail) , 

                MakeButton(onPressed: (){
                  print('dsf');
                }, text: 'Send Me a New Password') ,      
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