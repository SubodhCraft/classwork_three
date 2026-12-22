class AreaOfCircleModel {
  final double radius;

  const AreaOfCircleModel({required this.radius});

  double calculate() {
    return 3.14 * radius * radius;
  }
}
