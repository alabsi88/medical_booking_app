// class Clinic {
//   late final String id;
//   final String name;
//   final String address;
//   final String description;
//   final double rating;
//   final String image;
//   final List<Doctor> doctors;

//   Clinic({
//     required this.id,
//     required this.name,
//     required this.address,
//     required this.description,
//     required this.rating,
//     required this.image,
//     required this.doctors,
//   });
// }

// class Doctor {
//   final String name;
//   final String specialty;
//   final double rating;
//   final String image;

//   Doctor({
//     required this.name,
//     required this.specialty,
//     required this.rating,
//     required this.image,
//   });
// }


// // ========

import 'package:cloud_firestore/cloud_firestore.dart';

class Clinic {
  final String id;
  final String name;
  final String address;
  final String description;
  final double rating;
  final String image;
  final List<String> doctorIds;

  Clinic({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.rating,
    required this.image,
    required this.doctorIds,
  });

  factory Clinic.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Clinic(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      description: data['description'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
      image: data['image'] ?? '',
      doctorIds: List<String>.from(data['doctorIds'] ?? []),
    );
  }
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final String image;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.image,
  });

  factory Doctor.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Doctor(
      id: doc.id,
      name: data['name'] ?? '',
      specialty: data['specialty'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
      image: data['image'] ?? '',
    );
  }
}