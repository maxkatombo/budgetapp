class SliderModel {
  String image;

  // Constructor for variables
  SliderModel({required this.image});

  void setImage(String getImage) {
    image = getImage;
  }

  String getImage() {
    return image;
  }
}

// List created
List<SliderModel> getSlides() {
  List<SliderModel> slides = [];
  SliderModel sliderModel = SliderModel(image: '');

  // Item 1
  sliderModel.setImage(
    "assets/images/onboarding/bank-card-mobile-phone-online-payment-removebg-preview 1.png",
  );

  slides.add(sliderModel);

  sliderModel = SliderModel(image: '');

  // Item 2
  sliderModel.setImage(
    "assets/images/onboarding/ilustracion-3d-mano-dinero-blanco-removebg-preview 1.png",
  );

  slides.add(sliderModel);

  sliderModel = SliderModel(image: '');

  return slides;
}
