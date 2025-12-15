class AnalysisMessageModel {
  final String generalResultNormal;
  final String generalResultCrudo;
  final String lowMatchNormal;
  final String lowMatchCrudo;
  final String finalRecommendationNormal;
  final String finalRecommendationCrudo;

  AnalysisMessageModel({
    required this.generalResultNormal,
    required this.generalResultCrudo,
    required this.lowMatchNormal,
    required this.lowMatchCrudo,
    required this.finalRecommendationNormal,
    required this.finalRecommendationCrudo,
  });

  // Factory for default messages
  factory AnalysisMessageModel.defaultMessages() {
    return AnalysisMessageModel(
      generalResultNormal: 'Tu CV tiene una base sólida, pero no está bien alineado con esta oferta.',
      generalResultCrudo: 'Este CV no encaja con la oferta y sería descartado en la primera criba.',
      lowMatchNormal: 'El perfil cubre algunos requisitos, pero faltan elementos clave.',
      lowMatchCrudo: 'No cumple el mínimo para pasar un filtro ATS.',
      finalRecommendationNormal: 'Con ajustes claros, este CV puede mejorar su compatibilidad.',
      finalRecommendationCrudo: 'No apliques con este CV. Arréglalo antes.',
    );
  }
}