import 'dart:convert';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserRoleDao.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUser.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserRole.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/change_password.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SettingsPage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  SettingsPage(this.studentId, this.enduserToStudentId);
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  int userId = 0;
  File? _imageFile;
  final picker = ImagePicker();
  String role = '';
  String status = '';
  bool isUploading = false;
  String imageNetworkUrl = "";
  FirebaseStorage firebaseStorage = FirebaseStorage.instance;

  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _mobileController = TextEditingController();
  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();
  late final EndUserDao endUserDao;
  late final EndUserRoleDao endUserRoleDao;
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    intializeDatabase();
  }

  @override
  void dispose() {
    isSettingPageNotifier.removeListener(_notifierListener);
    super.dispose();
  }

  intializeDatabase() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    endUserDao = database.endUserDao;
    endUserRoleDao = database.endUserRoleDao;
    await _loadUserInfoFromdb();
    _notifierListener = () {
      if (isSettingPageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        _loadUserInfoFromdb().then((_) {
          _isLoadingData = false;
        });
        isSettingPageNotifier.value = false;
      }
    };
    isSettingPageNotifier.addListener(_notifierListener);
  }

  Future<void> _loadUserInfoFromdb() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final EndUser? enduser = await endUserDao.getUserByServerUserId(userId);

    if (enduser != null) {
      _nameController.text = enduser.name;
      _emailController.text = enduser.email;
      _mobileController.text = enduser.mobileNo;
      enduser.profilePicUrl != ""
          ? imageNetworkUrl = enduser.profilePicUrl
          : "";
    }
    setState(() {});
  }

  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    setState(() {
      if (pickedFile != null) {
        _imageFile = File(pickedFile.path);
      } else {
        print('No image selected.'.tr);
      }
    });
  }

  void _showImageDialog() async {
    PermissionStatus cameraPermission = await Permission.camera.status;
    if (cameraPermission.isGranted) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Select Image'.tr,
              style: TextStyle(fontSize: 20),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  GestureDetector(
                    child: Text('Take a picture'.tr),
                    onTap: () {
                      _getImage(ImageSource.camera);
                      Navigator.pop(context);
                    },
                  ),
                  Padding(padding: EdgeInsets.all(8.0)),
                  GestureDetector(
                    child: Text('Select from gallery'.tr),
                    onTap: () {
                      _getImage(ImageSource.gallery);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    } else if (cameraPermission.isDenied) {
      final newstatus = await Permission.camera.request();
    } else if (cameraPermission.isPermanentlyDenied) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              "camera permission is permanatly denied user need to enable it from settings"
                  .tr)));
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        selectedPageIndex: 4,
        studentId: widget.studentId,
        enduserToStudentId: widget.enduserToStudentId,
      ),
      appBar: AppBar(
        // leading: IconButton(
        //   icon: Icon(Icons.menu, size: 30, color: CustomColors.white),
        //   onPressed: () => Navigator.of(context).pop(),
        // ),
        title: Text('settings'.tr),
      ),
      body: Container(
        padding: EdgeInsets.all(16.0),
        margin: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'parent_profile'.tr,
                  style: TextStyles.colorPrimaryh1textstyle,
                ),
                SizedBox(height: 5.0),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    imageNetworkUrl == ""
                        ? _imageFile != null
                            ? CircleAvatar(
                                radius: 50,
                                backgroundImage: FileImage(_imageFile!),
                              )
                            : CircleAvatar(
                                radius: 50,
                                backgroundImage: AssetImage(Images.profile),
                              )
                        : _imageFile != null
                            ? CircleAvatar(
                                radius: 50,
                                backgroundImage: FileImage(_imageFile!),
                              )
                            : CircleAvatar(
                                radius: 50,
                                backgroundImage: NetworkImage(imageNetworkUrl),
                              ),
                    SizedBox(
                      width: 5,
                    ),
                    GestureDetector(
                      onTap: () {
                        _showImageDialog();
                      },
                      child: Image.asset(
                        Images.camera,
                        height: 35,
                      ),
                    )
                  ],
                ),
                TextFormField(
                  controller: _nameController,
                  focusNode: focusNode1,
                  decoration: InputDecoration(
                      labelText: 'name_sign'.tr,
                      labelStyle: TextStyles.hinttextstyle,
                      suffixIcon: Icon(
                        Icons.edit,
                        size: 30,
                        color: CustomColors.darkblue,
                      )),
                  inputFormatters: [new LengthLimitingTextInputFormatter(35)],
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please set your name".tr;
                    } else if (!RegExp(r'^[a-zA-Z\s]+$')
                        .hasMatch(_nameController.text.trim())) {
                      return "Please set valid name".tr;
                    } else if (value.length < 2) {
                      return "Please set valid name".tr;
                    }
                  },
                ),
                SizedBox(height: 5.0),
                TextFormField(
                  controller: _emailController,
                  focusNode: focusNode2,
                  decoration: InputDecoration(
                      labelText: 'mail'.tr,
                      labelStyle: TextStyles.hinttextstyle,
                      suffixIcon: Icon(
                        Icons.edit,
                        size: 30,
                        color: CustomColors.darkblue,
                      )),
                  inputFormatters: [new LengthLimitingTextInputFormatter(35)],
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please set your email".tr;
                    } else if (!RegExp(
                            r'^(\w+\.?\w+)@{1}([a-zA-Z]+)\.{1}([a-zA-Z]{2,})$')
                        .hasMatch(_emailController.text.trim())) {
                      return "Please set valid email".tr;
                    }
                  },
                ),
                SizedBox(height: 5.0),
                TextFormField(
                  controller: _mobileController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'mobile_sign'.tr,
                    labelStyle: TextStyles.hinttextstyle,
                  ),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    new LengthLimitingTextInputFormatter(10)
                  ],
                ),
                SizedBox(height: 10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ChangePasswordPage()));
                        },
                        child: Text(
                          'change_pass2'.tr,
                          style: TextStyles.redtextstyle,
                        )),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: isUploading ? null : ontapSavebtn,
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 2.0)),
                      child: Text('save'.tr, style: TextStyles.btntextstyle),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _imageFile = null;
                        });
                        _loadUserInfoFromdb();
                      },
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 2.0)),
                      child: Text('cancel'.tr, style: TextStyles.btntextstyle),
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          ontapRemoveAccountBtn();
                        },
                        style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                                horizontal: 0.0, vertical: 0.0),
                            backgroundColor: CustomColors.red,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5))),
                        child: Text('remove_acc'.tr,
                            style: TextStyles.removebtntextstyle),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ontapSavebtn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final EndUser? enduser = await endUserDao.getUserByServerUserId(userId);
    if (_formKey.currentState!.validate()) {
      if (_imageFile == null) {
        if (_nameController.text.trim() != enduser!.name ||
            _emailController.text.trim() != enduser.email) {
          await updateEnduserData();
        }
      } else if (_imageFile != null) {
        if (_nameController.text.trim() != enduser!.name ||
            _emailController.text.trim() != enduser.email) {
          await updateEnduserData();
          await _uplaodImageToFirebase();
        } else {
          await _uplaodImageToFirebase();
        }
      }
    }
  }

  updateEnduserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = (prefs.getString('idToken') ?? "");
    userId = (prefs.getInt('userId') ?? 0);
    try {
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = {
        "email": _emailController.text,
        "id": userId,
        "modifiedBy": 0,
        "name": _nameController.text,
        "status": "ACTIVE"
      };
      final url =
          "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/ac-update-specific-params";

      final response = await http.put(Uri.parse(url),
          headers: headers, body: jsonEncode(body));
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        print("change personal info responseBody $responseBody");
        final EndUser? endUser = await endUserDao.getUserByServerUserId(userId);
        await endUserDao.updateEndUser(
            EndUser.fromJson(responseBody, localId: endUser!.id));
        _loadUserInfoFromdb();
        focusNode1.unfocus();
        focusNode2.unfocus();
        showCustomDialog(context, "User details updated".tr, "success", () {
          Navigator.pop(context);
        }, false);
      } else {
        print("not updated");
      }
    } catch (e) {
      print("error is $e");
    }
  }

  _uplaodImageToFirebase() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getInt('userId') ?? 0);
    if (_imageFile != null) {
      setState(() {
        isUploading = true;
      });
      String date = DateTime.now().toString();
      try {
        final Reference imagePathRef =
            firebaseStorage.ref().child("/ParentProfilePicture/$userId/$date");
        UploadTask uploadTask = imagePathRef.putFile(_imageFile!);
        print(uploadTask);
        await uploadTask.whenComplete(() async {
          print("file uploaded to firebase");
          final getUrl = await imagePathRef.getDownloadURL();
          UploadImageUrlToserver(getUrl);
          showCustomDialog(context, "Image uploaded successfully".tr, "success",
              () {
            Navigator.pop(context);
          }, false);
        });
      } catch (e) {
        showCustomDialog(context, "Failed to upload image".tr, "error", () {
          Navigator.pop(context);
        }, true);
      } finally {
        setState(() {
          isUploading = false;
          _imageFile = null;
        });
      }
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please select image".tr)));
    }
  }

  UploadImageUrlToserver(String profilePictureUrl) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final idToken = (prefs.getString('idToken') ?? "");
    final userId = (prefs.getInt('userId') ?? 0);
    try {
      final url = Uri.parse(
          'http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/save-sync-data/');
      final headers = {
        'accept': '*/*',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      };
      final EndUser? endUser = await endUserDao.getUserByServerUserId(userId);
      final endUserDTO = {
        "id": endUser!.serverId,
        "name": endUser.name,
        "email": endUser.email,
        "mobileNo": endUser.mobileNo,
        "password": endUser.password,
        "profilePicUrl": profilePictureUrl,
        "deviceOsType": endUser.deviceOsType,
        "modelNo": endUser.modelNo,
        "socialIdent": endUser.socialIdent,
        "status": endUser.status,
        "createdOn": endUser.createdOn.toUtc().toIso8601String(),
        "createdBy": endUser.createdBy,
        "modifiedBy": endUser.modifiedBy,
        "modifiedOn": endUser.modifiedOn.toUtc().toIso8601String()
      };
      final requestBody = {
        "apiVersion": "1",
        "appVersion": "1",
        "comType": 1,
        "successCode": 0,
        "syncData": jsonEncode({"endUserDTO": endUserDTO}),
        "userId": userId,
        "userType": 1,
      };
      print(requestBody);
      final responseBody =
          await http.post(url, headers: headers, body: jsonEncode(requestBody));

      print(responseBody.statusCode);
      print(responseBody.body);

      if (responseBody.statusCode == 200) {
        await endUserDao
            .updateEndUser(EndUser.fromJson(endUserDTO, localId: endUser.id));
        setState(() {
          _loadUserInfoFromdb();
        });
        print("uploaded to server");
      } else {
        print("image not uplaoded server");
      }
    } catch (e) {
      print("error is $e");
    }
  }

  ontapRemoveAccountBtn() {
    showDialog(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: AlertDialog(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(
                "remove_acc_msg".tr,
                style: TextStyles.greytextstyle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Divider(
                      color: CustomColors.gray,
                      height: 5,
                      thickness: 1,
                      indent: 0,
                      endIndent: 0,
                    ),
                  ),
                  SizedBox(
                    height: 50,
                    child: ListTile(
                      title: Text(
                        'remove'.tr,
                        style: TextStyles.colorPrimaryboldtextstyle,
                        textAlign: TextAlign.center,
                      ),
                      onTap: () {
                        removeAccountApi();
                      },
                    ),
                  ),
                  Divider(
                    color: CustomColors.white,
                    height: 5,
                    thickness: 1,
                    indent: 0,
                    endIndent: 0,
                  ),
                  SizedBox(
                    height: 50,
                    child: ListTile(
                      title: Text(
                        'cancel'.tr,
                        style: TextStyles.colorPrimaryboldtextstyle,
                        textAlign: TextAlign.center,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> removeAccountApi() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = (prefs.getString('idToken') ?? "");
    final userId = (prefs.getInt('userId') ?? 0);
    final EndUserRole? endUserRole =
        await endUserRoleDao.getUserRoleByUserIdAndRole(userId, "PARENT");
    try {
      const url =
          "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-user-roles";
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final requestBody = {
        "createdBy": endUserRole!.createdBy,
        "createdOn":
            DateTime.parse(endUserRole.createdOn).toUtc().toIso8601String(),
        "endUserId": endUserRole.endUserId,
        "id": endUserRole.serverId,
        "modifiedBy": endUserRole.modifiedBy,
        "modifiedOn": DateTime.now().toUtc().toIso8601String(),
        "role": "PARENT",
        "status": "INACTIVE"
      };
      final response = await http.put(Uri.parse(url),
          headers: headers, body: jsonEncode(requestBody));
      print(response.statusCode);
      if (response.statusCode == 200) {
        print(response.body);
        prefs.clear();
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false);
      } else {
        print(response.reasonPhrase);
        print(response.body);
      }
    } catch (e) {
      print("error in remove account api $e");
    }
  }
}
