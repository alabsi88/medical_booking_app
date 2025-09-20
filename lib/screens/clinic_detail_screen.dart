
// import 'package:flutter/material.dart';
// import '../models/clinic_model.dart'; // استيراد النموذج
// import '../widgets/doctor_card.dart';
// import '../widgets/rating_chart.dart';
// import 'booking_screen.dart';

// class ClinicDetailScreen extends StatelessWidget {
//   final Clinic clinic;

//   const ClinicDetailScreen({super.key, required this.clinic});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           // AppBar مع صورة الخلفية
//           SliverAppBar(
//             expandedHeight: 250,
//             flexibleSpace: FlexibleSpaceBar(
//               background: Image.asset(
//                 clinic.image,
//                 fit: BoxFit.cover,
//                 color: Colors.black.withOpacity(0.5),
//                 colorBlendMode: BlendMode.multiply,
//               ),
//             ),
//             pinned: true,
//           ),

//           // محتوى الشاشة
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // اسم العيادة ومعلوماتها
//                   Text(
//                     clinic.name,
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(Icons.location_pin, color: Colors.blue, size: 20),
//                       SizedBox(width: 5),
//                       Text(
//                         clinic.address,
//                         style: TextStyle(
//                           color: Colors.grey[700],
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),

//                   // تقييم العيادة
//                   RatingChart(rating: clinic.rating),
//                   SizedBox(height: 20),

//                   // نبذة عن العيادة
//                   Text(
//                     'نبذة عن العيادة',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     clinic.description,
//                     style: TextStyle(
//                       color: Colors.grey[700],
//                       fontSize: 16,
//                     ),
//                   ),
//                   SizedBox(height: 20),

//                   // الأطباء المتاحين
//                   Text(
//                     'الأطباء المتاحين',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Column(
//                     children: clinic.doctors
//                         .map((doctor) => DoctorCard(
//                               name: doctor.name,
//                               specialty: doctor.specialty,
//                               rating: doctor.rating,
//                               image: doctor.image,
//                             ))
//                         .toList(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),

//       // زر الحجز
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//              Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingScreen(clinic: clinic),
//       ),
//     );

//         },
//         label: Text('احجز موعد', style: TextStyle(fontSize: 16)),
        
//         icon: Icon(Icons.calendar_today),
//         backgroundColor: Colors.blue,
//       ),
//     );
//   }
// }


// // ---------
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:medical_booking_app/constants/colors.dart';
import '../models/clinic_model.dart';
import '../widgets/doctor_card.dart';
import '../widgets/rating_chart.dart';
import 'booking_screen.dart';

class ClinicDetailScreen extends StatelessWidget {
  final Clinic clinic;

  const ClinicDetailScreen({super.key, required this.clinic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                clinic.image,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.5),
                colorBlendMode: BlendMode.multiply,
              ),
            ),
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clinic.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.location_pin, color: Colors.blue, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        clinic.address,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  RatingChart(rating: clinic.rating),
                  const SizedBox(height: 20),
                  const Text(
                    'نبذة عن العيادة',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    clinic.description,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'الأطباء المتاحين',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildDoctorsList(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingScreen(clinic: clinic),
            ),
          );
        },
        label: const Text('احجز موعد', style: TextStyle(fontSize: 16)),
        icon: const Icon(Icons.calendar_today),
        backgroundColor: AppColors.secondary,
      ),
    );
  }

  Widget _buildDoctorsList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('doctors')
          .where('clinicId', isEqualTo: clinic.id)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final doctors = snapshot.data!.docs.map((doc) {
          return Doctor.fromFirestore(doc);
        }).toList();

        return Column(
          children: doctors
              .map((doctor) => DoctorCard(
                    name: doctor.name,
                    specialty: doctor.specialty,
                    rating: doctor.rating,
                    image: doctor.image,
                  ))
              .toList(),
        );
      },
    );
  }
}
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import '../models/clinic_model.dart'; // استيراد النموذج
// import '../widgets/doctor_card.dart';
// import '../widgets/rating_chart.dart';
// import 'booking_screen.dart';

// class ClinicDetailScreen extends StatelessWidget {
//   final Clinic clinic;

//   const ClinicDetailScreen({super.key, required this.clinic});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: 250,
//             flexibleSpace: FlexibleSpaceBar(
//               background: Image.asset(
//                 clinic.image,
//                 fit: BoxFit.cover,
//                 color: Colors.black.withOpacity(0.5),
//                 colorBlendMode: BlendMode.multiply,
//               ),
//             ),
//             pinned: true,
//           ),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     clinic.name,
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(Icons.location_pin, color: Colors.blue, size: 20),
//                       SizedBox(width: 5),
//                       Text(
//                         clinic.address,
//                         style: TextStyle(
//                           color: Colors.grey[700],
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   RatingChart(rating: clinic.rating),
//                   SizedBox(height: 20),
//                   Text(
//                     'نبذة عن العيادة',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     clinic.description,
//                     style: TextStyle(
//                       color: Colors.grey[700],
//                       fontSize: 16,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   Text(
//                     'الأطباء المتاحين',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   FutureBuilder<List<Doctor>>(
//                     future: _fetchDoctors(clinic.doctorIds),
//                     builder: (context, snapshot) {
//                       if (!snapshot.hasData) return CircularProgressIndicator();
//                       final doctors = snapshot.data!;
//                       return Column(
//                         children: doctors
//                             .map((doctor) => DoctorCard(
//                                   name: doctor.name,
//                                   specialty: doctor.specialty,
//                                   rating: doctor.rating,
//                                   image: doctor.image,
//                                 ))
//                             .toList(),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => BookingScreen(clinic: clinic),
//             ),
//           );
//         },
//         label: Text('احجز موعد', style: TextStyle(fontSize: 16)),
//         icon: Icon(Icons.calendar_today),
//         backgroundColor: Colors.blue,
//       ),
//     );
//   }

//   Future<List<Doctor>> _fetchDoctors(List<String> doctorIds) async {
//     final doctors = <Doctor>[];
//     for (final id in doctorIds) {
//       final doc = await FirebaseFirestore.instance
//           .collection('doctors')
//           .doc(id)
//           .get();
//       doctors.add(Doctor.fromFirestore(doc));
//     }
//     return doctors;
//   }
// }