import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myla_updated/Controllers/contacts_database.dart';
import 'package:myla_updated/Views/bottom_bar.dart';
import 'package:myla_updated/Views/displayContacts_page.dart';
import 'package:myla_updated/models/contacts_model.dart';

import '../theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(ContactsPage());
}

class ContactsPage extends StatefulWidget {
  final lastName;
  final phoneNumber;
  final firstName;
  final relationship;
  final id;
  const ContactsPage({Key? key, this.id, this.firstName, this.lastName, this.phoneNumber, this.relationship}) : super(key: key);

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  @override

  bool updateVal = false;
  var _firstController = TextEditingController();
  var _lastController = TextEditingController();
  var _phoneController = TextEditingController();
  var _relationshipController = TextEditingController();
  final contactsDatabase = ContactsDatabase();
  int documents = 0;

  void initState() {
    contactsDatabase.initialise();
    super.initState();
    if (widget.firstName !=null && widget.lastName !=null && widget.phoneNumber!=null && widget.relationship!=null) {
      updateVal = true;
      _firstController.text = widget.firstName;
      _lastController.text = widget.lastName;
      _phoneController.text = widget.phoneNumber;
      _relationshipController.text = widget.relationship;
    }
    // initialise();
    print("after initstate");
  }

  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: context.theme.canvasColor,
      appBar: _appBar(context),
      body: Container(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add Contact",
                  style: headingStyle,
                ),
                SizedBox(height: h * 0.01,),
                CustomInputField(title: "First name", hint: "Enter their first name", controller: _firstController),
                CustomInputField(title: "Last name", hint: "Enter their last name", controller: _lastController),
                CustomInputField(title: "Phone number", hint: "Enter their phone number", controller: _phoneController),
                CustomInputField(title: "Relationship", hint: "Enter your relationship", controller: _relationshipController),
                SizedBox(height: h * 0.05,),
                Row(
                  children: [
                    Expanded(child: Container(),),
                    CustomButton(label: "Update", onTap: () {
                      _validateInfo();
                    }),
                    SizedBox(width: w * 0.01,)
                  ],
                ),

              ],
            ),
          ),
        )
    );
  }

  _appBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: context.theme.canvasColor,
      leading: GestureDetector(
        onTap:() {
          Get.back();
        },
        child: Icon(Icons.arrow_back_ios,
            size: 22,
            color: Get.isDarkMode ? Colors.white : Colors.black),
      ),
    );
  }

  _validateInfo() {
    print("documents");
    print(documents);
    if(_firstController.text.isNotEmpty&&_lastController.text.isNotEmpty
        &&_phoneController.text.isNotEmpty&&_relationshipController.text.isNotEmpty) {
      if(updateVal == true) {
        contactsDatabase.update(widget.id, _firstController.text,
            _lastController.text, _phoneController.text, _relationshipController.text);
      }
      else {
        ContactsModel contact = ContactsModel(
            firstName: _firstController.text,
            lastName: _lastController.text,
            phoneNumber: _phoneController.text,
            relationship: _relationshipController.text);
        contactsDatabase.create(contact);
        print("contact");
        print(contact);
      }
      Get.to(()=>BottomBar());
    } else {
      print("Call snackbar");
      Get.snackbar("Required", "All fields must be filled",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.white,
          colorText: Color(0xfff55a77),
          icon: Icon(Icons.warning_amber_rounded, color: Colors.red)
      );
    }
  }

}
