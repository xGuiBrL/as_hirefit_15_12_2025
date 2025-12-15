import 'package:flutter/foundation.dart';
import 'package:file_picker/file_picker.dart';
import '../models/cv_model.dart';
import '../services/resume_parser_service.dart';

class UploadCvViewModel extends ChangeNotifier {
  CVModel? _cv;
  bool _isLoading = false;
  String? _error;

  CVModel? get cv => _cv;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final ResumeParserService _tikaService = ResumeParserService();

  Future<void> pickAndParseCV() async {
    _error = null;
    _isLoading = true;
    notifyListeners();

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx'],
        withData: true,
      );

      if (result != null) {
        PlatformFile file = result.files.first;
        
        // Validar que los bytes del archivo estén disponibles
        if (file.bytes == null || file.bytes!.isEmpty) {
          _error = 'No se pudieron leer los bytes del archivo. Asegúrate de que el archivo no esté dañado y vuelve a intentarlo.';
          return;
        }
        
        _cv = await _tikaService.extractText(file.name, file.bytes!);
      }
    } catch (e) {
      _error = 'Error al procesar el CV: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}