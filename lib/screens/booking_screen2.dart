// import 'package:flutter/material.dart';
// import '../data/mock_data.dart';
// import '../models/clinic_model.dart';

// class BookingsScreennnn extends StatelessWidget {

//   // بيانات الحجوزات الافتراضية
//   final List<Map<String, dynamic>> _bookings = [
//     {

//     //   'clinic': mockClinics[0],
//     //   'date': '2024-03-15',
//     //   'time': '10:00 ص',
//     //   'status': 'مؤكد'
//     // },
//     // {
//     //   'clinic': mockClinics[1],
//     //   'date': '2024-03-16',
//     //   'time': '02:30 م',
//     //   'status': 'في الانتظار'
//     },
//   ];

//    BookingsScreennnn({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('الحجوزات')),
//       body: ListView.builder(
//         padding: EdgeInsets.all(16),
//         itemCount: _bookings.length,
//         itemBuilder: (context, index) {
//           final booking = _bookings[index];
//           final clinic = booking['clinic'] as Clinic;

//           return Card(
//             elevation: 4,
//             child: ListTile(
//               leading: Image.asset(clinic.image, width: 60, fit: BoxFit.cover),
//               title: Text(clinic.name),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('التاريخ: ${booking['date']}'),
//                   Text('الوقت: ${booking['time']}'),
//                   Chip(
//                     label: Text(booking['status'],
//                         style: TextStyle(color: Colors.white)),
//                     backgroundColor: _getStatusColor(booking['status']),
//                   ),
//                 ],
//               ),
//               trailing: IconButton(
//                 icon: Icon(Icons.cancel, color: Colors.red),
//                 onPressed: () => _cancelBooking(context, index),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'مؤكد':
//         return Colors.green;
//       case 'في الانتظار':
//         return Colors.orange;
//       default:
//         return Colors.grey;
//     }
//   }

//   void _cancelBooking(BuildContext context, int index) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: Text('إلغاء الحجز'),
//         content: Text('هل أنت متأكد من إلغاء هذا الحجز؟'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(ctx),
//             child: Text('تراجع'),
//           ),
//           TextButton(
//             onPressed: () {
//               // إضافة منطق الإلغاء هنا
//               Navigator.pop(ctx);
//             },
//             child: Text('تأكيد الإلغاء', style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:medical_booking_app/constants/colors.dart';
import '../models/clinic_model.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
             'الحجوزات' , style: TextStyle(color: Colors.white),),
        backgroundColor: AppColors.primary,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('appointments')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final bookings = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index];
              final data = booking.data() as Map<String, dynamic>;

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('clinics')
                    .doc(data['clinicId'])
                    .get(),
                builder: (context, clinicSnapshot) {
                  if (!clinicSnapshot.hasData) {
                    return const ListTile(
                      leading: CircularProgressIndicator(),
                    );
                  }

                  final clinic = Clinic.fromFirestore(clinicSnapshot.data!);

                  return Card(
                    color: AppColors.secondary,
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          clinic.image,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        clinic.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Text(
                              'التاريخ: ${_formatDate(data['date'].toDate())}'),
                          Text('الوقت: ${data['time']}'),
                          const SizedBox(height: 8),
                          Chip(
                            label: Text(
                              data['status'],
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: _getStatusColor(data['status']),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.cancel, color: AppColors.textDark),
                        onPressed: () => _showCancelDialog(context, booking.id),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'confirmed':
        return AppColors.primary;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _showCancelDialog(BuildContext context, String bookingId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إلغاء الحجز'),
        content: const Text('هل أنت متأكد من إلغاء هذا الحجز؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('تراجع'),
          ),
          TextButton(
            onPressed: () {
              _cancelBooking(context, bookingId);
              Navigator.pop(ctx);
            },
            child: const Text('تأكيد الإلغاء',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _cancelBooking(BuildContext context, String bookingId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid ?? '';
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('appointments')
          .doc(bookingId)
          .delete();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إلغاء الحجز بنجاح')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('فشل الإلغاء: ${e.toString()}')),
      );
    }
  }
}
