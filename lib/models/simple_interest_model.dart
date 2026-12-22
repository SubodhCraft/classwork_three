class SimpleInterestModel {
  final double principal;
  final double rate;
  final double time;

  const SimpleInterestModel({
    required this.principal,
    required this.rate,
    required this.time,
  });

  double calculate() {
    return (principal * rate * time) / 100;
  }
}
