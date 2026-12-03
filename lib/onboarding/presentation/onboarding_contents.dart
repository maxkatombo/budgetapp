class OnboardingContents {
  final String title;
  final String image;
  final String desc;

  OnboardingContents({
    required this.title,
    required this.image,
    required this.desc,
  });
}

List<OnboardingContents> contents = [
  OnboardingContents(
    title: "Welcome To Expense Manager",
    image: "assets/images/onboarding/bank-card-mobile-phone-online-payment-removebg-preview 1.png",
    desc: "Track Your Expenses and get results .",
  ),
  OnboardingContents(
    title: "Stay organized with Finwise",
    image: "assets/images/onboarding/ilustracion-3d-mano-dinero-blanco-removebg-preview 1.png",
    desc:
        "Are you ready to take control of your finaces?.",
  ),
  
];