abstract class Subscription {
  final int id;
  final int duration;
  final String name;
  final String price;

  const Subscription({
    required this.id,
    required this.duration,
    required this.name,
    required this.price,
  });
}
