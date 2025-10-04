import 'package:flutter/material.dart';
import 'package:mindyour/widget/makebutton.dart';

class Screenregistration extends StatefulWidget {
  const Screenregistration({super.key});

  @override
  State<Screenregistration> createState() => _ScreenregistrationState();
}

class _ScreenregistrationState extends State<Screenregistration> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Create Account'),
        leading: IconButton(onPressed:(){
          Navigator.pushNamed(context, '/loginpage');
        }, icon: Icon(Icons.arrow_back_ios)),

      ),
      body:
      Expanded(child:
        Container(
          padding: EdgeInsets.all(16.0),
          child: 
             Column(
                children: [
                  Text('Enjoy the various best courses we have, choose the category according to your wishes.' , 
                  style: TextStyle(
                    color: Color.fromRGBO(105, 123, 122, 1) , 
                    fontWeight: FontWeight.w400 , 
                    fontSize: 14 , 
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.start,
                  )  , 

                  
                maketextfiled('Email', Icons.mail) , 
                maketextfiled('Phone Number', Icons.phone) , 
                maketextfiled('New Password', Icons.lock_outline_rounded) , 
                maketextfiled('New Password', Icons.lock_outline_rounded) , 
                MakeButton(onPressed: (){
                  print('dsf');
                }, text: 'Craete Account') , 
                // Center(

                  // child:
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Didn’t not have an account? ') , 
                          Text('Regsiter'  ,style: TextStyle(color: Colors.amber),)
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