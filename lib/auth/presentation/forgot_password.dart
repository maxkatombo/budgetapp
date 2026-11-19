import 'package:budgetapp/auth/presentation/signup.dart';
import 'package:budgetapp/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF052224),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Text('Welcome',
                style: TextStyle(color: Color(0xFFDFF7E2),
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins'
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(75),
                    topRight: Radius.circular(75)
                ),
                color: Color(0xFF0E3E3E),
              ),

              height: MediaQuery
                  .of(context)
                  .size
                  .height * .75,
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(0, 30, 0, 30),
                      child: Text('Reset Password',
                        style: TextStyle(color: AppColors.MainGreen,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins'
                        ),
                      ),

                    ),
                    Text('Enter Your Email',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top:8.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'email@email.com',
                          fillColor: Color(0xFFDFF7E2),
                          filled: true,
                          border: OutlineInputBorder(
                      // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(0,48,0,48),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton(
                                  onPressed: () {
                                    //TODO create pin and new password screens
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF00D09E),
                                    minimumSize: Size(207, 45),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry
                                            .circular(30)
                                    ),
                                  ), child: Text("Next Step",
                                  style: TextStyle(
                                      color: Color(0xFF093030),
                                      fontSize: 22,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins'),
                                ),
                                ),
                              ),

                              Divider(height: MediaQuery.of(context).size.height*0.1,),


                              Text('Or Sign Up with',
                                style: TextStyle(color: Color(0xFFDFF7E2),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins'
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SvgPicture.asset(
                                          'assets/icons/Facebook.svg'),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SvgPicture.asset(
                                          'assets/icons/Google.svg'),
                                    )
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Text('Dont have an account ?',
                                    style: TextStyle(color: Color(0xFFDFF7E2),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Poppins'
                                    ),),


                                  TextButton(onPressed: () {
                                    Navigator.pushReplacement(context,
                                        MaterialPageRoute(
                                            builder: (context) => Signup()));
                                  },
                                    child: Text('Signup',
                                      style: TextStyle(color: Color(0xFF00D09E),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins'
                                      ),),),
                                ],),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Spacer(),


                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}