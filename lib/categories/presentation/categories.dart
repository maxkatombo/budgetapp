import 'package:budgetapp/analysis/presentation/expensechart.dart';
import 'package:budgetapp/home/presentation/home.dart';
import 'package:budgetapp/shared/linearprogresbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/constants/colors.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {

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
                    "Categories",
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
            // Container(height: MediaQuery.of(context).size.height * 0.03),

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
            Padding(
              padding: const EdgeInsets.fromLTRB(18.0, 18, 18, 18),
              child: LinearProgressWithText(progress: 0.3),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset("assets/icons/Expense.svg",width: 18,height: 18,),SizedBox(width: 20,),
                  Text(
                    "30% Of Your Expenses, Looks Good",
                    style: TextStyle(
                      color: AppColors.BackgroundWhiteANdLetters,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Poppins",
                    ),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(75),
                  topRight: Radius.circular(75),
                ),
                color: AppColors.LetterAndIcons,
              ),
              height: MediaQuery.of(context).size.height * .55,
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.center,
                runAlignment: WrapAlignment.center,
                spacing: 20.0,
                runSpacing: 40,
                children: [
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.OceanBlueButton,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/foodlight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Food",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/transportlight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Transport",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/medicinelight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Medicine",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/grocerieslight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Groceries",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/rentlight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Rent",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/giftslight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Gifts",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/savingslight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Savings",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/entertainmentlight.svg",
                              height: 45,
                              width: 50,
                              colorFilter: ColorFilter.mode(
                                AppColors.BackgroundWhiteANdLetters,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "Entertainment",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      children: [
                        Container(
                          height: 98,
                          width: 105,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: AppColors.LightBlue,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.add,
                              size: 60,

                              color: AppColors.BackgroundWhiteANdLetters,
                            ),
                          ),
                        ),
                        Text(
                          "More",
                          style: TextStyle(
                            color: AppColors.BackgroundWhiteANdLetters,
                            fontFamily: "Poppins",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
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
                height: 40,
                width: 53,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.MainGreen,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/icons/categorieswhite.svg",
                    height: 23,
                    width: 23,
                    colorFilter: ColorFilter.mode(
                      AppColors.DarkModeGreenBar,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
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
