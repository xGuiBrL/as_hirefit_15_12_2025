import 'package:flutter/foundation.dart';
import '../models/cv_model.dart';
import '../models/job_offer_model.dart';
import '../models/match_result_model.dart';
import '../services/semantic_similarity_service.dart';
import '../services/classification_service.dart';
import '../utils/message_builder.dart';

class AnalysisViewModel extends ChangeNotifier {
  MatchResultModel? _result;
  bool _isLoading = false;
  String? _error;

  MatchResultModel? get result => _result;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final SemanticSimilarityService _similarityService = SemanticSimilarityService();
  final ClassificationService _classificationService = ClassificationService();

  Future<void> analyzeMatch(CVModel cv, JobOfferModel job, bool isCrudoMode) async {
    _error = null;
    _isLoading = true;
    notifyListeners();

    try {
      // Calculate similarity
      double similarity = await _similarityService.calculateSimilarity(cv.content ?? '', job.description ?? '');
      double matchScore = (similarity * 100);

      // Classify
      String level = await _classificationService.classifyMatch(matchScore.toDouble());

      // Build messages
      var messages = MessageBuilder.buildMessages(matchScore.toDouble(), isCrudoMode);

      // Generate reasons, missing skills, recommendations based on score
      List<String> reasons = [];
      List<String> missingSkills = [];
      List<String> recommendations = [];

      if (matchScore >= 70) {
        reasons = ['Excelente alineación de habilidades', 'Experiencia relevante'];
        missingSkills = [];
        recommendations = [messages['recomendacion']];
      } else if (matchScore >= 40) {
        reasons = ['Algunas habilidades coinciden'];
        missingSkills = ['Habilidades adicionales podrían ser útiles'];
        recommendations = [messages['recomendacion']];
      } else {
        reasons = ['Pocas coincidencias encontradas'];
        missingSkills = job.requiredSkills;
        recommendations = [messages['recomendacion']];
      }

      _result = MatchResultModel(
        matchScore: matchScore,
        level: level,
        reasons: reasons,
        missingSkills: missingSkills,
        recommendations: recommendations,
        recommendation: messages['recomendacion'],
      );
    } catch (e) {
      _error = 'Error en el análisis: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}