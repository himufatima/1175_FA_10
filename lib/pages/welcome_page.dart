import 'package:untitled15/pages/login_page.dart';
import 'package:flutter/material.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    return Scaffold(
        body: Stack(
            children:[
              Positioned.fill(
                  child: Image.asset("image/aa.jpg",fit: BoxFit.cover,)
              ),
              Center(
                child: Column(
                  children: [
                    SizedBox(
                      height : height*0.4,
                    ),
                    Text("Daily Task Remainder",
                      style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.black),),
                    SizedBox(
                      height : height*0.015,
                    ),
                    Text("The More You Delay\n The More You Pay"),
                    SizedBox(
                      height : height*0.35,
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          minimumSize: Size(200, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context)=>LoginPage()),
                          );
                        },
                        child: Text("Next"))
                  ],
                ),
              )
            ],
           ),
        );
    }
}
