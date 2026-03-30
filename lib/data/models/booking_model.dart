enum BookingStatus { pendingVerification, confirmed, cancelled }
enum BookingType { online, inPerson }

class BookingAnswer {
  final String? id;
  final String questionId;
  final dynamic answer; // Can be String, bool, or List<String>

  BookingAnswer({
    this.id,
    required this.questionId,
    required this.answer,
  });

  factory BookingAnswer.fromJson(Map<String, dynamic> json) {
    return BookingAnswer(
      id: json['id'],
      questionId: json['questionId'],
      answer: json['answer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'questionId': questionId,
      'answer': answer.toString(), // Backend expects string (stored as JSON)
    };
  }
}

class Booking {
  final String id;
  final String serviceId;
  final String slotId;
  final String adminId;
  final String? consultantId;
  final BookingType bookingType;
  final String? userId;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? dateOfBirth;
  final String? reason;
  final List<BookingAnswer> answers;
  final String? referenceCode;
  final BookingStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Booking({
    required this.id,
    required this.serviceId,
    required this.slotId,
    required this.adminId,
    this.consultantId,
    required this.bookingType,
    this.userId,
    this.fullName,
    this.email,
    this.phone,
    this.dateOfBirth,
    this.reason,
    required this.answers,
    this.referenceCode,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      serviceId: json['serviceId'],
      slotId: json['slotId'],
      adminId: json['adminId'],
      consultantId: json['consultantId'],
      bookingType: _parseBookingType(json['bookingType']),
      userId: json['userId'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      dateOfBirth: json['dateOfBirth'],
      reason: json['reason'],
      answers: (json['answers'] as List<dynamic>?)
              ?.map((a) => BookingAnswer.fromJson(a))
              .toList() ??
          [],
      referenceCode: json['referenceCode'],
      status: _parseBookingStatus(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  static BookingType _parseBookingType(String type) {
    return type == 'online' ? BookingType.online : BookingType.inPerson;
  }

  static BookingStatus _parseBookingStatus(String status) {
    switch (status) {
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'cancelled':
        return BookingStatus.cancelled;
      case 'pendingVerification':
      default:
        return BookingStatus.pendingVerification;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'slotId': slotId,
      'adminId': adminId,
      'consultantId': consultantId,
      'bookingType': bookingType.name,
      'userId': userId,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth,
      'reason': reason,
      'answers': answers.map((a) => a.toJson()).toList(),
      'referenceCode': referenceCode,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
