import 'dart:core';
import 'package:cloud_firestore/cloud_firestore.dart';

class ContactsModel {
  @override
  String firstName;
  String lastName;
  String phoneNumber;
  String relationship;

  ContactsModel({
      required this.firstName,
      required this.lastName,
      required this.phoneNumber,
      required this.relationship});

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'relationship': relationship,
    };
  }

  ContactsModel.fromDocumentSnapshot(DocumentSnapshot<Map<String, dynamic>> doc)
      : firstName = doc.data()!["firstName"],
        lastName = doc.data()!["lastName"],
        phoneNumber = doc.data()!["phoneNumber"],
        relationship = doc.data()!["relationship"];
}