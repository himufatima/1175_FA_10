import 'package:flutter/material.dart';
import 'package:untitled15/pages/login_page.dart';

import '../auth/auth_service.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  final _emailController= TextEditingController();
  final _passwordController= TextEditingController();
  final _confirmPasswordController=TextEditingController();

  void signUp() async{
    final email=_emailController.text;
    final password=_passwordController.text;
    final confirmPassword= _confirmPasswordController.text;
    final authService= AuthService();
    if(password != confirmPassword){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("password doesn't match")));
      return;
    }
    try{
     await authService.signUpWithEmailPassword(email, password);
    if(mounted){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("registration successfull")));

    }
    }
    catch(e){
    if (mounted){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error $e")));
    }
    }
  }

  @override
  Widget build(BuildContext context) {





    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    return Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
                child: Image.asset("image/aa.jpg", fit: BoxFit.cover,)
            ),
            Positioned(
              top: 40,
              left: 10,
              child: IconButton(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios_new, color: Colors.white,)
              ),
            ),
            Center(
              child: Column(
                children: [
                  Expanded(
                    flex: 1,
                    child: SizedBox(
                      height:100,
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Container(
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                          color: Colors.white38,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20)
                          )
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: height*0.017,
                          ),
                          Text("Get Started",
                            style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),
                          ),
                          SizedBox(
                            height : height*0.05,
                          ),
                          TextField(
                            controller: _emailController,
                            decoration: InputDecoration(
                                labelText: "Email",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(09),
                                )
                            ),
                          ),
                          SizedBox(
                            height: height*0.017,
                          ),
                          TextField(
                            controller: _passwordController,
                            decoration: InputDecoration(

                                labelText: "Password",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(09),
                                )
                            ),
                          ),
                          SizedBox(
                            height: height*0.017,
                          ),
                          TextField(
                            controller: _confirmPasswordController, //for getting the pass AND Passing to the database
                            decoration: InputDecoration(
                                labelText: "Confirm Password",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(09),
                                )
                            ),
                          ),
                          SizedBox(
                            height: height*0.05,
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              minimumSize: Size(200, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: signUp,
                            child: Text("Sign Up"),
                          ),
                          SizedBox(
                            height: height*0.015,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              TextButton(onPressed: (){
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context)=>LoginPage()),
                                );
                              },
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.deepPurple,
                                  ),
                                  child: Text("Sign In"))
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
       );
    }
}
