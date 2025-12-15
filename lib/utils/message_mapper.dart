import '../models/analysis_message_model.dart';

class MessageMapper {
  static AnalysisMessageModel messages = AnalysisMessageModel.defaultMessages();

  static String getGeneralResult(bool isCrudo) {
    return isCrudo ? messages.generalResultCrudo : messages.generalResultNormal;
  }

  static String getLowMatchMessage(bool isCrudo) {
    return isCrudo ? messages.lowMatchCrudo : messages.lowMatchNormal;
  }

  static String getFinalRecommendation(bool isCrudo) {
    return isCrudo ? messages.finalRecommendationCrudo : messages.finalRecommendationNormal;
  }
}