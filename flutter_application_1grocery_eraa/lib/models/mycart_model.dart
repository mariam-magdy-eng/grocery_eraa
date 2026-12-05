class MycartModel {
  final String title;
  final String image;
  final String subtitle;

  MycartModel({
    required this.title,
    required this.image,
    required this.subtitle,
  });
}

List<MycartModel> mycartList = [
  MycartModel(
    title: "Bell Pepper Red",
    image: "assets/redpepper.png",
    subtitle: "1kg, Price",
  ),
  MycartModel(
    title: "Egg Chicken Red",
    image: "assets/egg2.png",
    subtitle: "4pcs, Price",
  ),
  MycartModel(
    title: "Organic Bananas",
    image: 'assets/banana.png',
    subtitle: '12kg, Price',
  ),
  MycartModel(
    title: "Ginger",
    image: "assets/ginger.png",
    subtitle: "250gm, Price",
  ),
];
