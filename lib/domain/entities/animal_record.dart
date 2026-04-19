enum AnimalType {
  cow,
  buffalo,
  goat,
  sheep;

  String get displayName {
    switch (this) {
      case AnimalType.cow:
        return 'গরু';
      case AnimalType.buffalo:
        return 'মহিষ';
      case AnimalType.goat:
        return 'ছাগল';
      case AnimalType.sheep:
        return 'ভেড়া';
    }
  }

  String get icon {
    switch (this) {
      case AnimalType.cow:
        return '🐄';
      case AnimalType.buffalo:
        return '🐃';
      case AnimalType.goat:
        return '🐐';
      case AnimalType.sheep:
        return '🐑';
    }
  }
}

class AnimalRecord {
  final String id;
  final String? nickname;
  final AnimalType type;
  final double lengthInches;
  final double chestInches;
  final double calculatedWeight;
  final String date;
  
  // Additional details
  final String age;
  final String teethCount;
  final String sellerInfo;
  final String geneticLine;

  const AnimalRecord({
    required this.id,
    this.nickname,
    required this.type,
    required this.lengthInches,
    required this.chestInches,
    required this.calculatedWeight,
    required this.date,
    this.age = '',
    this.teethCount = '',
    this.sellerInfo = '',
    this.geneticLine = '',
  });

  factory AnimalRecord.calculate({
    required String id,
    String? nickname,
    required AnimalType type,
    required double length,
    required double chest,
    String age = '',
    String teeth = '',
    String seller = '',
    String genetics = '',
  }) {
    // Formula: Weight (kg) = (Length × Girth²) ÷ 660
    final weight = (length * (chest * chest)) / 660;
    
    return AnimalRecord(
      id: id,
      nickname: nickname,
      type: type,
      lengthInches: length,
      chestInches: chest,
      calculatedWeight: weight,
      date: DateTime.now().toIso8601String(),
      age: age,
      teethCount: teeth,
      sellerInfo: seller,
      geneticLine: genetics,
    );
  }
}
