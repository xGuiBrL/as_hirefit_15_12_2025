import 'dart:convert';
import 'package:http/http.dart' as http;

class SemanticSimilarityService {
  static const String apiUrl =
      'https://api-inference.huggingface.co/models/sentence-transformers/all-MiniLM-L6-v2';

  /// Tecnologías agrupadas por categoría semántica
  static const Map<String, List<String>> _techCategories = {
    'frontend': [
      'react',
      'angular',
      'vue',
      'html',
      'css',
      'javascript',
      'typescript',
      'bootstrap',
      'tailwind',
    ],
    'backend': [
      'java',
      'spring',
      'spring boot',
      'node',
      'node.js',
      'php',
      'laravel',
      'python',
      'django',
      'flask',
      'c#',
      '.net',
    ],
    'mobile': [
      'flutter',
      'react native',
      'android',
      'ios',
      'kotlin',
      'swift',
    ],
    'database': [
      'sql',
      'mysql',
      'postgresql',
      'mongodb',
      'sqlite',
      'oracle',
    ],
    'devops': [
      'git',
      'github',
      'gitlab',
      'docker',
      'ci/cd',
      'linux',
    ],
    'api': [
      'api',
      'apis',
      'rest',
      'graphql',
      'microservices',
    ],
  };

  /// =========================
  /// MÉTODO PRINCIPAL
  /// =========================
  Future<double> calculateSimilarity(String cvText, String jobText) async {
    final normalizedCv = _normalizeText(cvText);
    final normalizedJob = _normalizeText(jobText);

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'inputs': {
            'source_sentence': normalizedCv,
            'sentences': [normalizedJob],
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is List && data.isNotEmpty && data.first is num) {
          return (data.first as num).toDouble().clamp(0.0, 1.0);
        }
      }

      // Si la API falla o responde vacío → fallback
      return _calculateFallbackSimilarity(normalizedCv, normalizedJob);
    } catch (_) {
      return _calculateFallbackSimilarity(normalizedCv, normalizedJob);
    }
  }

  /// =========================
  /// FALLBACK LOCAL (ROBUSTO)
  /// =========================
  double _calculateFallbackSimilarity(String text1, String text2) {
    final words1 = _tokenize(text1);
    final words2 = _tokenize(text2);

    if (words1.isEmpty || words2.isEmpty) return 0.0;

    final intersection = words1.intersection(words2).length;
    final union = words1.union(words2).length;

    if (union == 0) return 0.0;

    final jaccard = intersection / union;

    // Boost leve para coincidencias relevantes
    final boosted = jaccard * (1 + (intersection / words1.length) * 0.3);

    // Piso mínimo para evitar resultados absurdos
    return boosted.clamp(0.15, 1.0);
  }

  /// =========================
  /// NORMALIZACIÓN SEMÁNTICA
  /// =========================
  String _normalizeText(String text) {
    if (text.isEmpty) return text;

    String normalized = text.toLowerCase();

    _techCategories.forEach((category, technologies) {
      for (final tech in technologies) {
        final regex = RegExp(r'\b' + RegExp.escape(tech) + r'\b');

        if (regex.hasMatch(normalized)) {
          // 🔥 NO reemplazamos, ENRIQUECEMOS
          normalized =
              normalized.replaceAll(regex, '$tech $category');
        }
      }
    });

    return normalized;
  }

  /// =========================
  /// TOKENIZADOR LIMPIO
  /// =========================
  Set<String> _tokenize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 2)
        .toSet();
  }
}
