// import 'package:flutter/material.dart';
// import 'package:medical_booking_app/constants/colors.dart';
// import 'package:medical_booking_app/data/mock_data.dart';
// import 'package:medical_booking_app/models/clinic_model.dart';
// import '../widgets/promo_slider.dart';
// import '../widgets/specialty_chips.dart';
// import '../widgets/search_filters.dart';
// import '../widgets/clinic_card.dart';
// import '../widgets/emergency_banner.dart';
// import '../screens/search_screen.dart';
// import '../screens/medication_screen.dart';
// import 'clinic_detail_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 1000),
//     );
//     _fadeAnimation =
//         Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
//     _animationController.forward();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           // AppBar مخصص مع تأثير الشفافية
//           SliverAppBar(
//             expandedHeight: 200,
//             flexibleSpace: FlexibleSpaceBar(
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Image.asset(
//                     'assets/images/IMG_2023.PNG',
//                     fit: BoxFit.cover,
//                     color: Colors.black.withOpacity(0.5),
//                     colorBlendMode: BlendMode.multiply,
//                   ),
//                   Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         FadeTransition(
//                           opacity: _fadeAnimation,
//                           child: Text(
//                             'ابحث عن أفضل العيادات',
//                             style: TextStyle(
//                               fontSize: 24,
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => SearchScreen(),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppColors.primary,
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 30, vertical: 15),
//                           ),
//                           child: Text('ابحث الآن', style: TextStyle(color: Colors.black)),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             pinned: true,
//           ),

//           // محتوى الصفحة الرئيسية
//           SliverToBoxAdapter(
//             child: Column(
//               children: [
//                 // PromoSlider(),
//                 Padding(
//                   padding: EdgeInsets.all(16),
//                   child: SpecialtyChips(),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16),
//                   child: SearchFilters(),
//                 ),
//                 SizedBox(height: 20),
//                 EmergencyBanner(),
//                 SizedBox(height: 20),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'العيادات القريبة',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       TextButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => SearchScreen(),
//                             ),
//                           );
//                         },
//                         child: Text('عرض الكل'),
//                       ),
//                     ],
//                   ),
//                 ),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: 7, // عدد العيادات المعروضة
//                   itemBuilder: (context, index) {
//                     return ClinicCard(
//                       name: 'عيادة القلب المتميزة',
//                       specialty: 'أمراض القلب',
//                       rating: 4.8,
//                       distance: 2.5,
//                       image: 'assets/images/clinic_$index.jpg',
//                       onTap: () {
                       
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => 
//                             ClinicDetailScreen(clinic: mockClinics.first)
//                                // ClinicDetailScreen(clinic: Clinic(id: '1', name: 'name', address: 'address', description: 'description', rating: 4.8, image: 'image', doctors: ) ),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),

//       // Floating Action Button مع تأثير متعدد الاستخدامات
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => MedicationScreen(),
//             ),
//           );
//         },
//         backgroundColor: AppColors.primary,
//         elevation: 8,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Icon(Icons.medical_services, color: Colors.white),
//       ),
//     );
//   }
// }


// // --------

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:medical_booking_app/constants/colors.dart';
import 'package:medical_booking_app/data/mock_data.dart';
import 'package:medical_booking_app/models/clinic_model.dart';
import '../widgets/promo_slider.dart';
import '../widgets/specialty_chips.dart';
import '../widgets/search_filters.dart';
import '../widgets/clinic_card.dart';
import '../widgets/emergency_banner.dart';
import '../screens/search_screen.dart';
import '../screens/medication_screen.dart';
import 'clinic_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );
    _fadeAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // AppBar مخصص مع تأثير الشفافية
          SliverAppBar(
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/IMG_2023.PNG',
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.5),
                    colorBlendMode: BlendMode.multiply,
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Text(
                            'ابحث عن أفضل العيادات',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SearchScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondary,
                            padding: EdgeInsets.symmetric(
                                horizontal: 30, vertical: 15),
                          ),
                          child: Text('ابحث الآن', style: TextStyle(color: Colors.black)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            pinned: true,
          ),

          // محتوى الصفحة الرئيسية
          SliverToBoxAdapter(
            child: Column(
              children: [
                // PromoSlider(),
                Padding(
                  padding: EdgeInsets.all(16),
               //   child: SpecialtyChips(),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SearchFilters(),
                ),
                SizedBox(height: 20),
                //EmergencyBanner(),
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'العيادات القريبة',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SearchScreen(),
                            ),
                          );
                        },
                        child: Text('عرض الكل' , style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                      ),
                    ],
                  ),
                ),
         // Replace ListView.builder with:

         
StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance.collection('clinics').snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) return CircularProgressIndicator();
    
    final clinics = snapshot.data!.docs.map((doc) => Clinic.fromFirestore(doc))
        .toList();

    return ListView.builder(
      
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: clinics.length,
      itemBuilder: (context, index) {

       final clinic = clinics[index];
        return ClinicCard(
          name: clinic.name,
          specialty: clinic.description, // Use description or another field
          rating: clinic.rating,
          distance: 2.5, // You can calculate this dynamically if needed
          image: clinic.image,
         
         
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ClinicDetailScreen(clinic: clinics[index]),
              ),
            );
          },
        );
      },
    );
  },
) 
              ],
            ),
          ),
        ],
      ),

      // Floating Action Button مع تأثير متعدد الاستخدامات
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MedicationScreen(),
            ),
          );
        },
        backgroundColor: AppColors.primary,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.medical_services, color: AppColors.background),
      ),
    );
  }
}
