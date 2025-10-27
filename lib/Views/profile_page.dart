import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myla_updated/Controllers/auth_controller.dart';
import 'package:myla_updated/Controllers/user_database.dart';
import 'package:myla_updated/Views/login_page.dart';
import 'package:myla_updated/widgets/changeTheme_button.dart';
import 'package:duration_picker/duration_picker.dart';
import '../theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:toggle_switch/toggle_switch.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(ProfilePage());
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  String _waitTime = "3:00";
  int secondWait = 180;
  bool alarmStatus = false;
  final userDatabase = UserDatabase();
  final authController = AuthController();

  var _firstController = TextEditingController();
  var _lastController = TextEditingController();
  var _phoneController = TextEditingController();
  var _addressController = TextEditingController();
  var _locatedAddress = TextEditingController();

  int _selectDB = 75;
  bool _alarmStatus = false;
  int _alarmIndex = 0;
  bool trackLocation = false;
  int _locationIndex = 0;
  bool policeContact = false;
  int _policeIndex = 0;
  bool _policeContact = false;

  List<int> dbList = [65, 70, 75, 80, 85];

  Map userInfo = {};

  initialise() async {
    userDatabase.initialise();
    await userDatabase.read().then((value) => {
          setState(() {
            userInfo = value;
            print(userInfo);
            if (userInfo.isNotEmpty) {
              print("User not null");
              _firstController.text = userInfo['firstName'];
              _lastController.text = userInfo['lastName'];
              _phoneController.text = userInfo['phoneNumber'];
              secondWait = userInfo['waitTime'];
              _waitTime = _convertTime(waitTime: secondWait);
              print(_waitTime);
              _addressController.text = userInfo['address'];
              _selectDB = userInfo['dbThreshold'];
              _alarmStatus = userInfo['alarmStatus'];
              print(_alarmStatus);
              if (_alarmStatus == false) {
                _alarmIndex = 0;
              } else {
                print("Alarm status is true");
                _alarmIndex = 1;
              }
              _policeContact = userInfo['policeContact'];
              if (_policeContact == false) {
                _policeIndex = 0;
              } else {
                _policeIndex = 1;
              }
            }
          })
        });
  }

  // @override
  void initState() {
    super.initState();
    initialise();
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
                      Text(
                        "Profile Page",
                        style: headingStyle,
                      ),
                      SizedBox(
                        height: h * 0.01,
                      ),
                      CustomInputField(
                        title: "First name",
                        hint: "Enter your first name",
                        controller: _firstController,
                      ),
                      CustomInputField(
                        title: "Last name",
                        hint: "Enter your last name",
                        controller: _lastController,
                      ),
                      CustomInputField(
                          title: "Phone number",
                          hint: "Enter your phone number",
                          controller: _phoneController),
                      CustomInputField(
                          title: "Wait time",
                          hint: _waitTime,
                          widget: IconButton(
                              onPressed: () {
                                _getTimeFromUser();
                              },
                              icon: const Icon(Icons.access_time_rounded,
                                  color: Colors.grey))),

                      SizedBox(
                         height: h * 0.02,
                      ),
                      Row(
                         children: [
                           Text("Track Location", style: titleStyle),
                           SizedBox(
                             width: w * 0.1,
                           ),
                              ToggleSwitch(
                                activeBgColor: [Color(0xFF4A86A1)],
                                inactiveBgColor: Get.isDarkMode
                                    ? Colors.grey[700]
                                    : Colors.grey[100],
                                initialLabelIndex: _locationIndex,
                                totalSwitches: 2,
                                labels: ['OFF', 'ON'],
                                onToggle: (index) {
                                  if (index == 1) {
                                      trackLocation = true;
                                  } else {
                                      trackLocation = false;
                                  }
                                  setState(() {
                                    _locationIndex = index!;
                                    trackLocation;
                                  });
                                  print('switched to: $index');
                                },
                              ),
                            ],
                          ),
                      CustomInputField(
                          title: "Address",
                          hint: "Enter your address",
                          controller: _addressController),
                      SizedBox(
                        height: h * 0.02,
                      ),
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Decibel Threshold",
                              style: titleStyle,
                            ),
                            Container(
                              height: 48,
                              width: w,
                              margin: EdgeInsets.only(top:6.0),
                              padding: EdgeInsets.only(left:14),
                              decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey, width: 1),
                                  borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: DropdownButtonFormField(
                                      icon: const Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.grey,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: _selectDB.toString(),
                                        hintStyle: subTitleStyle,
                                        focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: context
                                                    .theme.canvasColor,
                                                width: 0)),
                                        enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: context
                                                    .theme.canvasColor,
                                                width: 0)),
                                      ),
                                      iconSize: 32,
                                      elevation: 4,
                                      style: subTitleStyle,
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          _selectDB = int.parse(newValue!);
                                        });
                                      },
                                      items:
                                          dbList.map<DropdownMenuItem<String>>(
                                        (int value) {
                                          return DropdownMenuItem<String>(
                                              value: value.toString(),
                                              child: Text(value.toString()));
                                        },
                                      ).toList(),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      SizedBox(
                        height: h * 0.02,
                      ),
                      Row(
                        children: [
                          Text("Alarm Status",
                              style: titleStyle),
                          SizedBox(
                            width: w * 0.1,
                          ),
                          ToggleSwitch(
                            activeBgColor: [Color(0xFF4A86A1)],
                            inactiveBgColor: Get.isDarkMode
                                ? Colors.grey[700]
                                : Colors.grey[100],
                            initialLabelIndex: _alarmIndex,
                            totalSwitches: 2,
                            labels: ['OFF', 'ON'],
                            onToggle: (index) {
                              if (index == 0) {
                                alarmStatus = false;
                              } else {
                                alarmStatus = true;
                              }
                              print('switched to alarm: $index');
                            },
                          ),
                        ],
                      ),
                          SizedBox(
                            height: h * 0.02,
                          ),
                          Row(
                            children: [
                              Text("Police Contact",
                                  style: titleStyle),
                              SizedBox(
                                width: w * 0.1,
                              ),
                              ToggleSwitch(
                                activeBgColor: [Color(0xFF4A86A1)],
                                inactiveBgColor: Get.isDarkMode
                                    ? Colors.grey[700]
                                    : Colors.grey[100],
                                initialLabelIndex: _policeIndex,
                                totalSwitches: 2,
                                labels: ['OFF', 'ON'],
                                onToggle: (index) {
                                  if (index == 0) {
                                    policeContact = false;
                                  } else {
                                    policeContact = true;
                                  }
                                },
                              ),
                            ],
                          ),
                      SizedBox(
                        height: h * 0.05,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(),
                          ),
                          CustomButton(
                              label: "Update",
                              onTap: () {
                                userDatabase.create(
                                    _firstController.text.trim(),
                                    _lastController.text.trim(),
                                    _phoneController.text.trim(),
                                    _convertTimetoSeconds(waitTime: _waitTime),
                                    _addressController.text.trim(),
                                    trackLocation,
                                    _selectDB,
                                    alarmStatus,
                                    policeContact);
                              }),
                          SizedBox(
                            width: w * 0.01,
                          )
                        ],
                      ),
                    ]))));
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
            print("Logging out");
            Get.to(() => LoginPage());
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

  _getTimeFromUser() async {
    var pickedTime = await _showDurationPicker();
    if (pickedTime == null) {
      print("Time canceled");
    } else {
      // DateTime _parsedTime = DateFormat.jm().parse(pickedTime.format(context).toString());
      // String _formattedTime = DateFormat('mm:ss').format(_parsedTime);
      String stringTime = pickedTime.toString();
      setState(() {
        _waitTime = _formatTime(pickedTime: stringTime);
        print(_waitTime);
      });
      // String _formattedTime = pickedTime.toString();
      // _formatTime(pickedTime: _formattedTime);
      print(pickedTime);
      // _waitTime=pickedTime;
    }
  }

  _showDurationPicker() {
    return showDurationPicker(
        context: context,
        baseUnit: BaseUnit.second,
        initialTime: Duration(
          minutes: int.parse(_waitTime.split(":")[0]),
          seconds: int.parse(_waitTime.split(":")[1]),
        ));
  }

  _formatTime({required String pickedTime}) {
    String minutes = pickedTime.split(":")[1];
    String seconds = pickedTime.split(":")[2].split(".")[0];

    minutes = minutes.replaceAll(new RegExp(r'^0+(?=.)'), '');
    print(minutes);

    if (seconds.length == 1) {
      seconds = "0" + seconds;
    }
    String _finalTime = minutes + ":" + seconds;
    return _finalTime;
  }
  _convertTimetoSeconds({required String waitTime}) {
    String minutes = waitTime.split(":")[0];
    print("minutes");
    print(minutes);
    String seconds = waitTime.split(":")[1];
    print("seconds");
    print(seconds);
    int secondsTime = int.parse(minutes) * 60 + int.parse(seconds);
    return secondsTime;
  }
  _convertTime({required int waitTime}) {
    String minutes = (waitTime/60).floor().toString();
    String seconds = (waitTime % 60).toString();
    if (seconds.length == 1) {
      seconds = "0" + seconds;
    }
    return minutes + ":" + seconds;
  }
}
