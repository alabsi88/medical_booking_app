// import 'package:flutter/material.dart';
// import '../models/clinic_model.dart';

// class BookingScreen extends StatefulWidget {
//   final Clinic clinic;

//   const BookingScreen({super.key, required this.clinic});

//   @override
//   State<BookingScreen> createState() => _BookingScreenState();
// }

// class _BookingScreenState extends State<BookingScreen> {
//   DateTime? _selectedDate;
//   TimeOfDay? _selectedTime;

//   Future<void> _selectDate(BuildContext context) async {
//     final pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(Duration(days: 30)),
//     );
//     if (pickedDate != null) {
//       setState(() => _selectedDate = pickedDate);
//     }
//   }

//   Future<void> _selectTime(BuildContext context) async {
//     final pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );
//     if (pickedTime != null) {
//       setState(() => _selectedTime = pickedTime);
//     }
//   }

//   void _confirmBooking() {
//     if (_selectedDate != null && _selectedTime != null) {
//       // يمكنك هنا إضافة منطق تأكيد الحجز
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('تم تأكيد الحجز بنجاح!')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('الرجاء اختيار التاريخ والوقت')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('حجز موعد'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'اختر التاريخ والوقت',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => _selectDate(context),
//                     child: Text(
//                       _selectedDate == null
//                           ? 'اختر التاريخ'
//                           : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => _selectTime(context),
//                     child: Text(
//                       _selectedTime == null
//                           ? 'اختر الوقت'
//                           : '${_selectedTime!.hour}:${_selectedTime!.minute}',
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _confirmBooking,
//               style: ElevatedButton.styleFrom(
//                 minimumSize: Size(double.infinity, 50),
//               ),
//               child: Text('تأكيد الحجز'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// ---------
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/clinic_model.dart';

class BookingScreen extends StatefulWidget {
  final Clinic clinic;

  const BookingScreen({super.key, required this.clinic});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  Future<void> _selectDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 30)),
    );
    if (pickedDate != null) {
      setState(() => _selectedDate = pickedDate);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() => _selectedTime = pickedTime);
    }
  }

  void _confirmBooking() async {
  if (_selectedDate != null && _selectedTime != null) {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final appointmentRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('appointments')
        .doc();

    await appointmentRef.set({
      'clinicId': widget.clinic.id,
      'date': _selectedDate!,
      'time': '${_selectedTime!.hour}:${_selectedTime!.minute}',
      'status': 'confirmed',
      'createdAt': FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم تأكيد الحجز بنجاح!')),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('حجز موعد' , style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اختر التاريخ والوقت',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style:ElevatedButton.styleFrom(  backgroundColor: AppColors.secondary,
                foregroundColor: Colors.black,),
                    onPressed: () => _selectDate(context),
                    child: Text(
                      _selectedDate == null
                          ? 'اختر التاريخ'
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                      style:ElevatedButton.styleFrom(  backgroundColor: AppColors.secondary,
                foregroundColor: Colors.black,),
                    onPressed: () => _selectTime(context),
                    child: Text(
                      _selectedTime == null
                          ? 'اختر الوقت'
                          : '${_selectedTime!.hour}:${_selectedTime!.minute}',
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              
              onPressed: _confirmBooking,
              style: ElevatedButton.styleFrom(
                 backgroundColor: AppColors.secondary,
                foregroundColor: Colors.black,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('تأكيد الحجز'),
            ),
          ],
        ),
      ),
    );
  }
}
