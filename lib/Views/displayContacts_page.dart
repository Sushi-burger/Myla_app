import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myla_updated/Controllers/contacts_database.dart';
import 'package:myla_updated/Views/login_page.dart';
import 'package:myla_updated/widgets/custom_button.dart';
import '../Controllers/auth_controller.dart';
import '../theme.dart';
import '../widgets/changeTheme_button.dart';
import 'contacts_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(DisplayContactsPage());
}

class DisplayContactsPage extends StatefulWidget {
  const DisplayContactsPage({Key? key}) : super(key: key);

  @override
  State<DisplayContactsPage> createState() => _DisplayContactsState();
}

class _DisplayContactsState extends State<DisplayContactsPage> {
  final contactsDatabase = ContactsDatabase();
  final authController = AuthController();
  List contacts = [];
  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;
  final ScrollController scrollController = ScrollController();

  void initState() {
    super.initState();
    contactsDatabase.initialise();
    // getValue();
  }

  Future<void> getValue() async {
    contacts = await contactsDatabase.read();
  }

  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: _appBar(),
        backgroundColor: context.theme.canvasColor,
        body: Container(
            padding: EdgeInsets.only(left: w * 0.05, right: w * 0.05),
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Contacts Page",
                          style: headingStyle,
                        ),
                        CustomButton(
                            label: "Add +",
                            onTap: () async {
                              await Get.to(() => ContactsPage());
                              // await contactsDatabase.read();
                            }),
                      ]),
                  SizedBox(
                    height: h * 0.02,
                  ),
                  _showContacts(),
                ]
                )
            )
        )
    );
  }

  _showContacts() {
    double h = MediaQuery.of(context).size.height;
    return StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('contacts')
            .doc(auth.currentUser!.uid)
            .collection("contactInfo")
            .snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return Scrollbar(
              trackVisibility: true,
              controller: scrollController,
              thumbVisibility: true,
              child: ListView.separated(
                controller: scrollController,
                itemCount: snapshot.data!.docs.length,
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    //  width: SizeConfig.screenWidth * 0.78,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Color(0xFF4A86A1),
                    ),
                    child: Row(children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              snapshot.data!.docs[index]["firstName"] +
                                  " " +
                                  snapshot.data!.docs[index]["lastName"],
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                            const SizedBox(
                             height: 12,
                            ),
                            Text(
                              snapshot.data!.docs[index]["phoneNumber"],
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                   fontSize: 13, color: Colors.grey[100]
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              snapshot.data!.docs[index]["relationship"],
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(
                                    fontSize: 15, color: Colors.grey[100]),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        height: 60,
                        width: 0.5,
                        color: Colors.grey[200]!.withOpacity(0.7),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.bottomSheet(Container(
                              padding: const EdgeInsets.only(top: 4),
                              height: h * 0.24,
                              // MediaQuery.of(context).size.height*0.32,
                              color: Get.isDarkMode ? darkGreyClr : Colors.white,
                              child: Column(
                                children: [
                                  Container(
                                    height: 6,
                                    width: 120,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Get.isDarkMode ? Colors.grey[600] : Colors.grey[300]),
                                  ),
                                  SizedBox(height: h * 0.03),
                                  Container(),
                                  _bottomSheetButton(
                                    label: "Edit Contact",
                                    onTap: () {
                                      // _contactsController.markTaskCompleted(contacts.id!);
                                      Get.to(() => ContactsPage(id: snapshot.data!.docs[index].id,
                                        firstName: snapshot.data!.docs[index]["firstName"],
                                        lastName: snapshot.data!.docs[index]["lastName"],
                                        phoneNumber: snapshot.data!.docs[index]["phoneNumber"],
                                        relationship: snapshot.data!.docs[index]["relationship"],));
                                    },
                                    clr: Color(0xFF4A86A1),
                                    context: context,
                                  ),
                                  _bottomSheetButton(
                                    label: "Delete Contact",
                                    onTap: () async {
                                      // _taskController.delete(task);
                                      await FirebaseFirestore.instance.runTransaction((Transaction myTransaction) async {
                                        await myTransaction.delete(snapshot.data!.docs[index].reference);
                                      });
                                      Get.back();
                                    },
                                    clr: Colors.red[300]!,
                                    context: context,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  )
                                ],
                              )));
                        },
                        child: RotatedBox(
                          quarterTurns: 3,
                          child: Text(
                           "EDIT",
                            style: GoogleFonts.lato(
                              textStyle: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                );
              },
              separatorBuilder: (BuildContext context, index) {
                return Divider(
                  height: 2,
                );
              },

            ),

          );
        });
  }

  _showBottomSheet(BuildContext context,) {
    double h = MediaQuery.of(context).size.height;
    Get.bottomSheet(Container(
        padding: const EdgeInsets.only(top: 4),
        height: h * 0.24,
        // MediaQuery.of(context).size.height*0.32,
        color: Get.isDarkMode ? darkGreyClr : Colors.white,
        child: Column(
          children: [
            Container(
              height: 6,
              width: 120,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Get.isDarkMode ? Colors.grey[600] : Colors.grey[300]),
            ),
            SizedBox(height: h * 0.03),
            Container(),
            _bottomSheetButton(
              label: "Edit Contact",
              onTap: () {
                // _contactsController.markTaskCompleted(contacts.id!);
                Get.back();
              },
              clr: Color(0xFF4A86A1),
              context: context,
            ),
            _bottomSheetButton(
              label: "Delete Contact",
              onTap: () {
                // _taskController.delete(task);
              },
              clr: Colors.red[300]!,
              context: context,
            ),
            SizedBox(
              height: 10,
            )
          ],
        )));
  }

  _bottomSheetButton({
    required String label,
    required Function()? onTap,
    required Color clr,
    bool isClose = false,
    required BuildContext context,
  }) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            height: 55,
            width: MediaQuery.of(context).size.width * 0.9,
            decoration: BoxDecoration(
              border: Border.all(
                width: 2,
                color: isClose == true
                    ? Get.isDarkMode
                        ? Colors.grey[300]!
                        : Colors.grey[600]!
                    : clr,
              ),
              borderRadius: BorderRadius.circular(20),
              color: isClose == true ? Colors.transparent : clr,
            ),
            child: Center(
              child: Text(
                label,
                style: isClose
                    ? titleStyle
                    : titleStyle.copyWith(color: Colors.white),
              ),
            )));
  }

  _appBar() {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return AppBar(
      elevation: 0,
      backgroundColor: context.theme.canvasColor,
      leading: ChangeThemeButtonWidget(),
      actions: [
        GestureDetector(
          onTap: () {
            authController.logOut();
            Get.to(()=>LoginPage());
          },
          child: Container(
            child: Icon(Icons.logout,
                color: Get.isDarkMode ? Colors.white : Colors.black),
          ),
        ),
        SizedBox(
          width: w * 0.05,
        ),
      ],
    );
  }
}
