enum ServiceType { online, inPerson, both }

class Service {
  final String id;
  final String name;
  final String? serviceImage;
  final String category;
  final String? description;
  final int duration;
  final double price;
  final ServiceType type;
  final String? questionnaireId;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Service({
    required this.id,
    required this.name,
    this.serviceImage,
    required this.category,
    this.description,
    required this.duration,
    required this.price,
    required this.type,
    this.questionnaireId,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      serviceImage: json['serviceImage'],
      category: json['category'],
      description: json['description'],
      duration: json['duration'] is int ? json['duration'] : int.parse(json['duration'].toString()),
      price: double.parse(json['price'].toString()),
      type: _parseServiceType(json['type']),
      questionnaireId: json['questionnaireId'],
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  static ServiceType _parseServiceType(String type) {
    switch (type) {
      case 'online':
        return ServiceType.online;
      case 'inPerson':
        return ServiceType.inPerson;
      case 'both':
      default:
        return ServiceType.both;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'serviceImage': serviceImage,
      'category': category,
      'description': description,
      'duration': duration,
      'price': price,
      'type': type.name,
      'questionnaireId': questionnaireId,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
