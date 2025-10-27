import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:myla_updated/models/contacts_model.dart';

class ContactsDatabase{

  late FirebaseFirestore firestore;
  late FirebaseAuth auth;
  var contactsList = <ContactsModel>[];
  var isLoading = false;
  initialise() {
    firestore = FirebaseFirestore.instance;
    auth = FirebaseAuth.instance;
  }

  Future<void> create(ContactsModel contactsData) async {
    try {
      // int currentDocument = documents + 1;
      await firestore.collection("contacts").doc(auth.currentUser!.uid).collection("contactInfo").add(contactsData.toMap());
    } catch (e) {
      print(e);
    }
  }

  Future<void> delete(int id) async {
    try {
      await firestore.collection("contacts").doc(auth.currentUser!.uid).collection("contactInfo").doc(id.toString()).delete();
    } catch (e) {
      print(e);
    }
  }

  Future<List> read() async {
    print("in read method");
    QuerySnapshot querySnapshot;
    List contacts = [];
    try {
      print("in try");
      print(auth.currentUser!.uid);
      querySnapshot = await firestore
          .collection("contacts")
          .doc(auth.currentUser!.uid)
          .collection("contactInfo")
          .get();
      print("check if query is empty");
      print(querySnapshot);
      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs.toList()) {
          contactsList.add(ContactsModel(firstName: doc['firstName'], lastName: doc["lastName"],
              phoneNumber: doc["phoneNumber"], relationship: doc["relationship"]));
        }
        print("contacts");
        print(contactsList);
        return contactsList;
      }
      isLoading = true;
      print("query empty");
    } catch (e) {
      Get.snackbar('Error', '${e.toString()}');
    }
    return [];
  }

  Future<void> update(String id, String firstName, String lastName, String phoneNumber, String relationship) async {
    try {
      await firestore.collection("contacts").doc(auth.currentUser!.uid).collection("contactInfo").doc(id).update({'firstName': firstName,
        'lastName': lastName,
        'phoneNumber': phoneNumber,
        'relationship': relationship,
        'timestamp': FieldValue.serverTimestamp()});
    } catch (e) {
      print(e);
    }
  }

}