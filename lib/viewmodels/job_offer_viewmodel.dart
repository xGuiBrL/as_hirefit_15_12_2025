import 'package:flutter/foundation.dart';
import '../models/job_offer_model.dart';
import '../services/job_parser_service.dart';

class JobOfferViewModel extends ChangeNotifier {
  JobOfferModel? _jobOffer;
  bool _isLoading = false;
  String? _error;

  JobOfferModel? get jobOffer => _jobOffer;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final JobParserService _parserService = JobParserService();

  Future<void> parseJobOffer(String text) async {
    _error = null;
    _isLoading = true;
    notifyListeners();

    try {
      _jobOffer = await _parserService.parseJobOffer(text);
    } catch (e) {
      _error = 'Error al procesar la oferta: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}