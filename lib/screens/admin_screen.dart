// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class AdminScreen extends StatefulWidget {
//   const AdminScreen({super.key});

//   @override
//   State<AdminScreen> createState() => _AdminScreenState();
// }

// class _AdminScreenState extends State<AdminScreen> {
//   final TextEditingController clinicNameController = TextEditingController();
//   final TextEditingController clinicAddressController = TextEditingController();
//   final TextEditingController clinicDescriptionController =
//       TextEditingController();
//   final TextEditingController clinicRatingController = TextEditingController();
//   final TextEditingController clinicImageController = TextEditingController();

//   final TextEditingController doctorNameController = TextEditingController();
//   final TextEditingController doctorSpecialtyController =
//       TextEditingController();
//   final TextEditingController doctorRatingController = TextEditingController();
//   final TextEditingController doctorImageController = TextEditingController();
//   final TextEditingController doctorClinicIdController =
//       TextEditingController();

//   // دالة لإضافة عيادة إلى Firestore
//   Future<void> addClinic() async {
//     try {
//       await FirebaseFirestore.instance.collection("clinics").add({
//         "name": clinicNameController.text,
//         "address": clinicAddressController.text,
//         "description": clinicDescriptionController.text,
//         "rating": double.parse(clinicRatingController.text),
//         "image": clinicImageController.text,
//       }).then((docRef) {
        
//         print("Done, ID : ${docRef.id}");
//       });
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("تمت إضافة العيادة بنجاح!")));
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("خطأ: $e")));
//     }
//   }

//   // دالة لإضافة طبيب إلى Firestore
//   Future<void> addDoctor(String clinicId) async {
//     try {
//       await FirebaseFirestore.instance.collection("doctors").add({
//         "name": doctorNameController.text,
//         "specialty": doctorSpecialtyController.text,
//         "rating": double.parse(doctorRatingController.text),
//         "image": doctorImageController.text,
//         "clinicId": clinicId,

//      }).then((docRef) {
//         print("Done, ID : ${docRef.id}");
//       });
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("تمت إضافة الطبيب بنجاح!")));
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("خطأ: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("إدارة العيادات والأطباء")),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("إضافة عيادة",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             TextField(
//                 controller: clinicNameController,
//                 decoration: InputDecoration(labelText: "اسم العيادة")),
//             TextField(
//                 controller: clinicAddressController,
//                 decoration: InputDecoration(labelText: "العنوان")),
//             TextField(
//                 controller: clinicDescriptionController,
//                 decoration: InputDecoration(labelText: "الوصف")),
//             TextField(
//                 controller: clinicRatingController,
//                 decoration: InputDecoration(labelText: "التقييم"),
//                 keyboardType: TextInputType.number),
//             TextField(
//                 controller: clinicImageController,
//                 decoration: InputDecoration(labelText: "رابط الصورة")),
//             SizedBox(height: 10),
//             ElevatedButton(onPressed: addClinic, child: Text("إضافة العيادة")),
//             Divider(height: 40),
//             Text("إضافة طبيب",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             TextField(
//                 controller: doctorNameController,
//                 decoration: InputDecoration(labelText: "اسم الطبيب")),
//             TextField(
//                 controller: doctorSpecialtyController,
//                 decoration: InputDecoration(labelText: "التخصص")),
//             TextField(
//                 controller: doctorRatingController,
//                 decoration: InputDecoration(labelText: "التقييم"),
//                 keyboardType: TextInputType.number),
//             TextField(
//                 controller: doctorImageController,
//                 decoration: InputDecoration(labelText: "رابط الصورة")),
//             TextField(
//                 controller: doctorClinicIdController,
//                 decoration: InputDecoration(labelText: "معرّف العيادة")),
//             SizedBox(height: 10),
//             ElevatedButton(onPressed: addDoctor(), child: Text("إضافة الطبيب")),
//           ],
//         ),
//       ),
//     );
//   }
// }
// 
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _clinicNameController = TextEditingController();
  final TextEditingController _clinicAddressController = TextEditingController();
  final TextEditingController _clinicDescriptionController = TextEditingController();
  final TextEditingController _clinicRatingController = TextEditingController();
  final TextEditingController _clinicImageController = TextEditingController();

  final TextEditingController _doctorNameController = TextEditingController();
  final TextEditingController _doctorSpecialtyController = TextEditingController();
  final TextEditingController _doctorRatingController = TextEditingController();
  final TextEditingController _doctorImageController = TextEditingController();
  String? _selectedClinicId;

  List<DropdownMenuItem<String>> _clinicsList = [];

  @override
  void initState() {
    super.initState();
    _loadClinics();
  }

  Future<void> _loadClinics() async {
    final snapshot = await FirebaseFirestore.instance.collection('clinics').get();
    setState(() {
      _clinicsList = snapshot.docs.map((doc) {
        return DropdownMenuItem<String>(
          value: doc.id,
          child: Text(doc.data()['name']),
        );
      }).toList();
    });
  }

  Future<void> _addClinic() async {
    if (!_validateClinicForm()) return;

    try {
      final docRef = await FirebaseFirestore.instance.collection("clinics").add({
        "name": _clinicNameController.text,
        "address": _clinicAddressController.text,
        "description": _clinicDescriptionController.text,
        "rating": double.parse(_clinicRatingController.text),
        "image": _clinicImageController.text,
        "doctors": [], // Initialize empty doctors array
      });

      _clearClinicForm();
      await _loadClinics(); // Refresh clinics list
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تمت إضافة العيادة بنجاح! ID: ${docRef.id}")),
      );
    } catch (e) {
      _showError("خطأ في إضافة العيادة: $e");
    }
  }

  Future<void> _addDoctor() async {
    if (!_validateDoctorForm()) return;

    try {
      // 1. Add doctor to doctors collection
      final doctorRef = await FirebaseFirestore.instance.collection("doctors").add({
        "name": _doctorNameController.text,
        "specialty": _doctorSpecialtyController.text,
        "rating": double.parse(_doctorRatingController.text),
        "image": _doctorImageController.text,
        "clinicId": _selectedClinicId,
      });

      // 2. Add doctor ID to clinic's doctors array
      await FirebaseFirestore.instance
          .collection("clinics")
          .doc(_selectedClinicId)
          .update({
            "doctors": FieldValue.arrayUnion([doctorRef.id])
          });

      _clearDoctorForm();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تمت إضافة الطبيب بنجاح!")),
      );
    } catch (e) {
      _showError("خطأ في إضافة الطبيب: $e");
    }
  }

  bool _validateClinicForm() {
    if (_clinicNameController.text.isEmpty ||
        _clinicAddressController.text.isEmpty ||
        _clinicRatingController.text.isEmpty) {
      _showError("الرجاء ملء جميع الحقول المطلوبة");
      return false;
    }
    return true;
  }

  bool _validateDoctorForm() {
    if (_doctorNameController.text.isEmpty ||
        _doctorSpecialtyController.text.isEmpty ||
        _selectedClinicId == null) {
      _showError("الرجاء ملء جميع الحقول المطلوبة");
      return false;
    }
    return true;
  }

  void _clearClinicForm() {
    _clinicNameController.clear();
    _clinicAddressController.clear();
    _clinicDescriptionController.clear();
    _clinicRatingController.clear();
    _clinicImageController.clear();
  }

  void _clearDoctorForm() {
    _doctorNameController.clear();
    _doctorSpecialtyController.clear();
    _doctorRatingController.clear();
    _doctorImageController.clear();
    setState(() => _selectedClinicId = null);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("لوحة التحكم - إدارة العيادات والأطباء")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildClinicForm(),
              const Divider(height: 40),
              _buildDoctorForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClinicForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("إضافة عيادة جديدة",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        TextFormField(
          controller: _clinicNameController,
          decoration: const InputDecoration(labelText: "اسم العيادة *"),
          validator: (value) => value!.isEmpty ? "مطلوب" : null,
        ),
        TextFormField(
          controller: _clinicAddressController,
          decoration: const InputDecoration(labelText: "العنوان *"),
        ),
        TextFormField(
          controller: _clinicDescriptionController,
          decoration: const InputDecoration(labelText: "الوصف"),
          maxLines: 3,
        ),
        TextFormField(
          controller: _clinicRatingController,
          decoration: const InputDecoration(labelText: "التقييم *"),
          keyboardType: TextInputType.number,
        ),
        TextFormField(
          controller: _clinicImageController,
          decoration: const InputDecoration(labelText: "رابط صورة العيادة"),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          icon: const Icon(Icons.add),
          label: const Text("إضافة العيادة"),
          onPressed: _addClinic,
        ),
      ],
    );
  }

  Widget _buildDoctorForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("إضافة طبيب جديد",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        DropdownButtonFormField<String>(
          value: _selectedClinicId,
          items: _clinicsList,
          decoration: const InputDecoration(labelText: "اختر العيادة *"),
          onChanged: (value) => setState(() => _selectedClinicId = value),
          validator: (value) => value == null ? "مطلوب" : null,
        ),
        TextFormField(
          controller: _doctorNameController,
          decoration: const InputDecoration(labelText: "اسم الطبيب *"),
        ),
        TextFormField(
          controller: _doctorSpecialtyController,
          decoration: const InputDecoration(labelText: "التخصص *"),
        ),
        TextFormField(
          controller: _doctorRatingController,
          decoration: const InputDecoration(labelText: "التقييم"),
          keyboardType: TextInputType.number,
        ),
        TextFormField(
          controller: _doctorImageController,
          decoration: const InputDecoration(labelText: "رابط صورة الطبيب"),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          icon: const Icon(Icons.person_add),
          label: const Text("إضافة الطبيب"),
          onPressed: _addDoctor,
        ),
      ],
    );
  }
}