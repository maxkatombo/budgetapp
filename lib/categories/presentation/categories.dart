import 'package:budgetapp/analysis/presentation/expensechart.dart';
import 'package:budgetapp/home/presentation/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/constants/colors.dart';

class Analysis extends StatefulWidget {
  const Analysis({super.key});

  @override
  State<Analysis> createState() => _AnalysisState();
}

class _AnalysisState extends State<Analysis> {
  @override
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Home()));
                    },
                    icon: Icon(Icons.arrow_back,color: AppColors.BackgroundWhiteANdLetters,),
                  ),
                  Text(
                    "Analysis",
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
                    padding: const EdgeInsets.fromLTRB(8, 30, 8, 0),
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
                          Text(
                            "Weekly",
                            style: TextStyle(
                              color: AppColors.BackgroundWhiteANdLetters,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 18.0),
                    child: ExpenseBarChart(),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 28.0),
                    child: SizedBox(
                      height: 100,
                      width: 368,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [


                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                height: 30,
                                width: 30,

                                child: Center(
                                  child: SvgPicture.asset(
                                    "assets/icons/Income.svg",
                                    height: 45,
                                    width: 40,
                                    colorFilter: ColorFilter.mode(
                                      AppColors.BlueButton,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                "Income",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                "\$2,738",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontSize: 22,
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
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                height: 30,
                                width: 30,

                                child: Center(
                                  child: SvgPicture.asset(
                                    "assets/icons/Expenses.svg",
                                    height: 45,
                                    width: 40,
                                    colorFilter: ColorFilter.mode(
                                      AppColors.BackgroundWhiteANdLetters,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                "Expenses",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                "\$1,245",
                                style: TextStyle(
                                  color: AppColors.BackgroundWhiteANdLetters,
                                  fontFamily: 'Poppins',
                                  fontSize: 22,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),


                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    "My Targets ",
                    style: TextStyle(
                      color: AppColors.BackgroundWhiteANdLetters,
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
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
              icon: SvgPicture.asset(
                  "assets/icons/homewhite.svg"
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Container( height: 40,
                  width: 53,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.MainGreen,
                  ),child: Center(
                    child: SvgPicture.asset("assets/icons/analysiswhite.svg",
                      height: 23,
                      width: 23,
                      colorFilter: ColorFilter.mode(
                        AppColors.DarkModeGreenBar,
                        BlendMode.srcIn,
                      ),),
                  )),
              label: "Analysis",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/transactionswhite.svg"),
              label: "Transactions",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/categorieswhite.svg"),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/profilewhite.svg"),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
