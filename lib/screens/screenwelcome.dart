import 'package:flutter/material.dart';

class ScreenWelcome extends StatefulWidget {
  const ScreenWelcome({super.key});

  @override
  State<ScreenWelcome> createState() => _ScreenWelcomeState();
}

class _ScreenWelcomeState extends State<ScreenWelcome> {
  @override
  Widget build(BuildContext context) {
    var insidewhat = 
    ElevatedButton(onPressed:(){
      Navigator.pushNamed(context, '/secondpage');
    }  ,
     child: 
     Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
        Image.asset('assets/iconed.png' ) ,
        const Text('EmpowerED'),
      ],

    )
    
    
    );
   

    Container firststep = makeCircle(200, 200, insidewhat);
    Container secondstep = makeCircle(300, 300, firststep);
    Container thirdstep = makeCircle(350, 350, secondstep);

    return Scaffold(
      body: Center(

        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              color:Color(0xFFf5faf9),
              child: thirdstep,
            )
            , // use your nested circles here
          ],
        ),
      ),
    );
  }

  Container makeCircle(double width, double height, Widget insidewhat) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFf5faf9),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 1,
        ),
      ),
      child: Center(child: insidewhat),
    );
  }
}
