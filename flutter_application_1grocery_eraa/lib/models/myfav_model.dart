class MyfavModel {
  final String title;
  final String image;
  final String subtitle;
  final double price;

  MyfavModel({
    required this.title,
    required this.image,
    required this.subtitle,
    required this.price,
  });
}

List<MyfavModel> myfavList = [
  MyfavModel(
    image: "assets/co.png",
    title: "Diet Coke",
    subtitle: "355ml, Price",
    price: 1.99,
  ),
  MyfavModel(
    image: "assets/sp.png",
    title: "Sprite Can",
    subtitle: "4pcs, Price",
    price: 1.99,
  ),
  MyfavModel(
    image: "assets/co2.png",
    title: "Coca Cola Can",
    subtitle: "325ml, Price",
    price: 4.99,
  ),
  MyfavModel(
    image: "assets/pep.png",
    title: "Pepsi Can",
    subtitle: "330ml, Price",
    price: 4.99,
  ),
];
