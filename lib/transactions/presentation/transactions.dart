import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../home/presentation/home.dart';
import '../../utils/constants/colors.dart';

class Transactions extends StatefulWidget {
  const Transactions({super.key});

  @override
  State<Transactions> createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {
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
              padding: const EdgeInsets.fromLTRB(18.0, 48, 18, 18),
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
                    "Transactions",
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
            // Container(height: MediaQuery.of(context).size.height * 0.01),
            Container(
              height: MediaQuery.of(context).size.height * 0.05,width: double.infinity,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),color: AppColors.LightGreen),
              margin: EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    "Total Balance",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 14,
                      color: AppColors.LetterAndIcons,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\$7,738",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 18,
                      color: AppColors.LetterAndIcons,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.08,width: MediaQuery.of(context).size.width*0.4,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),color: AppColors.LightGreen),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      SvgPicture.asset(
                        "assets/icons/Income.svg",
                        height: 14,
                        width: 14,
                        colorFilter: ColorFilter.mode(AppColors.LetterAndIcons, BlendMode.srcIn),
                      ),

                      Text(
                        "Total Income",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 14,
                          color: AppColors.LetterAndIcons,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "\$7,738",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 18,
                          color: AppColors.LetterAndIcons,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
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
                Container(
                  height: MediaQuery.of(context).size.height * 0.08,width: MediaQuery.of(context).size.width*0.4,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),color: AppColors.LightGreen),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [SvgPicture.asset(
                      "assets/icons/Expense.svg",
                      height: 14,
                      width: 14,

                      colorFilter: ColorFilter.mode(AppColors.LetterAndIcons, BlendMode.srcIn),
                    ),
                      Text(
                        "Total Expense",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 14,
                          color: AppColors.LetterAndIcons,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "-\$1,245",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 18,
                          color: AppColors.BlueButton,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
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
              child: ListView(
                children: [

                  Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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

                  Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
                  ),Padding(
                    padding: const EdgeInsets.fromLTRB(0,18.0,0,0),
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
              icon: Center(
                child: SvgPicture.asset("assets/icons/analysiswhite.svg",
                  height: 23,
                  width: 23,
                  ),
              ),
              label: "Analysis",
            ),
            BottomNavigationBarItem(
              icon: Container( height: 40,
                  width: 53,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.MainGreen,
                  ),child: Center(
                    child: SvgPicture.asset("assets/icons/transactiondark.svg",
                      height: 23,
                      width: 23,
                      colorFilter: ColorFilter.mode(
                        AppColors.DarkModeGreenBar,
                        BlendMode.srcIn,
                      ),),
                  )),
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
