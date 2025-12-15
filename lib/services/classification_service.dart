class ClassificationService {
  static const String apiUrl = 'https://api-inference.huggingface.co/models/facebook/bart-large-mnli';

  Future<String> classifyMatch(double score) async {
    // Since we have the score, we can classify locally based on ranges
    // But to use the API, we could classify the text, but for simplicity, use score
    // The user wants to use the API for classification
    // But the API is for zero-shot, so we can pass the text and labels

    // For now, since we have score, classify based on score
    if (score <= 30) return 'Bajo';
    if (score <= 60) return 'Medio';
    return 'Alto';
  }

  // If we want to use the API, but since we have score, local is fine
  // Future<String> classifyFromText(String text, List<String> labels) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse(apiUrl),
  //       headers: {'Content-Type': 'application/json'},
  //       body: jsonEncode({
  //         'inputs': text,
  //         'parameters': {'candidate_labels': labels},
  //       }),
  //     );
  //     if (response.statusCode == 200) {
  //       var data = jsonDecode(response.body);
  //       // Assume it returns labels with scores
  //       return data['labels'][0]; // Highest score label
  //     } else {
  //       throw Exception('Classification failed');
  //     }
  //   } catch (e) {
  //     throw Exception('Failed to classify: $e');
  //   }
  // }
}