import 'package:budgetapp/analysis/presentation/analysis.dart';
import 'package:budgetapp/categories/presentation/categories.dart';
import 'package:budgetapp/profile/presentation/profile.dart';
import 'package:budgetapp/transactions/presentation/transactions.dart';
import 'package:budgetapp/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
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
        height: double.infinity,
        width: double.infinity,
        color: AppColors.BackgroundDarkGreen,
        // padding: EdgeInsets.fromLTRB(10, 50, 10, 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18.0, 68, 18, 38),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hi, Welcome Back",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 20,
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Goood Morning',
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 14,
                          color: AppColors.BackgroundWhiteANdLetters,
                          fontWeight: FontWeight.bold,
                        ),
                      ), //Todo check  what time of day and adjust greeting
                    ],
                  ),
                  Spacer(),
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
            Container(height: MediaQuery.of(context).size.height * 0.03),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Income.svg",
                          height: 14,
                          width: 14,
                        ),
                        Text(
                          "Total Balance",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 14,
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "\$7,738",
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 35,
                        color: AppColors.BackgroundWhiteANdLetters,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(
                    MediaQuery.of(context).size.width * 0.05,
                    0,
                    MediaQuery.of(context).size.width * 0.05,
                    0,
                  ),
                  height: MediaQuery.of(context).size.height * 0.08,
                  child: VerticalDivider(
                    color: AppColors.BackgroundWhiteANdLetters,
                    thickness: 3,
                    indent: 5,
                    endIndent: 5,
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Expense.svg",
                          height: 14,
                          width: 14,
                        ),
                        Text(
                          "Total Expense",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 14,
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "-\$1,245",
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 35,
                        color: AppColors.BlueButton,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(75),
                  topRight: Radius.circular(75),
                ),
                color: AppColors.LetterAndIcons,
              ),
              height: MediaQuery.of(context).size.height * .6,
              width: double.infinity,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 30, 8, 8),
                    child: Container(
                      height: 152,
                      width: 357,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(31),
                        color: AppColors.MainGreen,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: SvgPicture.asset(
                                    "assets/icons/savingscardark.svg",
                                    height: 31.75,
                                    width: 57.57,
                                  ),
                                ),
                                Text("Savings "),
                                Text(" 30 % on Goal"),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 152,
                            child: VerticalDivider(
                              color: AppColors.BackgroundWhiteANdLetters,
                              thickness: 3,
                              indent: 20,
                              endIndent: 20,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      "assets/icons/stakemoneydark.svg",
                                    ),
                                    Column(
                                      children: [
                                        Text("Revenue Last Week"),
                                        Text("\$450"),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 157,
                                  child: Divider(
                                    thickness: 3,
                                    color: AppColors.BackgroundWhiteANdLetters,
                                  ),
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset("assets/icons/food.svg"),
                                    Column(
                                      children: [
                                        Text("Food Last Week"),
                                        Text("\$450"),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 60,
                      width: 368,
                      decoration: BoxDecoration(
                        color: AppColors.DarkModeGreenBar,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "Daily",
                            style: TextStyle(
                              color: AppColors.BackgroundWhiteANdLetters,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "Weekly",
                            style: TextStyle(
                              color: AppColors.BackgroundWhiteANdLetters,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            height: 50,
                            width: 95,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              color: AppColors.MainGreen,
                            ),
                            child: Center(
                              child: Text(
                                "Monthly",
                                style: TextStyle(
                                  color: AppColors.DarkModeGreenBar,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 80,
                      width: 368,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: AppColors.LightBlue,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                "assets/icons/stakemoneydark.svg",
                                height: 45,
                                width: 40,
                                colorFilter: ColorFilter.mode(
                                  AppColors.BackgroundWhiteANdLetters,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Daily",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "18.27-April 30",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Text(
                            "Monthly",
                            style: TextStyle(
                              color: Color(0xFFDFF7E2),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Center(
                            child: Text(
                              "\$4000",
                              style: TextStyle(
                                color: AppColors.BackgroundWhiteANdLetters,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 80,
                      width: 368,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: AppColors.BlueButton,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                "assets/icons/grocerieslight.svg",
                                height: 45,
                                width: 40,
                                colorFilter: ColorFilter.mode(
                                  AppColors.BackgroundWhiteANdLetters,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Groceries",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "17.00-April 24",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Text(
                            "Monthly",
                            style: TextStyle(
                              color: Color(0xFFDFF7E2),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Center(
                            child: Text(
                              "-\$100",
                              style: TextStyle(
                                color: AppColors.BackgroundWhiteANdLetters,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 80,
                      width: 368,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: AppColors.OceanBlueButton,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                "assets/icons/rentlight.svg",
                                height: 45,
                                width: 40,
                                colorFilter: ColorFilter.mode(
                                  AppColors.BackgroundWhiteANdLetters,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Daily",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "18.27-April 30",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Text(
                            "Monthly",
                            style: TextStyle(
                              color: Color(0xFFDFF7E2),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          VerticalDivider(
                            color: AppColors.BackgroundWhiteANdLetters,
                            indent: 15,
                            endIndent: 15,
                          ),
                          Center(
                            child: Text(
                              "-\$400",
                              style: TextStyle(
                                color: AppColors.BackgroundWhiteANdLetters,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
              icon: Container(
                height: 40,
                width: 53,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.MainGreen,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/icons/homewhite.svg",
                    height: 23,
                    width: 23,
                    colorFilter: ColorFilter.mode(
                      AppColors.DarkModeGreenBar,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Analysis()),
                  );
                },
                child: SvgPicture.asset("assets/icons/analysiswhite.svg"),
              ),
              label: "Analysis",
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Transactions()),
                  );
                },
                child: SvgPicture.asset("assets/icons/transactionswhite.svg"),
              ),
              label: "Transactions",
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Categories()),
                ),
                child: SvgPicture.asset("assets/icons/categorieswhite.svg"),
              ),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: GestureDetector(
                onTap: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Profile()),
                ),
                child: SvgPicture.asset("assets/icons/profilewhite.svg"),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
