import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserService.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/home_page.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class ManageChildPage extends StatefulWidget {
  final int endUserToStudentId;
  final int actualchildId;
  ManageChildPage(
      {required this.endUserToStudentId, required this.actualchildId});

  @override
  State<ManageChildPage> createState() => _ManageChildPageState();
}

class _ManageChildPageState extends State<ManageChildPage> {
  File? _imageFile;
  final picker = ImagePicker();
  bool isUploading = false;
  String imageNetworkUrl = "";
  FirebaseStorage firebaseStorage = FirebaseStorage.instance;
  String childName = '';
  String sotgcode = '';
  List<Student?> studentDTOs1 = [];
  String? networkUrl;
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  @override
  void dispose() {
    super.dispose();
    isManageChildPageNotifier.removeListener(_notifierListener);
  }

  initiateAllMethods() async {
    _notifierListener = () {
      if (isManageChildPageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        loadChilDetailsfromdb().then((_) {
          _isLoadingData = false;
        });
        isManageChildPageNotifier.value = false;
      }
    };
    isManageChildPageNotifier.addListener(_notifierListener);
    await loadChilDetailsfromdb();
  }

  Future<void> loadChilDetailsfromdb() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    studentDTOs1 =
        await database.endUserToStudentDao.getStudentsByEndUserId(userId);
    if (studentDTOs1.isNotEmpty) {
      if (widget.actualchildId != 0) {
        Student? student = await database.studentDao
            .getChildbyServerChildId(widget.actualchildId);
        if (student != null) {
          childName = student.name;
          sotgcode = student.sotgCode;
          student.profilePic != ""
              ? imageNetworkUrl = student.profilePic
              : imageNetworkUrl = "";
        }
      } else {
        childName = "Child Profile";
        sotgcode = "";
      }
    }
    setState(() {});
  }

  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _uplaodImageToFirebase() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getInt('userId') ?? 0);
    if (widget.actualchildId != 0) {
      final EndUserToStudent? endUserToStudent = await database
          .endUserToStudentDao
          .getUserChildByChildIdndParentId(widget.actualchildId, userId);
      if (endUserToStudent != null) {
        final verificationstat = endUserToStudent.verificationStatus;
        if (verificationstat == "REJECTED" || verificationstat == "PENDING") {
          showCustomDialog(
              context, "Cannot set photo since child unverified".tr, "error",
              () {
            Navigator.pop(context);
          }, true);
        } else if (verificationstat == "VERIFIED") {
          if (_imageFile != null) {
            setState(() {
              isUploading = true;
            });
            String date = DateTime.now().toString();
            final int studentId = widget.actualchildId;
            try {
              final Reference imagePathRef = firebaseStorage
                  .ref()
                  .child("/ChildProfilePicture/$studentId/$date");
              UploadTask uploadTask = imagePathRef.putFile(_imageFile!);
              await uploadTask.whenComplete(() async {
                final getUrl = await imagePathRef.getDownloadURL();
                UploadImageUrlToserver(getUrl);
                showCustomDialog(
                    context, "Image uploaded successfully".tr, "success", () {
                  Navigator.pop(context);
                }, false);
              });
            } catch (e) {
              showCustomDialog(context, "Failed to upload image".tr, "error",
                  () {
                Navigator.pop(context);
              }, true);
            } finally {
              setState(() {
                isUploading = false;
                _imageFile = null;
              });
            }
          } else {
            showCustomDialog(context, "Please select image".tr, "error", () {
              Navigator.pop(context);
            }, true);
          }
        }
      }
    } else {
      showCustomDialog(context, "Please select the child".tr, "error", () {
        Navigator.pop(context);
      }, true);
    }
  }

  void _showImageDialog() async {
    PermissionStatus cameraPermission = await Permission.camera.status;
    if (cameraPermission.isGranted) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Select Image".tr,
              style: TextStyles.fontsizetextstyle,
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  GestureDetector(
                    child: Text("Take a picture".tr),
                    onTap: () {
                      _getImage(ImageSource.camera);
                      Navigator.pop(context);
                    },
                  ),
                  Padding(padding: EdgeInsets.all(8.0)),
                  GestureDetector(
                    child: Text("Select from gallery".tr),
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
      // final newstatus = await Permission.camera.request();
    } else if (cameraPermission.isPermanentlyDenied) {
      showCustomDialog(
          context,
          "Camera permission denied,Please enable it from settings.".tr,
          "error", () {
        Navigator.pop(context);
      }, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: CustomDrawer(
          selectedPageIndex: 8,
          studentId: widget.actualchildId,
          enduserToStudentId: widget.endUserToStudentId,
        ),
        appBar: AppBar(
          // leading: IconButton(
          //   icon: Icon(Icons.menu, size: 30, color: CustomColors.white),
          //   onPressed: () => Navigator.of(context).pop(),
          // ),
          title: Text('manage_child'.tr),
        ),
        body: studentDTOs1.isEmpty
            ? Center(
                child: Text(
                  "please_add_child".tr,
                  style: TextStyle(
                      color: CustomColors.colorPrimaryDark, fontSize: 20),
                ),
              )
            : Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SizedBox(
                        height: 15,
                      ),
                      Text(
                        childName,
                        style: TextStyles.colorPrimaryheadingtextstyle,
                      ),
                      Text(
                        sotgcode,
                        style: TextStyles.colorPrimarybodytextstyle,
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
                                      backgroundImage:
                                          AssetImage(Images.profile),
                                    )
                              : _imageFile != null
                                  ? CircleAvatar(
                                      radius: 50,
                                      backgroundImage: FileImage(_imageFile!),
                                    )
                                  : CircleAvatar(
                                      radius: 50,
                                      backgroundImage:
                                          NetworkImage(imageNetworkUrl),
                                    ),
                          SizedBox(
                            width: 5,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (widget.actualchildId != 0) {
                                _showImageDialog();
                              } else {
                                showCustomDialog(context,
                                    "Please select the child".tr, "error", () {
                                  Navigator.pop(context);
                                }, true);
                              }
                            },
                            child: Image.asset(
                              Images.camera,
                              height: 35,
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed:
                                isUploading ? null : _uplaodImageToFirebase,
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.0, vertical: 2.0),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5))),
                            child:
                                Text('save'.tr, style: TextStyles.btntextstyle),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _imageFile = null;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.0, vertical: 2.0),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5))),
                            child: Text('cancel'.tr,
                                style: TextStyles.btntextstyle),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 80,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ontapRemoveChildtBtn();
                          },
                          style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 0.0, vertical: 0.0),
                              backgroundColor: CustomColors.red,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5))),
                          child: Text('remove_child'.tr,
                              style: TextStyles.removebtntextstyle),
                        ),
                      ),
                    ]),
              ));
  }

  Future<void> unsubscribeSelectedChildTopic(String topic) async {
    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
      print("Unsubscribed to topic: $topic");
    } catch (e) {
      print("Failed to Unsubscribed to topic: $e");
    }
  }

  Future<void> onRemoveChild() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = (prefs.getString('idToken') ?? "");
    int userId = (prefs.getInt('userId') ?? 0);
    if (widget.endUserToStudentId != 0 && widget.actualchildId != 0) {
      try {
        final url =
            "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-user-to-students/${widget.endUserToStudentId}";

        var headers = {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        };
        final response = await http.delete(Uri.parse(url), headers: headers);
        if (response.statusCode == 204) {
          print("responseBody  ${response.body}");

          await database.endUserServiceDao
              .deleteEndUserServiceByStudentId(widget.actualchildId);

          await database.endUserToStudentDao
              .deleteEnduserToStudentByParentIdAndStudentId(
                  userId, widget.actualchildId);

          final StudentInDivision? studentInDivision = await database
              .studentInDivisionDao
              .getSingleStudentInDivisionByStudentId(widget.actualchildId);
          if (studentInDivision != null) {
            final Student? student = await database.studentDao
                .getChildbyServerChildId(studentInDivision.studentId);
            if (student != null) {
              final int? schoolId = student.schoolBranchId;
              final int? stdOfSbId = studentInDivision.stdOfSbId;
              final int? divisionId = studentInDivision.divisionId;
              final int? childId = studentInDivision.studentId;
              if (schoolId != null &&
                  stdOfSbId != null &&
                  divisionId != null &&
                  childId != null) {
                final topic =
                    "school_${schoolId}_stdOfSbId_${stdOfSbId}_divisionId_${divisionId}_childId_${childId}";
                await unsubscribeSelectedChildTopic(topic);
              }
              await database.studentInDivisionDao
                  .deleteStudentInDivisionByStudentIdAndDivisionId(
                      widget.actualchildId, studentInDivision.divisionId);
            }
          }

          await database.studentDao
              .deleteStudentByServerId(widget.actualchildId);
          await prefs.remove("EnduserToStuId");
          await prefs.remove("name");
          await prefs.remove("NewChildId");

          showCustomDialog(context, "Child removed successfully".tr, "success",
              () {
            Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (context) {
              return HomePage();
            }), (route) => false);
          }, false);
        } else {
          print(response.reasonPhrase);
        }
      } catch (e) {
        print("error is $e");
      }
    } else {
      showCustomDialog(context, "Please select the child".tr, "error", () {
        Navigator.pop(context);
      }, true);
    }
  }

  UploadImageUrlToserver(String profilePictureUrl) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    final idToken = (prefs.getString('idToken') ?? "");
    try {
      final url = Uri.parse(
          'http://sotgapi.vedanshis.com:15100/services/sotgrest/api/students/update-profile-pic');
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      };
      final Student? student = await database.studentDao
          .getChildbyServerChildId(widget.actualchildId!);

      final requestBody = {
        "id": student!.serverId,
        "sotgCode": student.sotgCode,
        "name": student.name,
        "mobileNo": student.phone,
        "dob": student.dob,
        "gender": student.gender,
        "profilePic": profilePictureUrl,
        "status": student.status,
        "createdOn": student.createdOn.toUtc().toIso8601String(),
        "createdBy": student.createdBy == "null" ? 0 : student.createdBy,
        "modifiedBy": student.modifiedBy == "null" ? 0 : student.modifiedBy,
        "modifiedOn": student.modifiedOn.toUtc().toIso8601String(),
        "schoolBranchId": student.schoolBranchId,
      };
      final response =
          await http.post(url, headers: headers, body: jsonEncode(requestBody));
      if (response.statusCode == 200) {
        await database.studentDao
            .updateChild(Student.fromJson(requestBody, localId: student.id));
        setState(() {
          loadChilDetailsfromdb();
        });
        print("uploaded to server");
      } else {
        print("image not uplaoded server");
      }
    } catch (e) {
      print("error is $e");
    }
  }

  ontapRemoveChildtBtn() {
    showDialog(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: AlertDialog(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(
                'remove_child_msg'.tr,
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
                        Navigator.pop(context);
                        onRemoveChild();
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
}
