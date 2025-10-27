import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserDatabase {

  late FirebaseFirestore firestore;
  late FirebaseAuth auth;

  initialise() {
    firestore = FirebaseFirestore.instance;
    auth = FirebaseAuth.instance;
  }

  Future<void> create(String firstName, String lastName, String phoneNumber, int waitTime, String address,
      bool trackLocation, int dbThreshold, bool alarmStatus, bool policeContact) async {
    try {
      await firestore.collection("users").doc(auth.currentUser!.uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'phoneNumber': phoneNumber,
        'waitTime': waitTime,
        'address': address,
        'trackLocation': trackLocation,
        'dbThreshold': dbThreshold,
        'alarmStatus': alarmStatus,
        'policeContact': policeContact,
        'timestamp': FieldValue.serverTimestamp()
      });
    } catch (e) {
      print(e);
    }
  }

  Future<void> delete() async {
    try {
      await firestore.collection("users").doc(auth.currentUser!.uid).delete();
    } catch (e) {
      print(e);
    }
  }

  Future<Map> read() async {
    DocumentSnapshot documentSnapshot;
    Map doc = {};
    try {
      documentSnapshot =
      await firestore
          .collection('users')
          .doc(auth.currentUser!.uid)
          .get();
      doc = {
        "firstName": documentSnapshot['firstName'],
        "lastName": documentSnapshot['lastName'],
        "phoneNumber": documentSnapshot['phoneNumber'],
        "waitTime": documentSnapshot['waitTime'],
        "address": documentSnapshot['address'],
        "trackLocation": documentSnapshot['trackLocation'],
        "dbThreshold": documentSnapshot['dbThreshold'],
        "alarmStatus": documentSnapshot['alarmStatus'],
        "policeContact": documentSnapshot["policeContact"],
      };
      print("Doc: ");
      print(doc);
      return doc;

    } catch (e) {
      print(e);

      return {};
      }
  }

  Future<void> update(String id, String firstName, String lastName, String phoneNumber, int waitTime,
      String address, bool trackLocation, bool alarmStatus, int dbThreshold, bool policeContact) async {
    try {
      await firestore
          .collection("users")
          .doc(id)
          .update({'firstName': firstName,
                   'lastName': lastName,
                   'phoneNumber': phoneNumber,
                   'waitTime': waitTime,
                   'address': address,
                    'trackLocation': trackLocation,
                    'dbThreshold': dbThreshold,
                    'alarmStatus': alarmStatus,
                    'policeContact': policeContact});
    } catch (e) {
      print(e);
    }
  }
}