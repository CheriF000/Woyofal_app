enum TypeRecharge { standard, urgence }

class Recharge {
  final String id;
  final String menage;
  final int montantFCFA;
  final double kwhObtenus;
  final DateTime date;
  final TypeRecharge type;

  Recharge({
    required this.id,
    required this.menage,
    required this.montantFCFA,
    required this.kwhObtenus,
    required this.date,
    required this.type,
  });

  double get coutParKwh => montantFCFA / kwhObtenus;
}