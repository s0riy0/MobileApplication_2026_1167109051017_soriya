class Uniqlo {
  String imageUrl;
  String imgLabel;

  Uniqlo(this.imageUrl, this.imgLabel);

  static List<Uniqlo> samples = [
    Uniqlo(
      'assets/images/airism_oversized_tshirt.jpg',
      'AIRism Cotton Oversized T-Shirt',
    ),
    Uniqlo('assets/images/oxford_shirt.jpg', 'Oxford Slim Fit Shirt'),
    Uniqlo(
      'assets/images/ultra_light_down_jacket.jpg',
      'Ultra Light Down Jacket',
    ),
    Uniqlo('assets/images/wide_fit_cargo_pants.jpg', 'Wide Fit Cargo Pants'),
    Uniqlo(
      'assets/images/fleece_full_zip_jacket.jpg',
      'Fleece Full-Zip Jacket',
    ),
  ];
}
