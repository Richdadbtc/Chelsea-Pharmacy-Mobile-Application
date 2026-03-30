enum QuestionType { shortText, longText, yesNo, singleChoice, multiChoice }

class Question {
  final String id;
  final String questionnaireId;
  final String text;
  final QuestionType type;
  final bool required;
  final List<String> options;
  final int order;

  Question({
    required this.id,
    required this.questionnaireId,
    required this.text,
    required this.type,
    required this.required,
    required this.options,
    required this.order,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      questionnaireId: json['questionnaireId'],
      text: json['text'],
      type: _parseQuestionType(json['type']),
      required: json['required'] ?? false,
      options: List<String>.from(json['options'] ?? []),
      order: json['order'],
    );
  }

  static QuestionType _parseQuestionType(String type) {
    switch (type) {
      case 'shortText':
        return QuestionType.shortText;
      case 'longText':
        return QuestionType.longText;
      case 'yesNo':
        return QuestionType.yesNo;
      case 'singleChoice':
        return QuestionType.singleChoice;
      case 'multiChoice':
        return QuestionType.multiChoice;
      default:
        return QuestionType.shortText;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionnaireId': questionnaireId,
      'text': text,
      'type': type.name,
      'required': required,
      'options': options,
      'order': order,
    };
  }
}

class Questionnaire {
  final String id;
  final String serviceId;
  final List<Question> questions;
  final DateTime createdAt;
  final DateTime updatedAt;

  Questionnaire({
    required this.id,
    required this.serviceId,
    required this.questions,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Questionnaire.fromJson(Map<String, dynamic> json) {
    return Questionnaire(
      id: json['id'],
      serviceId: json['serviceId'],
      questions: (json['questions'] as List<dynamic>?)
              ?.map((q) => Question.fromJson(q))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'questions': questions.map((q) => q.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
