import '../models/job_offer_model.dart';

class JobParserService {
  Future<JobOfferModel> parseJobOffer(String text) async {
    // Extraer información básica del texto de la oferta laboral
    String title = _extractTitle(text);
    List<String> requiredSkills = _extractSkills(text);
    List<String> optionalSkills = _extractOptionalSkills(text);
    int requiredYearsOfExperience = _extractYearsOfExperience(text);
    List<String> keywords = _extractKeywords(text);

    return JobOfferModel(
      title: title,
      description: text,
      requiredSkills: requiredSkills,
      optionalSkills: optionalSkills,
      requiredYearsOfExperience: requiredYearsOfExperience,
      keywords: keywords,
      source: 'text',
    );
  }

  String _extractTitle(String text) {
    // Buscar posibles títulos en las primeras líneas
    List<String> lines = text.split('\n').where((line) => line.trim().isNotEmpty).toList();
    if (lines.isNotEmpty) {
      String firstLine = lines[0].trim();
      // Si la primera línea parece un título (menos de 100 caracteres y no termina en punto)
      if (firstLine.length < 100 && !firstLine.endsWith('.')) {
        return firstLine;
      }
    }
    return 'Oferta Laboral';
  }

  List<String> _extractSkills(String text) {
    // Lista de skills técnicas comunes a buscar
    List<String> commonSkills = [
      'Flutter', 'Dart', 'Java', 'Kotlin', 'Swift', 'React', 'Angular', 'Vue',
      'JavaScript', 'TypeScript', 'Python', 'Node.js', 'Spring', 'Hibernate',
      'SQL', 'MySQL', 'PostgreSQL', 'MongoDB', 'Firebase', 'AWS', 'Azure',
      'Docker', 'Kubernetes', 'Git', 'Android', 'iOS', 'Mobile', 'Web'
    ];

    List<String> foundSkills = [];
    String lowerText = text.toLowerCase();

    for (String skill in commonSkills) {
      if (lowerText.contains(skill.toLowerCase())) {
        foundSkills.add(skill);
      }
    }

    return foundSkills.isNotEmpty ? foundSkills : ['Flutter', 'Dart'];
  }

  List<String> _extractOptionalSkills(String text) {
    // Skills opcionales comunes
    List<String> optionalSkills = [
      'Firebase', 'AWS', 'Azure', 'Docker', 'Kubernetes', 'Git', 'CI/CD'
    ];

    List<String> foundSkills = [];
    String lowerText = text.toLowerCase();

    for (String skill in optionalSkills) {
      if (lowerText.contains(skill.toLowerCase())) {
        foundSkills.add(skill);
      }
    }

    return foundSkills;
  }

  int _extractYearsOfExperience(String text) {
    // Buscar patrones de años de experiencia
    RegExp expRegex = RegExp(r'(\d+)\s*(?:años?|years?)\s*(?:de\s*)?experiencia', caseSensitive: false);
    Match? match = expRegex.firstMatch(text);

    if (match != null) {
      return int.tryParse(match.group(1) ?? '2') ?? 2;
    }

    // Buscar otros patrones
    if (text.toLowerCase().contains('junior') || text.toLowerCase().contains('jr')) {
      return 0;
    } else if (text.toLowerCase().contains('senior') || text.toLowerCase().contains('sr')) {
      return 5;
    }

    return 2; // Default
  }

  List<String> _extractKeywords(String text) {
    // Extraer palabras clave del texto
    List<String> keywords = [];
    String lowerText = text.toLowerCase();

    List<String> commonKeywords = [
      'Mobile', 'Web', 'Backend', 'Frontend', 'Fullstack', 'Cross-platform',
      'Desarrollo', 'Development', 'Aplicación', 'App', 'Proyecto', 'Team'
    ];

    for (String keyword in commonKeywords) {
      if (lowerText.contains(keyword.toLowerCase())) {
        keywords.add(keyword);
      }
    }

    return keywords.isNotEmpty ? keywords : ['Mobile', 'Desarrollo'];
  }
}