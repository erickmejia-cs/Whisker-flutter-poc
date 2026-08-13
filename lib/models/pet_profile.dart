import 'cms_asset.dart';

const Map<String, String> zodiacGlyphs = {
  'Aries': '♈',
  'Taurus': '♉',
  'Gemini': '♊',
  'Cancer': '♋',
  'Leo': '♌',
  'Virgo': '♍',
  'Libra': '♎',
  'Scorpio': '♏',
  'Sagittarius': '♐',
  'Capricorn': '♑',
  'Aquarius': '♒',
  'Pisces': '♓',
};

class PetProfile {
  final String uid;
  final String name;
  final CmsAsset? photo;
  final String? breed;
  final String? environment;
  final String? sex;
  final int? ageYears;
  final String? zodiacSign;

  const PetProfile({
    required this.uid,
    required this.name,
    required this.photo,
    this.breed,
    this.environment,
    this.sex,
    this.ageYears,
    this.zodiacSign,
  });

  String? get zodiacGlyph =>
      zodiacSign == null ? null : zodiacGlyphs[zodiacSign];

  /// e.g. "Shih Tzu • Indoor Male • 6 yrs"
  String get subtitle {
    final parts = <String>[];
    if (breed != null && breed!.isNotEmpty) parts.add(breed!);
    final environmentSex = [environment, sex]
        .whereType<String>()
        .where((s) => s.isNotEmpty)
        .join(' ');
    if (environmentSex.isNotEmpty) parts.add(environmentSex);
    if (ageYears != null) parts.add('$ageYears yrs');
    return parts.join(' • ');
  }

  factory PetProfile.fromJson(Map<String, dynamic> json) {
    return PetProfile(
      uid: json['uid'] as String,
      name: json['title'] as String,
      photo: CmsAsset.fromJsonOrNull(json['photo']),
      breed: json['breed'] as String?,
      environment: json['environment'] as String?,
      sex: json['sex'] as String?,
      ageYears: (json['age_years'] as num?)?.toInt(),
      zodiacSign: json['zodiac_sign'] as String?,
    );
  }
}
