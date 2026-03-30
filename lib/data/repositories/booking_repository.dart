import '../../data/models/service_model.dart';
import '../../data/models/questionnaire_model.dart';
import '../../data/models/booking_model.dart';
import '../../data/services/api_client.dart';
import '../../data/services/api_endpoints.dart';

class BookingRepository {
  final ApiClient _apiClient;

  BookingRepository(this._apiClient);

  Future<List<Service>> getServices() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.services);
      if (response.statusCode == 200) {
        return (response.data['data'] as List<dynamic>)
            .map((s) => Service.fromJson(s))
            .toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }

  Future<Service?> getServiceById(String id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.serviceById(id));
      if (response.statusCode == 200) {
        return Service.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<Booking?> createBooking(Map<String, dynamic> bookingData) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.bookings,
        data: bookingData,
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return Booking.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyBookingOtp(String bookingId, String otp) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.verifyBookingOtp,
        data: {
          'bookingId': bookingId,
          'otp': otp,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }
}
