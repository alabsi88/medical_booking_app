// import 'package:flutter/material.dart';
// import '../data/mock_data.dart';
// import '../models/clinic_model.dart';
// import '../widgets/clinic_card.dart';
// import 'clinic_detail_screen.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   List<Clinic> _searchResults = [];

//   void _performSearch(String query) {
//     setState(() {
//       _searchResults = mockClinics
//           .where((clinic) =>
//               clinic.name.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: TextField(
//           controller: _searchController,
//           decoration: InputDecoration(
//             hintText: 'ابحث عن عيادة أو طبيب...',
//             border: InputBorder.none,
//           ),
//           onChanged: _performSearch,
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.search),
//             onPressed: () => _performSearch(_searchController.text),
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         padding: EdgeInsets.all(16),
//         itemCount: _searchResults.length,
//         itemBuilder: (context, index) {
//           final clinic = _searchResults[index];
//           return ClinicCard(
//             name: clinic.name,
//             specialty: 'أمراض القلب',
//             rating: clinic.rating,
//             distance: 2.5,
//             image: clinic.image,
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ClinicDetailScreen(clinic: clinic),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

// ========
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:medical_booking_app/constants/colors.dart';
import '../models/clinic_model.dart';
import '../widgets/clinic_card.dart';
import 'clinic_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Clinic> _searchResults = [];
  bool _isLoading = false;

  Future<void> _performSearch(String query) async {
    if (query.isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final snapshot = await _firestore
          .collection('clinics')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThan: '${query}z')
          .get();

      setState(() {
        _searchResults = snapshot.docs
            .map((doc) => Clinic.fromFirestore(doc))
            .toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في البحث: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration( hintStyle: TextStyle(color: Colors.white),
            hintText: 'ابحث عن عيادة... ',
            border: InputBorder.none,
          ),
          onChanged: _performSearch,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search , color: Colors.white),
            onPressed: () => _performSearch(_searchController.text),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _searchResults.isEmpty
              ? const Center(child: Text('لا توجد نتائج'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    final clinic = _searchResults[index];
                    return ClinicCard(
                      name: clinic.name,
                      specialty: clinic.description,
                      rating: clinic.rating,
                      distance: 2.5, // يمكن حساب المسافة الفعلية هنا
                      image: clinic.image,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ClinicDetailScreen(clinic: clinic),
                         ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
// import 'package:flutter/material.dart';
// import '../data/mock_data.dart';
// import '../models/clinic_model.dart';
// import '../widgets/clinic_card.dart';
// import 'clinic_detail_screen.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   List<Clinic> _searchResults = [];

//   void _performSearch(String query) {
//     setState(() {
//       _searchResults = _searchResults
//           .where((clinic) =>
//               clinic.name.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: TextField(
//           controller: _searchController,
//           decoration: InputDecoration(
//             hintText: 'ابحث عن عيادة أو طبيب...',
//             border: InputBorder.none,
//           ),
//           onChanged: _performSearch,
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.search),
//             onPressed:  () => _performSearch(_searchController.text),
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         padding: EdgeInsets.all(16),
//         itemCount: _searchResults.length,
//         itemBuilder: (context, index) {
//           final clinic = _searchResults[index];
//           return ClinicCard(
//             name: clinic.name,
//             specialty: 'أمراض القلب',
//             rating: clinic.rating,
//             distance: 2.5,
//             image: clinic.image,
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ClinicDetailScreen(clinic: clinic),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
