class JobOfferModel {
  final String? title;
  final String? description;
  final List<String> requiredSkills;
  final List<String> optionalSkills;
  final int requiredYearsOfExperience;
  final List<String> keywords;
  final String? source; // text or url

  JobOfferModel({
    this.title,
    this.description,
    required this.requiredSkills,
    required this.optionalSkills,
    required this.requiredYearsOfExperience,
    required this.keywords,
    this.source,
  });

  factory JobOfferModel.fromJson(Map<String, dynamic> json) {
    return JobOfferModel(
      title: json['title'],
      description: json['description'],
      requiredSkills: List<String>.from(json['requiredSkills'] ?? []),
      optionalSkills: List<String>.from(json['optionalSkills'] ?? []),
      requiredYearsOfExperience: json['requiredYearsOfExperience'] ?? 0,
      keywords: List<String>.from(json['keywords'] ?? []),
      source: json['source'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'requiredSkills': requiredSkills,
      'optionalSkills': optionalSkills,
      'requiredYearsOfExperience': requiredYearsOfExperience,
      'keywords': keywords,
      'source': source,
    };
  }
}