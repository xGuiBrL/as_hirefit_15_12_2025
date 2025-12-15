class MatchResultModel {
  final double matchScore; // 0-100
  final String level; // 'Bajo', 'Medio', 'Alto'
  final List<String> reasons;
  final List<String> missingSkills;
  final List<String> recommendations;
  final String recommendation; // For backward compatibility

  MatchResultModel({
    required this.matchScore,
    required this.level,
    required this.reasons,
    required this.missingSkills,
    required this.recommendations,
    required this.recommendation,
  });

  factory MatchResultModel.fromJson(Map<String, dynamic> json) {
    return MatchResultModel(
      matchScore: json['matchScore'] ?? 0.0,
      level: json['level'] ?? 'Bajo',
      reasons: List<String>.from(json['reasons'] ?? []),
      missingSkills: List<String>.from(json['missingSkills'] ?? []),
      recommendations: List<String>.from(json['recommendations'] ?? []),
      recommendation: json['recommendation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchScore': matchScore,
      'level': level,
      'reasons': reasons,
      'missingSkills': missingSkills,
      'recommendations': recommendations,
      'recommendation': recommendation,
    };
  }
}