import 'package:flutter/material.dart';
import 'package:mindyour/widget/makebutton.dart';

class Screensignin extends StatefulWidget {
  const Screensignin({super.key});

  @override
  State<Screensignin> createState() => _ScreensigninState();
}

class _ScreensigninState extends State<Screensignin> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body:
      Expanded(child:
        Container(
          padding: EdgeInsets.all(16.0),
          child: 
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello, Welcome back to My Courses' , 
                  style: TextStyle(
                    color: Color.fromRGBO(105, 123, 122, 1) , 
                    fontWeight: FontWeight.w400 , 
                    fontSize: 14 , 
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.start,
                  )  , 

                  
                maketextfiled('Email', Icons.mail) , 
                maketextfiled('Password', Icons.lock_outline_rounded) , 
                Padding(padding: EdgeInsetsGeometry.directional(top: 10))  , 

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, '/resetpage');
                    }, child: 
                      Text('Forgot password?' , 
                    style: TextStyle(color: Color.fromRGBO(105, 123, 122, 1) , 
                    fontWeight: FontWeight.w400),)
        
                    
                    ) , 
                  
                  ],
                ) ,

          
                MakeButton(onPressed: (){
                  print('dsf');
                }, text: 'Login') , 
                // Center(

                  // child:
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account? ') , 
                          Text('Sign in'  ,style: TextStyle(color: Colors.amber),)
                        ],
                      ) ,
                // )                 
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
              borderSide: BorderSide(color: Colors.blueGrey, width: 2), // обычная рамка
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