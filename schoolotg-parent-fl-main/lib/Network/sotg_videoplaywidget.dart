// // ignore_for_file: must_be_immutable, avoid_print

// import 'dart:core';


// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:schoolotg_parent/network/sotg_helper.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Play extends StatefulWidget {
//   String ip;
//   String id;
//   List<Map<String, String>> iceServers = [
//     {'url': 'stun:stun.l.google.com:19302'},
//   ];
//   bool userscreen;

//   Play({Key? key, required this.ip, required this.id, required this.userscreen})
//       : super(key: key);

//   @override
//   _PlayState createState() => _PlayState();
// }

// class _PlayState extends State<Play> {
//   final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   List<String> abrList = [];
//   // ignore: unused_field
//   String _currentAbr = 'Automatic';

//   // ignore: unused_field
//   bool _inCalling = false;
//   bool _isPaused = false;
//   bool _isFullScreen = false;

//   _PlayState();

//   late SharedPreferences _prefs;

//   @override
//   initState() {
//     super.initState();
//     _initData();
//     initRenderers();
//     _connect();
//   }

//   _initData() async {
//     _prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _prefs.setString('type', "publish");
//     });
//   }

//   initRenderers() async {
//     await _localRenderer.initialize();
//     await _remoteRenderer.initialize();
//   }

//   @override
//   deactivate() {
//     super.deactivate();
//     if (AntMediaFlutter.anthelper != null) AntMediaFlutter.anthelper?.close();
//     _localRenderer.dispose();
//     _remoteRenderer.dispose();
//   }

//   void _connect() async {
//     AntMediaFlutter.connect(
//         //host
//         widget.ip,
//         //streamID
//         widget.id,
//         //roomID
//         '',
//         //token
//         '',
//         AntMediaType.Play,
//         widget.userscreen,
//         //onStateChange
//         (HelperState state) {
//           switch (state) {
//             case HelperState.CallStateNew:
//               setState(() {
//                 _inCalling = true;
//               });
//               break;
//             case HelperState.CallStateBye:
//               setState(() {
//                 _localRenderer.srcObject = null;
//                 _remoteRenderer.srcObject = null;
//                 _inCalling = false;
//                 _isPaused ? _isPaused : Navigator.pop(context);
//                 // Navigator.pop(context);
//               });
//               break;
//             case HelperState.ConnectionOpen:
//               break;
//             case HelperState.ConnectionClosed:
//               break;
//             case HelperState.ConnectionError:
//               break;
//           }
//         },

      
//         ((stream) {
//           setState(() {
//             _remoteRenderer.srcObject = stream;
//           });
//         }),

       
//         ((stream) {
//           setState(() {
//             _remoteRenderer.srcObject = stream;
//           });
//         }),

        
//         (datachannel) {
//           print(datachannel.id);
//           print(datachannel.state);
//         },

        
//         (channel, message, isReceived) {},

       
//         (stream) {},

      
//         ((stream) {
//           setState(() {
//             _remoteRenderer.srcObject = null;
//           });
//         }),
//         widget.iceServers,
//         (command, mapData) {
//           if (command == 'notification') {
//             if (mapData["definition"] == "play_started") {
//               setState(() {
//                 _inCalling = true;
//               });
//               AntMediaFlutter.anthelper?.getStreamInfo(widget.id);
//             }
//           } else if (command == 'streamInformation') {
//             abrList = ['Automatic'];
//             print(mapData['streamInfo']);
//             mapData['streamInfo'].forEach((abrSetting) =>
//                 {abrList.add(abrSetting['streamHeight'].toString())});

//             setState(() {
//               abrList;
//             });
//           }
//         });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//         height: 500,
//         child: OrientationBuilder(
//           builder: (context, orientation) {
//             return Stack(
//               children: <Widget>[
//                 _isFullScreen
//                     ? Container(
//                         margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
//                         width: MediaQuery.of(context).size.width,
//                         height: MediaQuery.of(context).size.height,
//                         decoration: const BoxDecoration(color: Colors.black54),
//                         child: RTCVideoView(_remoteRenderer,
//                             objectFit: orientation == Orientation.portrait
//                                 ? RTCVideoViewObjectFit
//                                     .RTCVideoViewObjectFitContain
//                                 : RTCVideoViewObjectFit
//                                     .RTCVideoViewObjectFitCover),
//                       )
//                     : Container(
//                         margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
//                         width: MediaQuery.of(context).size.width,
//                         height: MediaQuery.of(context).size.height,
//                         decoration: const BoxDecoration(color: Colors.black54),
//                         child: RTCVideoView(_remoteRenderer),
//                       ),
//               ],
//             );
//           },
//         ));
//   }
// }
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:schoolotg_parent/Network/sotg_helper.dart';

class Play extends StatefulWidget {
  final bool userscreen;
  final List<Map<String, String>> cameras;

  const Play({
    Key? key,
    required this.userscreen,
    required this.cameras,
  }) : super(key: key);

  @override
  State<Play> createState() => _PlayState();
}

class _PlayState extends State<Play> {
  final List<RTCVideoRenderer> _renderers = [];
  int? selectedCameraIndex;

  @override
  void initState() {
    super.initState();
    initRenderers();
  }

  Future<void> initRenderers() async {
    for (int i = 0; i < widget.cameras.length; i++) {
      RTCVideoRenderer renderer = RTCVideoRenderer();
      await renderer.initialize();
      _renderers.add(renderer);

      final camera = widget.cameras[i];
      final ip = camera['ip'];
      final id = camera['id'];

      if (ip != null && id != null) {
        connectToCamera(ip, id, renderer);
      } else {
        if (kDebugMode) {
          print('Camera IP or ID missing for camera $i');
        }
      }
    }

    if (widget.cameras.length == 1) {
      selectedCameraIndex = 0;
    }

    setState(() {});
  }

  void connectToCamera(String ip, String id, RTCVideoRenderer renderer) {
    AntMediaFlutter.connect(
      ip,
      id,
      '',
      '',
      AntMediaType.Play,
      widget.userscreen,
      (HelperState state) {
        if (kDebugMode) {
          print("Connection state: $state");
        }
      },
      (stream) {
        renderer.srcObject = stream;
        setState(() {});
      },
      (stream) {
        renderer.srcObject = stream;
        setState(() {});
      },
      (datachannel) {},
      (channel, message, isReceived) {},
      (stream) {},
      (stream) {
        renderer.srcObject = null;
        setState(() {});
      },
      [
        {'url': 'stun:stun.l.google.com:19302'}
      ],
      (command, data) {},
    );
  }

  @override
  void dispose() {
    for (var renderer in _renderers) {
      renderer.dispose();
    }
    AntMediaFlutter.anthelper?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 550,
        padding: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: selectedCameraIndex != null
            ? _buildSingleCameraView()
            : _buildGridView(),
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      itemCount: _renderers.length,
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final renderer = _renderers[index];
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedCameraIndex = index;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.black,
            ),
            child: Stack(
              children: [
                RTCVideoView(renderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Text(
                    'CAM ${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      backgroundColor: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSingleCameraView() {
  return PageView.builder(
    itemCount: _renderers.length,
    controller: PageController(initialPage: selectedCameraIndex ?? 0),
    onPageChanged: (index) {
      setState(() {
        selectedCameraIndex = index;
      });
    },
    itemBuilder: (context, index) {
      final renderer = _renderers[index];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Daycare_Subject',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 480,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.black,
              ),
              child: Stack(
                children: [
                  RTCVideoView(
                    renderer,
                    objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Text(
                      'CAM ${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        backgroundColor: Colors.black54,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 10,
                    right: 10,
                    child: Text(
                      '31/03/2020 08:19:20',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        backgroundColor: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}


  // Widget _buildSingleCameraView() {
  //   final renderer = _renderers[selectedCameraIndex ?? 0];
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     children: [
  //       const Text(
  //         'Daycare_Subject',
  //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //       ),
  //       Padding(
  //         padding: const EdgeInsets.all(8.0),
  //         child: Container(
  //           height: 480,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(10),
  //             color: Colors.black,
  //           ),
  //           child: Stack(
  //             children: [
  //               RTCVideoView(renderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover),
  //               Positioned(
  //                 bottom: 10,
  //                 left: 10,
  //                 child: Text(
  //                   'CAM ${selectedCameraIndex! + 1}',
  //                   style: const TextStyle(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.bold,
  //                     backgroundColor: Colors.black54,
  //                   ),
  //                 ),
  //               ),
  //               const Positioned(
  //                 top: 10,
  //                 right: 10,
  //                 child: Text(
  //                   '31/03/2020 08:19:20',
  //                   style: TextStyle(
  //                     color: Colors.white,
  //                     fontSize: 14,
  //                     backgroundColor: Colors.black54,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       )
  //     ],
  //   );
  // }
}
