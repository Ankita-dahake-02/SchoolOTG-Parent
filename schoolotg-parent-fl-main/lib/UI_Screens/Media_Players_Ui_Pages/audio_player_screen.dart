import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

// class AudioPlayerScreen extends StatefulWidget {
//   final audioUrl;
//   const AudioPlayerScreen({required this.audioUrl});

//   @override
//   State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
// }

// class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
//   final audipPlayer = AudioPlayer();
//   Duration duration = Duration.zero;
//   Duration position = Duration.zero;
//   bool isPlaying = false;
//   @override
//   void initState() {
//     super.initState();
//     initiateAllMethods();
//   }

//   initiateAllMethods() async {
//     audipPlayer.onPlayerStateChanged.listen((state) {
//       setState(() {
//         isPlaying = state == PlayerState.playing;
//       });
//     });
//     audipPlayer.onDurationChanged.listen((newDuration) {
//       setState(() {
//         duration = newDuration;
//       });
//     });

//     audipPlayer.onPositionChanged.listen((newPosition) {
//       setState(() {
//         position = newPosition;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     audipPlayer.dispose();
//     super.dispose();
//   }

//   String _formatTime(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, '0');
//     final hours = twoDigits(duration.inHours);
//     final minutes = twoDigits(duration.inMinutes.remainder(60));
//     final seconds = twoDigits(duration.inSeconds.remainder(60));
//     return [
//       if (duration.inHours > 0) hours,
//       minutes,
//       seconds,
//     ].join(":");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Play Audio"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(10),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.headphones_outlined,
//               size: 200,
//               color: CustomColors.colorPrimary,
//             ),
//             Text(
//               "Play Audio",
//               style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 30),
//             ),
//             SizedBox(
//               height: 20,
//             ),
//             Slider(
//                 min: 0,
//                 max: duration.inSeconds.toDouble(),
//                 value: position.inSeconds.toDouble(),
//                 activeColor: CustomColors.colorPrimary,
//                 inactiveColor: Colors.grey,
//                 onChanged: (value) async {
//                   final position = Duration(seconds: value.toInt());
//                   await audipPlayer.seek(position);
//                 }),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(_formatTime(position)),
//                   Text(_formatTime(duration)),
//                 ],
//               ),
//             ),
//             CircleAvatar(
//               radius: 30,
//               child: InkWell(
//                   onTap: () async {
//                     if (isPlaying) {
//                       await audipPlayer.pause();
//                     } else {
//                       try {
//                         await audipPlayer.play(UrlSource(widget.audioUrl));
//                       } catch (e) {
//                         print(e);
//                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                             content: Text(
//                                 "Audio playback failed. The provided audio source URL may be invalid or inaccessible.")));
//                       }
//                     }
//                   },
//                   child: Icon(isPlaying ? Icons.pause : Icons.play_arrow)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class AudioPlayerScreen extends StatefulWidget {
  final AudioFile;
  const AudioPlayerScreen({required this.AudioFile});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final audipPlayer = AudioPlayer();
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  bool isPlaying = false;
  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  initiateAllMethods() async {
    audipPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });
    audipPlayer.onDurationChanged.listen((newDuration) {
      if (!mounted) return;
      setState(() {
        duration = newDuration;
      });
    });

    audipPlayer.onPositionChanged.listen((newPosition) {
      if (!mounted) return;
      setState(() {
        position = newPosition;
      });
    });
  }

  @override
  void dispose() {
    audipPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              size: 25,
            )),
        title: Text(widget.AudioFile["fileName"]),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.headphones_outlined,
              size: 200,
              color: CustomColors.colorPrimaryDark,
            ),
            Text(
              "Play Audio",
              style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 30),
            ),
            SizedBox(
              height: 20,
            ),
            Slider(
                min: 0,
                max: duration.inSeconds > 0 ? duration.inSeconds.toDouble() : 1,
                value: position.inSeconds
                    .toDouble()
                    .clamp(0.0, duration.inSeconds.toDouble()),
                activeColor: CustomColors.colorPrimaryDark,
                inactiveColor: Colors.grey,
                onChanged: (value) async {
                  if (duration.inSeconds > 0) {
                    final position = Duration(seconds: value.toInt());
                    await audipPlayer.seek(position);
                  }
                }),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatDuration(position)),
                  Text(_formatDuration(duration)),
                ],
              ),
            ),
            GestureDetector(
              onTap: () async {
                if (isPlaying) {
                  await audipPlayer.pause();
                } else {
                  try {
                    await audipPlayer.play(UrlSource(widget.AudioFile["url"]));
                    audipPlayer.onPlayerComplete.listen((event) {
                      if (!mounted) return;
                      setState(() {
                        position = Duration.zero;
                        duration = Duration.zero;
                        isPlaying = false;
                      });
                    });
                  } catch (e) {
                    print(e);
                    displaysnackbar("Audio playback failed. The provided audio source URL may be invalid or inaccessible.", context);
                  }
                }
              },
              child: CircleAvatar(
                radius: 30,
                backgroundColor: CustomColors.colorPrimaryDark,
                child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
