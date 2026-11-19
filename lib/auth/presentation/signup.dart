import 'package:budgetapp/auth/presentation/login.dart';
import 'package:budgetapp/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF052224),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom:30.0),
              child: Text('Create Account ',
                style: TextStyle(color: Color(0xFFDFF7E2),
                    fontSize:36,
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

              height: MediaQuery.of(context).size.height*.80,
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    Text('Full Name ',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Mwana Wevhu',
                        fillColor: Color(0xFFDFF7E2),
                        filled: true,
                        border: OutlineInputBorder(
                          // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    Text('Username or Email',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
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
                    Text('Mobile Number',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        hintText: '+263 777 777 777',
                        fillColor: Color(0xFFDFF7E2),
                        filled: true,
                        border: OutlineInputBorder(
                          // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    Text('Date of Birth',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'dd/mm/yy',
                        fillColor: Color(0xFFDFF7E2),
                        filled: true,
                        border: OutlineInputBorder(
                          // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    Text('Password',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: IconButton(onPressed: (){
                            // TODO: change password visibility
                          },
                              icon: SvgPicture.asset("assets/icons/Eye-Pass.svg",height: 15,width: 15,)),
                        ),
                        // hintText: '......',
                        fillColor: Color(0xFFDFF7E2),
                        filled: true,
                        border: OutlineInputBorder(
                          // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    Text('Password',
                      style: TextStyle(color: Color(0xFFDFF7E2),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins'
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: IconButton(onPressed: (){
                            // TODO: change password visibility
                          },
                              icon: SvgPicture.asset("assets/icons/Eye-Pass.svg",height: 15,width: 15,)),
                        ),
                        // hintText: '......',
                        fillColor: Color(0xFFDFF7E2),
                        filled: true,
                        border: OutlineInputBorder(
                          // borderSide: const BorderSide(color: Color(0xFFDFF7E2), width: 4),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                     Padding(
                       padding: const EdgeInsets.fromLTRB(0,8.0,0,8),
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           Text('By continuing you are agree to ',
                             style: TextStyle(color: Color(0xFFDFF7E2),
                                 fontSize: 12,
                                 fontWeight: FontWeight.bold,
                                 fontFamily: 'Poppins'
                             ),
                           ),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [



                               TextButton(onPressed: (){}, child: Text('Terms and conditions',style: TextStyle(color: Color(0xFF00D09E),
                                   fontSize: 12,
                                   fontWeight: FontWeight.w500,
                                   fontFamily: 'Poppins'
                               ),
                               ),
                               ),
                               Text('and',style: TextStyle(color: Color(0xFFDFF7E2),
                                   fontSize: 12,
                                   fontWeight: FontWeight.w500,
                                   fontFamily: 'Poppins'
                               ),
                               ),
                               TextButton(onPressed: (){}, child: Text('Privacy Policy',style: TextStyle(color: Color(0xFF00D09E),
                                   fontSize: 12,
                                   fontWeight: FontWeight.w500,
                                   fontFamily: 'Poppins'
                               ),
                               ),
                               ),
                             ],
                           ),
                           Padding(
                             padding: const EdgeInsets.all(3.0),
                             child: ElevatedButton(
                               onPressed: (){
                                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Signup()));
                               },
                               style: ElevatedButton.styleFrom(
                                   backgroundColor: AppColors.MainGreen,
                                   minimumSize: Size(207, 45),
                                   shape: RoundedRectangleBorder(
                                       borderRadius: BorderRadiusGeometry.circular(30)
                                   )
                               ) ,
                               child: Text("Sign Up",
                                 style: TextStyle(
                                     color: AppColors.LetterAndIcons,
                                     fontSize: 16,
                                     fontWeight: FontWeight.w500,
                                     fontFamily: 'Poppins'
                                 ),
                               ),
                             ),
                           ),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                               Text('Already have an Account ?',style: TextStyle(color: Color(0xFFDFF7E2),
                                   fontSize: 12,
                                   fontWeight: FontWeight.w500,
                                   fontFamily: 'Poppins'
                               ),),


                               TextButton(onPressed: (){
                                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
                               }, child: Text('Login',style: TextStyle(color: Color(0xFF00D09E),
                                   fontSize: 12,
                                   fontWeight: FontWeight.w500,
                                   fontFamily: 'Poppins'
                               ),),),
                             ],),
                         ],
                       ),
                     ),





                    // Spacer(),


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
