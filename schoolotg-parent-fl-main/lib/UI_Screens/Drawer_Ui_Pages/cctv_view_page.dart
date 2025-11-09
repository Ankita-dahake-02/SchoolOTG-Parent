import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  final List<String> videoUrls = [
    'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
      'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
        'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
          'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
    // Add more URLs if needed
  ];

  late List<VideoPlayerController> controllers;
  int? selectedCameraIndex;

  @override
  void initState() {
    super.initState();

    // Auto-select if only one video
    if (videoUrls.length == 1) {
      selectedCameraIndex = 0;
    }

    controllers = videoUrls
        .map((url) => VideoPlayerController.networkUrl(Uri.parse(url)))
        .toList();

    for (var controller in controllers) {
      controller.initialize().then((_) {
        controller.setLooping(true);
        if (selectedCameraIndex == null) {
          controller.play(); // Grid autoplay
        } else {
          controller.play(); // Auto-play in single mode
        }
        setState(() {});
      });
    }
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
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
      itemCount: controllers.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final controller = controllers[index];
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedCameraIndex = index;
              for (int i = 0; i < controllers.length; i++) {
                if (i == index) {
                  controllers[i].play();
                } else {
                  controllers[i].pause();
                }
              }
            });
          },
          child: Container(
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  controller.value.isInitialized
                      ? SizedBox.expand(
                          child: FittedBox(
                            fit: BoxFit.fill,
                            child: SizedBox(
                              width: controller.value.size.width,
                              height: controller.value.size.height,
                              child: VideoPlayer(controller),
                            ),
                          ),
                        )
                      : const Center(child: CircularProgressIndicator()),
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
          ),
        );
      },
    );
  }

  Widget _buildSingleCameraView() {
    return PageView.builder(
      itemCount: controllers.length,
      controller: PageController(initialPage: selectedCameraIndex ?? 0),
      onPageChanged: (index) {
        setState(() {
          selectedCameraIndex = index;
          for (int i = 0; i < controllers.length; i++) {
            if (i == index) {
              controllers[i].play();
            } else {
              controllers[i].pause();
            }
          }
        });
      },
      itemBuilder: (context, index) {
        final controller = controllers[index];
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: controller.value.isInitialized
                      ? Stack(
                          children: [
                            SizedBox.expand(
                              child: FittedBox(
                                fit: BoxFit.cover,
                                child: SizedBox(
                                  width: controller.value.size.width,
                                  height: controller.value.size.height,
                                  child: VideoPlayer(controller),
                                ),
                              ),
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
                        )
                      : const Center(child: CircularProgressIndicator()),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}