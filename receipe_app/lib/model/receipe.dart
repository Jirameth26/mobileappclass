class Recipe {
  String imageUrl;
  String imgLabel;

  Recipe(this.imageUrl, this.imgLabel);

  static List<Recipe> samples = [
    Recipe('assets/images/greencurry.webp', 'Green Curry'),
    Recipe('assets/images/khaosoi.webp', 'Khao Soi'),
    Recipe('assets/images/padthai.webp', 'Pad Thai'),
  ];
}
