import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../shared/widgets/custom_button.dart';
import '../controllers/appointment_controller.dart';
import '../../../routes/app_routes.dart';

class VideoConsultationScreen extends GetView<AppointmentController> {
  const VideoConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Doctor's Video (Main background)
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1580281658628-1877a03c82d1?q=80&w=1000&auto=format&fit=crop', // Professional doctor image
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey.shade900,
                child: Center(
                  child: Icon(Icons.person, color: Colors.white.withValues(alpha: 0.1), size: 100.sp),
                ),
              ),
            ),
          ),
          
          // Header Overlay
          Positioned(
            top: 60.h,
            left: 24.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Dr. Sarah Michel',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '05:32/30:00 mins',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Patient's Video (Small overlay)
          Positioned(
            top: 60.h,
            right: 24.w,
            child: Obx(() => Container(
              width: 120.w,
              height: 160.h,
              decoration: BoxDecoration(
                color: controller.isCameraOn.value ? Colors.transparent : Colors.black.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1.w),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: controller.isCameraOn.value
                    ? Image.network(
                        'https://images.unsplash.com/photo-1599351431613-18ef1fdd27e1?q=80&w=200&auto=format&fit=crop',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey.shade800,
                          child: Center(
                            child: Icon(Icons.person, color: Colors.white.withValues(alpha: 0.5), size: 40.sp),
                          ),
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.videocam_off_outlined, color: Colors.grey.shade300, size: 32.sp),
                          SizedBox(height: 8.h),
                          Text(
                            'Camera off',
                            style: TextStyle(
                              color: Colors.grey.shade300,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
              ),
            )),
          ),

          Positioned(
            top: 232.h,
            right: 24.w,
            child: Obx(() {
              if (controller.isMicOn.value) return const SizedBox.shrink();
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.mic_off_outlined, color: Colors.grey.shade300, size: 16.sp),
                    SizedBox(width: 6.w),
                    Text(
                      'Muted',
                      style: TextStyle(
                        color: Colors.grey.shade300,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          // Transcript Overlay or Button
          Positioned(
            bottom: 120.h,
            left: 24.w,
            right: 24.w,
            child: Obx(() => controller.isTranscriptVisible.value
                ? _buildTranscriptOverlay()
                : Center(
                    child: GestureDetector(
                      onTap: () => controller.isTranscriptVisible.value = true,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20.sp),
                            SizedBox(width: 8.w),
                            Text(
                              'Show Transcript',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(Icons.keyboard_arrow_up, color: Colors.white, size: 20.sp),
                          ],
                        ),
                      ),
                    ),
                  )),
          ),

          // Bottom Controls
          Positioned(
            bottom: 40.h,
            left: 24.w,
            right: 24.w,
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  controller.isCameraOn.value ? Icons.camera_alt_outlined : Icons.videocam_off_outlined,
                controller.isCameraOn.value
                    ? Colors.white.withValues(alpha: 0.26)
                    : const Color(0xFFF24E4E).withValues(alpha: 0.22),
                iconColor: controller.isCameraOn.value ? Colors.white : const Color(0xFFF24E4E),
                  onTap: () => controller.isCameraOn.toggle(),
                ),
                _buildControlButton(
                  Icons.call_end,
                  const Color(0xFFF24E4E),
                  isEndCall: true,
                  onTap: _showEndCallConfirmationDialog,
                ),
                _buildControlButton(
                  controller.isMicOn.value ? Icons.mic_none_outlined : Icons.mic_off_outlined,
                controller.isMicOn.value
                    ? Colors.white.withValues(alpha: 0.26)
                    : const Color(0xFFF24E4E).withValues(alpha: 0.22),
                iconColor: controller.isMicOn.value ? Colors.white : const Color(0xFFF24E4E),
                  onTap: () => controller.isMicOn.toggle(),
                ),
              ],
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(
    IconData icon,
    Color color, {
    bool isEndCall = false,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70.w,
        height: 70.w,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: isEndCall ? 32.sp : 28.sp,
        ),
      ),
    );
  }

  void _showCallEndedDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF2FA6A8),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 6.w),
                ),
                child: Icon(Icons.call, color: Colors.white, size: 40.sp),
              ),
              SizedBox(height: 24.h),
              Text(
                'Consultation Ended',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Your consultation has been completed successfully.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 32.h),
              _buildInfoRow(
                icon: Icons.chat_bubble_outline,
                text: 'Your records will be saved automatically.',
              ),
              SizedBox(height: 16.h),
              _buildInfoRow(
                icon: Icons.info_outline,
                text: "Your Pharmacist will review your notes.",
              ),
              SizedBox(height: 32.h),
              CustomButton(
                text: 'Back Home',
                onPressed: () {
                  Get.back();
                  Get.offAllNamed(AppRoutes.main);
                },
                backgroundImage: 'assets/icons/main_button.png',
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void _showEndCallConfirmationDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'End Consultation?',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E232C),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Are you sure you want to end this consultation?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Cancel',
                      onPressed: () => Get.back(),
                      backgroundColor: Colors.white,
                      textColor: const Color(0xFF1E232C),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      text: 'End Call',
                      onPressed: () {
                        Get.back();
                        controller.endCall();
                        _showCallEndedDialog();
                      },
                      backgroundColor: const Color(0xFFF24E4E),
                      textColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Widget _buildInfoRow({required IconData icon, required String text}) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2FA6A8), size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF1E232C),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptOverlay() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    'Live Transcript',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => controller.isTranscriptVisible.value = false,
                child: Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 24.sp),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          _buildTranscriptMessage(
            sender: 'You',
            time: '0:08',
            message: "Hi Dr. Mitchell. I've been experiencing some headaches lately.",
            senderColor: const Color(0xFF86A8C4),
          ),
          SizedBox(height: 16.h),
          _buildTranscriptMessage(
            sender: 'Doctor',
            time: '0:08',
            message: 'I see. How long have you been having these headaches?',
            senderColor: const Color(0xFF2FA6A8),
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptMessage({
    required String sender,
    required String time,
    required String message,
    required Color senderColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              sender,
              style: TextStyle(
                color: senderColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              time,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          message,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
