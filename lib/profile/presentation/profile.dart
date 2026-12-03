import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../home/presentation/home.dart';
import '../../utils/constants/colors.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.LetterAndIcons,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: AppColors.BackgroundDarkGreen,
        // padding: EdgeInsets.fromLTRB(10, 50, 10, 20),
        child: Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            // Spacer(),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(75),
                  topRight: Radius.circular(75),
                ),
                color: AppColors.LetterAndIcons,
              ),
              height: MediaQuery.of(context).size.height * .7,
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 30),
                      Container(
                        height: 53,
                        width: 57,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/profilelight.svg",
                            height: 27,
                            width: 22,
                          ),
                        ),
                      ),
                      SizedBox(width: 30),
                      Text(
                        "Edit Profile",
                        style: TextStyle(
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins",
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 30),
                      Container(
                        height: 53,
                        width: 57,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/securitylight.svg",
                            height: 27,
                            width: 22,
                          ),
                        ),
                      ),
                      SizedBox(width: 30),
                      Text(
                        "Security",
                        style: TextStyle(
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins",
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 30),
                      Container(
                        height: 53,
                        width: 57,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/settingslight.svg",
                            height: 27,
                            width: 22,
                          ),
                        ),
                      ),
                      SizedBox(width: 30),
                      Text(
                        "Settings",
                        style: TextStyle(
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins",
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 30),
                      Container(
                        height: 53,
                        width: 57,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/helplight.svg",
                            height: 27,
                            width: 22,
                          ),
                        ),
                      ),
                      SizedBox(width: 30),
                      Text(
                        "Help",
                        style: TextStyle(
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins",
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 30),
                      Container(
                        height: 53,
                        width: 57,
                        decoration: BoxDecoration(
                          color: AppColors.LightBlue,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/icons/logoutlight.svg",
                            height: 27,
                            width: 22,
                          ),
                        ),
                      ),
                      SizedBox(width: 30),
                      Text(
                        "Logout",
                        style: TextStyle(
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Poppins",
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              top: 120,
              left: MediaQuery.of(context).size.width * 0.37,
              child: Column(
                children: [
                  CircleAvatar(radius: 60),
                  Text(
                    "John Doe",
                    style: TextStyle(
                      color: AppColors.BackgroundWhiteANdLetters,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins",
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
            // Container(height: MediaQuery.of(context).size.height * 0.03),

            Positioned(
              top: 0,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.15,
                padding: const EdgeInsets.fromLTRB(18.0, 48, 18, 38),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => Home()),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColors.BackgroundWhiteANdLetters,
                      ),
                    ),
                    Text(
                      "Profile",
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 20,
                        color: AppColors.BackgroundWhiteANdLetters,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Spacer(),
                    IconButton.filled(
                      color: AppColors.BackgroundDarkGreen,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.BackgroundWhiteANdLetters,
                      ),
                      onPressed: () {
                        //TODO call notifications Modal
                      },
                      icon: Icon(Icons.notifications_active_outlined),
                      iconSize: 30,
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(70),
            topRight: Radius.circular(70),
          ),
          color: AppColors.BackgroundDarkGreen,
        ),
        height: MediaQuery.of(context).size.height * .109,
        child: BottomNavigationBar(
          showSelectedLabels: false,
          showUnselectedLabels: false,
          // selectedItemColor: ,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.BackgroundDarkGreen,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/homewhite.svg"),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Center(
                child: SvgPicture.asset("assets/icons/analysiswhite.svg"),
              ),
              label: "Analysis",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/transactionswhite.svg"),
              label: "Transactions",
            ),
            BottomNavigationBarItem(
              icon: Container(
                child: Center(
                  child: SvgPicture.asset("assets/icons/categorieswhite.svg"),
                ),
              ),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 40,
                width: 53,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.MainGreen,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/icons/profilewhite.svg",
                    height: 23,
                    width: 23,
                    colorFilter: ColorFilter.mode(
                      AppColors.DarkModeGreenBar,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
