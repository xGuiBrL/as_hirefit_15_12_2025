import 'package:http/http.dart' as http;
import '../models/cv_model.dart';

class ResumeParserService {
  //static const String tikaUrl = 'http://192.168.0.9:9998/tika';
  //static const String tikaUrl = 'http://localhost:9998/tika';
  static const String tikaUrl = 'http://10.0.2.2:9998/tika';

  Future<CVModel> extractText(String fileName, List<int> bytes) async {
    try {
      final response = await http.put(
        Uri.parse(tikaUrl),
        headers: {
          'Accept': 'text/plain',
          'Content-Type': 'application/octet-stream',
        },
        body: bytes,
      );

      // Debug logs para verificar respuesta de Apache Tika
      print('🔍 Tika Response Status Code: ${response.statusCode}');
      print('🔍 Tika Response Body (primeros 500 chars): ${response.body.length > 500 ? response.body.substring(0, 500) + "..." : response.body}');

      if (response.statusCode == 200) {
        String extractedText = response.body;
        return CVModel(
          fileName: fileName,
          content: extractedText,
          experience: [], // No parsed, just text
          skills: [],
          education: [],
          yearsOfExperience: 0,
          keywords: [],
        );
      } else {
        throw Exception('Error extracting text: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to Tika server: $e');
    }
  }
}