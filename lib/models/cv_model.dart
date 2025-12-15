class CVModel {
  final String? fileName;
  final String? content;
  final List<String> experience;
  final List<String> skills;
  final List<String> education;
  final int yearsOfExperience;
  final List<String> keywords;

  CVModel({
    this.fileName,
    this.content,
    required this.experience,
    required this.skills,
    required this.education,
    required this.yearsOfExperience,
    required this.keywords,
  });

  factory CVModel.fromJson(Map<String, dynamic> json) {
    return CVModel(
      fileName: json['fileName'],
      content: json['content'],
      experience: List<String>.from(json['experience'] ?? []),
      skills: List<String>.from(json['skills'] ?? []),
      education: List<String>.from(json['education'] ?? []),
      yearsOfExperience: json['yearsOfExperience'] ?? 0,
      keywords: List<String>.from(json['keywords'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'content': content,
      'experience': experience,
      'skills': skills,
      'education': education,
      'yearsOfExperience': yearsOfExperience,
      'keywords': keywords,
    };
  }
}