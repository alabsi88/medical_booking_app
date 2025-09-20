import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/clinic_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: Text('الملف الشخصي'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // User Info
            StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return CircularProgressIndicator();
                final userData = snapshot.data!.data() as Map<String, dynamic>;
                
                return Column(
                  children: [
                    CircleAvatar(radius: 50),
                    SizedBox(height: 16),
                    Text(userData['name'], style: TextStyle(fontSize: 24)),
                    Text(userData['email'], style: TextStyle(color: Colors.grey)),
                  ],
                );
              },
            ),

            // Appointments
            SizedBox(height: 32),
            Text('المواعيد', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .collection('appointments')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return CircularProgressIndicator();
              
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    final appointment = snapshot.data!.docs[index];
                    return FutureBuilder<DocumentSnapshot>(
                      future: FirebaseFirestore.instance
                          .collection('clinics')
                          .doc(appointment['clinicId'])
                          .get(),
                      builder: (context, clinicSnapshot) {
                        if (!clinicSnapshot.hasData) return SizedBox();
                        final clinic = Clinic.fromFirestore(clinicSnapshot.data!);
                        
                        return ListTile(
                          title: Text(clinic.name),
                          subtitle: Text('${appointment['date']} - ${appointment['time']}'),
                          trailing: Text(appointment['status']),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}