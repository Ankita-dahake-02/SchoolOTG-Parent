import 'package:flutter/material.dart';
import 'package:galleryimage/galleryimage.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attachmet.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Division.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Message.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/MessageToAttachement.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/MessageType.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Subject.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SubjectForDivision.dart';
import 'package:schoolotg_parent/UI_Screens/Media_Players_Ui_Pages/view_files_screen.dart';
import 'package:schoolotg_parent/UI_Screens/Media_Players_Ui_Pages/audio_player_screen.dart';
import 'package:schoolotg_parent/UI_Screens/Media_Players_Ui_Pages/video_player_screen.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationPage extends StatefulWidget {
  final int studentId;
  NotificationPage(this.studentId);
  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  int userId = 0;
  List<Map<String, dynamic>> notificationList = [];
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;
  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  initiateAllMethods() async {
    _notifierListener = () {
      if (isNotificationPageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        getMessages().then((_) {
          _isLoadingData = false;
        });
        isNotificationPageNotifier.value = false;
      }
    };
    isNotificationPageNotifier.addListener(_notifierListener);
    await getMessages();
  }

  @override
  void didUpdateWidget(NotificationPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.studentId != widget.studentId) {
      getMessages();
    }
  }

  @override
  void dispose() {
    super.dispose();
    isNotificationPageNotifier.removeListener(_notifierListener);
  }

  Future<void> getMessages() async {
    notificationList.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    if (widget.studentId != 0) {
      final EndUserToStudent? endUserToStudent = await database
          .endUserToStudentDao
          .getUserChildByChildIdndParentId(widget.studentId, userId);
      if (endUserToStudent != null &&
          endUserToStudent.verificationStatus == "VERIFIED") {
        final List<StudentInDivision?> studentInDivisionList = await database
            .studentInDivisionDao
            .getStudentInDivisionByStudentId(widget.studentId);
        if (studentInDivisionList.isNotEmpty) {
          final StudentInDivision? studentInDivision = studentInDivisionList[0];

          if (studentInDivision != null) {
            final Division? division = await database.divisionDao
                .getGradeBatchByServerId(studentInDivision.divisionId);
            final Student? selectedChild = await database.studentDao
                .getChildbyServerChildId(widget.studentId);
            if (selectedChild != null && division != null) {
              final List<Messages?> divisionwiseMessagelist = await database
                  .messageDao
                  .getListOfMessagesByDivIdSBIdAndOrderByServerId(
                      studentInDivision.divisionId,
                      selectedChild.schoolBranchId);
              if (selectedChild.gender == "MALE") {
                getNotificationMessageList(divisionwiseMessagelist, "MALE",
                    studentInDivision, selectedChild, division.divType);
              } else if (selectedChild.gender == "FEMALE") {
                getNotificationMessageList(divisionwiseMessagelist, "FEMALE",
                    studentInDivision, selectedChild, division.divType);
              }
            }
          }
        }
      }
    }
  }

  String getInitials(String text) {
    final wordsList = text.trim().split(" ");
    if (wordsList.length == 1) {
      return wordsList[0].substring(0, 2).toUpperCase();
    } else if (wordsList.length > 1) {
      return (wordsList[0][0] + wordsList[1][0]).toUpperCase();
    } else {
      return "";
    }
  }

  Color getColor(String text) {
    if (text == "Alert") {
      return Color.fromARGB(255, 224, 62, 62);
    } else if (text == "Announcement") {
      return Color.fromARGB(255, 100, 130, 212);
    } else if (text == "Assignment") {
      return Color.fromARGB(255, 121, 42, 173);
    } else if (text == "Class Update") {
      return Color.fromARGB(255, 28, 139, 167);
    } else if (text == "Home Work") {
      return Color.fromARGB(255, 219, 105, 64);
    } else if (text == "Event") {
      return Color.fromARGB(255, 203, 211, 97);
    } else if (text == "Notification") {
      return Color.fromARGB(255, 28, 167, 100);
    } else if (text == "Attendance") {
      return Color.fromARGB(255, 74, 209, 187);
    } else if (text == "Extra Class Attendance") {
      return Color.fromARGB(255, 23, 26, 199);
    } else if (text == "E Class") {
      return Color.fromARGB(255, 223, 88, 216);
    } else {
      return Color.fromARGB(255, 108, 136, 8);
    }
  }

  getNotificationMessageList(
      List<Messages?> divisionwiseMessagelist,
      String gender,
      StudentInDivision studentInDivision,
      Student selectedChild,
      String attendanceType) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    final Division? division = await database.divisionDao
        .getGradeBatchByServerId(studentInDivision.divisionId);
    for (final divmessage in divisionwiseMessagelist) {
      if (divmessage != null) {
        if (divmessage.genderSpecific == "ALL") {
          if (divmessage.postedFor == selectedChild.serverId ||
              divmessage.postedFor == 0) {
            String formattedDate =
                DateFormat("MMM d 'at' hh.mm a").format(divmessage.postedOn);
            final MessageType? messageType = await database.messageTypeDao
                .getMessagesByServerMessagTypeId(divmessage.TypeId);
            if (messageType != null) {
              final leading_icon = getInitials(messageType.type);
              final leading_color = getColor(messageType.type);
              final List<MessageToAttachment?> messageToAttachmentList =
                  await database.messageToAttachmentDao
                      .getMessageToAttachmentByMessageServerId(
                          divmessage.serverId);
              List attachementTypeAndUrlList = [];
              for (final messageToAttachment in messageToAttachmentList) {
                if (messageToAttachment != null) {
                  final Attachment? attachment = await database.attachmentDao
                      .getAttachmentByServerId(
                          messageToAttachment.attachmentServerId);
                  if (attachment != null) {
                    attachementTypeAndUrlList.add({
                      "attachmentType": attachment.attachmentType,
                      "attachmentName": attachment.attachmentName,
                      "url": attachment.url
                    });
                  }
                }
              }
              String subjectName = "";
              Subject? subject;
              if (divmessage.subjectForDivisionId != 0) {
                final SubjectForDivision? subjectForDivision = await database
                    .subjectForDivisionDao
                    .getSubjectForDivisionByServerId(
                        divmessage.subjectForDivisionId);
                if (subjectForDivision != null) {
                  subject = await database.subjectDao
                      .getSubjectByServerId(subjectForDivision.subjectId);
                }
              }
              if (attendanceType == "DIVISIONWISE") {
                if (messageType.name == "Attendance" ||
                    messageType.name == "Extra Class Attendance" ||
                    messageType.name == "E Class") {
                  subjectName = "";
                } else {
                  if (divmessage.roleType == "CLASSCOORDINATOR") {
                    subjectName = "";
                  } else if (divmessage.roleType == "TEACHER" &&
                      subject != null) {
                    subjectName = subject.name;
                  }
                }
              } else if (attendanceType == "SUBJECTWISE") {
                if (divmessage.roleType == "CLASSCOORDINATOR") {
                  subjectName = "";
                } else if (divmessage.roleType == "TEACHER" &&
                    subject != null) {
                  subjectName = subject.name;
                } else {
                  if (messageType.name == "Attendance" ||
                      messageType.name == "Extra Class Attendance" ||
                      messageType.name == "E Class") {
                    if (subject != null) {
                      subjectName = subject.name;
                    }
                  }
                }
              }
              notificationList.add({
                "messageId": divmessage.serverId,
                "postedFor": divmessage.postedFor,
                "postedOn": formattedDate,
                "text": divmessage.text,
                "subjectForDivisionId": divmessage.subjectForDivisionId,
                "subjectName": subjectName,
                "attachementTypeAndUrlList": attachementTypeAndUrlList,
                "messageType": messageType.type,
                "trailing_icon": division?.name ?? "",
                "leading_icon": leading_icon,
                "leading_color": leading_color,
              });
            }
          }
        } else if (divmessage.genderSpecific == gender) {
          String formattedDate =
              DateFormat("MMM d 'at' hh.mm a").format(divmessage.postedOn);
          final MessageType? messageType = await database.messageTypeDao
              .getMessagesByServerMessagTypeId(divmessage.TypeId);
          if (messageType != null) {
            final leading_icon = getInitials(messageType.type);
            final leading_color = getColor(messageType.type);
            final List<MessageToAttachment?> messageToAttachmentList =
                await database.messageToAttachmentDao
                    .getMessageToAttachmentByMessageServerId(
                        divmessage.serverId);
            List attachementTypeAndUrlList = [];
            for (final messageToAttachment in messageToAttachmentList) {
              if (messageToAttachment != null) {
                final Attachment? attachment = await database.attachmentDao
                    .getAttachmentByServerId(
                        messageToAttachment.attachmentServerId);
                if (attachment != null) {
                  attachementTypeAndUrlList.add({
                    "attachmentType": attachment.attachmentType,
                    "attachmentName": attachment.attachmentName,
                    "url": attachment.url
                  });
                }
              }
            }
            notificationList.add({
              "messageId": divmessage.serverId,
              "postedFor": divmessage.postedFor,
              "postedOn": formattedDate,
              "text": divmessage.text,
              "subjectForDivisionId": divmessage.subjectForDivisionId,
              "subjectName": "",
              "attachementTypeAndUrlList": attachementTypeAndUrlList,
              "messageType": messageType.type,
              "trailing_icon": division?.name ?? "",
              "leading_icon": leading_icon,
              "leading_color": leading_color,
            });
          }
        }
      }
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: notificationList.isNotEmpty
              ? ListView.builder(
                  itemCount: notificationList.length,
                  itemBuilder: (BuildContext context, index) {
                    return Container(
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: notificationList[index]
                                ["leading_color"],
                            child: Text(notificationList[index]["leading_icon"],
                                style: TextStyle(color: Colors.white)),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          notificationList[index]
                                              ["messageType"],
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16),
                                        ),
                                        Text(
                                            notificationList[index]["postedOn"],
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 13)),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          notificationList[index]
                                              ["trailing_icon"],
                                          style: TextStyle(
                                              color: Colors.grey, fontSize: 12),
                                        ),
                                        Text(
                                          notificationList[index]
                                              ["subjectName"],
                                          style: TextStyle(
                                              color: Colors.grey, fontSize: 12),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                notificationList[index]["text"] == ""
                                    ? SizedBox.shrink()
                                    : Text(
                                        notificationList[index]["text"],
                                        style: TextStyle(fontSize: 13),
                                      ),
                                if ((notificationList[index]
                                        ["attachementTypeAndUrlList"] as List)
                                    .isNotEmpty)
                                  DisplayAttachment(notificationList[index]
                                      ["attachementTypeAndUrlList"]),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  })
              : Center(
                  child: Text(
                  "No messages available".tr,
                  style: TextStyle(color: Colors.grey),
                )),
        ),
      ],
    );
  }

  Widget DisplayAttachment(List attachementList) {
    List<String> imageUrlList = [];
    List<String> videoUrlList = [];
    List<Map<String, String>> DocumentUrlList = [];
    Map<String, String> AudioFile = {};
    for (final attachment in attachementList) {
      if (attachment["attachmentType"] == "IMAGE" && attachment["url"] != "") {
        imageUrlList.add(attachment["url"]);
      } else if (attachment["attachmentType"] == "DOCUMENT" &&
          attachment["url"] != "") {
        String fileName =
            (attachment["attachmentName"] as String).split('/').last;
        String fileExtension = fileName.split('.').last;
        DocumentUrlList.add({
          "fileName": fileName,
          "fileExtension": fileExtension,
          "url": attachment["url"],
        });
      } else if (attachment["attachmentType"] == "VIDEO" &&
          attachment["url"] != "") {
        videoUrlList.add(attachment["url"]);
      } else if (attachment["attachmentType"] == "AUDIO" &&
          attachment["url"] != "") {
        String fileName =
            (attachment["attachmentName"] as String).split('/').last;
        String fileExtension = fileName.split('.').last;
        AudioFile["fileName"] = fileName;
        AudioFile["fileExtension"] = fileExtension;
        AudioFile["url"] = attachment["url"];
      }
    }
    if (imageUrlList.isNotEmpty) {
      final numberOfImageDisplay =
          imageUrlList.length <= 3 ? imageUrlList.length : 3;
      return SizedBox(
        width: 200,
        child: GalleryImage(
            showAppBar: true,
            numOfShowImages: numberOfImageDisplay,
            maxScale: 20,
            titleGallery: "Display Images",
            loadingWidget: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60,
                  height: 70,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey),
                ),
                Icon(
                  Icons.image,
                  color: Colors.white,
                )
              ],
            ),
            textStyleOfNumberWidget:
                TextStyle(fontSize: 25, color: Colors.white),
            imageUrls: imageUrlList),
      );
    } else if (DocumentUrlList.isNotEmpty) {
      return SizedBox(
        width: 200,
        child: ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: DocumentUrlList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: Container(
                  margin: EdgeInsets.only(top: 5),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.orangeAccent, width: 2),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    Icon(
                      Icons.file_copy_rounded,
                      color: Colors.orangeAccent,
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Expanded(
                      child: Text(
                        DocumentUrlList[index]["fileName"] != null ||
                                DocumentUrlList[index]["fileName"] != ""
                            ? DocumentUrlList[index]["fileName"] ?? ""
                            : "View File",
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                    ),
                  ]),
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      (MaterialPageRoute(builder: (context) {
                        return ViewFiles(document: DocumentUrlList[index]);
                      })));
                },
              );
            }),
      );
    } else if (videoUrlList.isNotEmpty) {
      return SizedBox(
        height: 70,
        child: ListView.builder(
            itemCount: videoUrlList.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      margin: EdgeInsets.only(
                        right: 10,
                      ),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey),
                    ),
                    Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(
                          Icons.play_circle,
                          color: Colors.white,
                        ))
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          VideoPlayerPage(videoUrl: videoUrlList[index]),
                    ),
                  );
                },
              );
            }),
      );
    } else if (AudioFile.isNotEmpty) {
      return GestureDetector(
        child: Container(
          width: 200,
          margin: EdgeInsets.only(top: 5),
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(10)),
          child: Row(children: [
            Icon(
              Icons.headphones,
              color: Colors.blue,
            ),
            SizedBox(
              width: 4,
            ),
            Expanded(
              child: Text(
                AudioFile["fileName"] != null || AudioFile["fileName"] != ""
                    ? AudioFile["fileName"] ?? ""
                    : "recording.m4a",
                softWrap: true,
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
              ),
            ),
          ]),
        ),
        onTap: () {
          Navigator.push(
              context,
              (MaterialPageRoute(builder: (context) {
                return AudioPlayerScreen(AudioFile: AudioFile);
              })));
        },
      );
    } else {
      return Text("no attachment link found");
    }
  }
}
