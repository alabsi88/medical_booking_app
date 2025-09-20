// import 'package:flutter/material.dart';

// class MedicationScreen extends StatefulWidget {
//   const MedicationScreen({super.key});

//   @override
//   State<MedicationScreen> createState() => _MedicationScreenState();
// }

// class _MedicationScreenState extends State<MedicationScreen> {
//   final List<Map<String, dynamic>> _medications = [];
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _dosageController = TextEditingController();
//   TimeOfDay? _selectedTime;

//   Future<void> _selectTime(BuildContext context) async {
//     final pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (pickedTime != null) {
//       setState(() => _selectedTime = pickedTime);
//     }
//   }

//   void _addMedication() {
//     if (_nameController.text.isNotEmpty &&
//         _dosageController.text.isNotEmpty &&
//         _selectedTime != null) {
//       setState(() {
//         _medications.add({
//           'name': _nameController.text,
//           'dosage': _dosageController.text,
//           'time': _selectedTime!,
//         });
//         _nameController.clear();
//         _dosageController.clear();
//         _selectedTime = null;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('الرجاء ملء جميع الحقول')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('إدارة الأدوية'),
        
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(6),
//         child: Column(
//           children: [
//             Padding(padding: EdgeInsets.all(1)),
//              Image.asset(
//                     'assets/images/IMG_2023.PNG',
//                    fit:BoxFit.fitHeight,
//                     color: Colors.black.withOpacity(0.5),
//                     colorBlendMode: BlendMode.multiply,
//                   ),
//                    Padding(
//         padding: const EdgeInsets.all(6)),
//             TextField(
//               controller: _nameController,
//               decoration: InputDecoration(
//                 labelText: 'اسم الدواء',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: _dosageController,
//               decoration: InputDecoration(
//                 labelText: 'الجرعة',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () => _selectTime(context),
//               child: Text(
//                 _selectedTime == null
//                     ? 'اختر وقت الجرعة'
//                     : '${_selectedTime!.hour}:${_selectedTime!.minute}',
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _addMedication,
//               style: ElevatedButton.styleFrom(
//                 minimumSize: Size(double.infinity, 50),
//               ),
//               child: Text('إضافة دواء'),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: _medications.length,
//                 itemBuilder: (context, index) {
//                   final med = _medications[index];
//                   return ListTile(
//                     title: Text(med['name']),
//                     subtitle: Text('الجرعة: ${med['dosage']}'),
//                     trailing: Text('الوقت: ${med['time'].format(context)}'),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// ======

// import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:medical_booking_app/constants/colors.dart';

class MedicationScreen extends StatefulWidget {
  const MedicationScreen({super.key});

  @override
  State<MedicationScreen> createState() => _MedicationScreenState();
}

class _MedicationScreenState extends State<MedicationScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dosageController = TextEditingController();
  TimeOfDay? _selectedTime;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final User? _currentUser = FirebaseAuth.instance.currentUser;

  Future<void> _selectTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() => _selectedTime = pickedTime);
    }
  }

  Future<void> _addMedication() async {
    if (_currentUser == null) return;

    if (_nameController.text.isEmpty || 
        _dosageController.text.isEmpty || 
        _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء ملء جميع الحقول')),
      );
      return;
    }

    try {
      await _firestore.collection('medications').add({
        'userId': _currentUser.uid,
        'name': _nameController.text,
        'dosage': _dosageController.text,
        'time': '${_selectedTime!.hour}:${_selectedTime!.minute}',
        'createdAt': FieldValue.serverTimestamp(),
      });

      _nameController.clear();
      _dosageController.clear();
      setState(() => _selectedTime = null);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ: ${e.toString()}')),
      );
    }
  }

  Future<void> _deleteMedication(String docId) async {
    await _firestore.collection('medications').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الأدوية' ,  style: TextStyle(color: Colors.white),),
        backgroundColor: AppColors.primary ,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              'assets/images/IMG_2023.PNG',
              fit: BoxFit.cover,
              height: 150,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم الدواء',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _dosageController,
              decoration: const InputDecoration(
                labelText: 'الجرعة',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _selectTime(context),
              style:ElevatedButton.styleFrom(  backgroundColor: AppColors.secondary,
                foregroundColor: Colors.black,),
              child: Text(
                _selectedTime == null
                    ? 'اختر وقت الجرعة'
                    : '${_selectedTime!.hour}:${_selectedTime!.minute}',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              
              onPressed: _addMedication,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('إضافة دواء'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _firestore
                    .collection('medications')
                    .where('userId', isEqualTo: _currentUser?.uid)
                    .orderBy('createdAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final medications = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: medications.length,
                    itemBuilder: (context, index) {
                      final med = medications[index];
                      final data = med.data() as Map<String, dynamic>;

                      return Dismissible(
                        key: Key(med.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) => _deleteMedication(med.id),
                        child: Card(
                          child: ListTile(
                            title: Text(data['name']),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('الجرعة: ${data['dosage']}'),
                                Text('الوقت: ${data['time']}'),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}