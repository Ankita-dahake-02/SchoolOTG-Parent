import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

// class ViewFiles extends StatefulWidget {
//   final docUrl;
//   const ViewFiles({required this.docUrl});

//   @override
//   State<ViewFiles> createState() => _ViewFilesState();
// }

// class _ViewFilesState extends State<ViewFiles> {
//   String fileType = "";

//   @override
//   void initState() {
//     super.initState();
//     fetchFileType();
//   }

//   void fetchFileType() async {
//     try {
//       final response = await http.head(Uri.parse(widget.docUrl));
//       setState(() {
//         fileType = response.headers['content-type'] ?? "";
//       });
//     } catch (e) {
//       diaplaySnackbar("Failed to load file. Please try again.");
//     }
//   }

//   diaplaySnackbar(msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg)),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(title: Text("File Viewer")),
//         body: fileType == ""
//             ? const Center(child: CircularProgressIndicator())
//             : fileType == "application/pdf"
//                 ? PDF().cachedFromUrl(
//                     widget.docUrl,
//                     placeholder: (progress) =>
//                         Center(child: Text("Loading... $progress%")),
//                     errorWidget: (error) =>
//                         const Center(child: Text("Failed to load PDF")),
//                   )
//                 : Center(
//                     child: SizedBox(
//                       child: ElevatedButton(
//                         onPressed: () => OpenFileWith(),
//                         child: const Text(
//                           "Open File With",
//                           style: TextStyle(color: Colors.grey, fontSize: 20),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                             backgroundColor: CustomColors.colorPrimaryDark),
//                       ),
//                     ),
//                   ));
//   }

//   OpenFileWith() async {
//     try {
//       final file = await DefaultCacheManager().getSingleFile(widget.docUrl);
//       final result = await OpenFilex.open(file.path);
//       if (result.type == ResultType.noAppToOpen) {
//         diaplaySnackbar("No app found to open this file.");
//       } else if (result.type == ResultType.done) {
//         print("File opened successfully!");
//       } else {
//         print("Open result: ${result.message}");
//       }
//     } catch (e) {
//       diaplaySnackbar("Error opening file: $e");
//     }
//   }
// }

class ViewFiles extends StatefulWidget {
  final document;
  const ViewFiles({required this.document});

  @override
  State<ViewFiles> createState() => _ViewFilesState();
}

class _ViewFilesState extends State<ViewFiles> {
  @override
  void initState() {
    super.initState();
    print(widget.document);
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
            title: Text(widget.document["fileName"] ?? "File viewer")),
        body: widget.document["fileExtension"] == null ||
                widget.document["fileExtension"] == ""
            ? Center(
                child: Text(
                  "Unsupported file type",
                  style: TextStyle(color: Colors.grey),
                ),
              )
            : widget.document["fileExtension"] == "pdf"
                ? PDF().cachedFromUrl(
                    widget.document["url"],
                    placeholder: (progress) =>
                        Center(child: Text("Loading... $progress%")),
                    errorWidget: (error) =>
                        const Center(child: Text("Failed to load PDF")),
                  )
                : Center(
                    child: SizedBox(
                      child: ElevatedButton(
                        onPressed: () => OpenFileWith(widget.document["url"],
                            widget.document["fileExtension"]),
                        child: const Text(
                          "Open File With",
                          style: TextStyle(color: Colors.grey, fontSize: 20),
                        ),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: CustomColors.colorPrimaryDark),
                      ),
                    ),
                  ));
  }

  OpenFileWith(String networkUrl, String fileExtension) async {
    try {
      Map<String, String> mimeTypes = {
        "pdf": "application/pdf",
        "doc": "application/msword",
        "docx":
            "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
        "txt": "text/plain",
        "xlsx":
            "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        "xls": "application/vnd.ms-excel",
        "csv": "text/csv",
        "ppt": "application/vnd.ms-powerpoint",
        "pptx":
            "application/vnd.openxmlformats-officedocument.presentationml.presentation",
        "mp3": "audio/mpeg",
        "m4a": "audio/mp4",
        "jpg": "image/jpeg",
        "jpeg": "image/jpeg",
        "png": "image/png",
        "mp4": "video/mp4",
      };
      String? mimeType = mimeTypes[fileExtension.toLowerCase()] ?? "*/*";
      final file = await DefaultCacheManager().getSingleFile(networkUrl);
      final result = await OpenFilex.open(file.path, type: mimeType);
      if (result.type == ResultType.noAppToOpen) {
        displaysnackbar("No app found to open this file.",context);
      } else if (result.type == ResultType.done) {
        print("File opened successfully!");
      } else {
        print("Open result: ${result.message}");
      }
    } catch (e) {
      displaysnackbar("Error opening file: ${e.toString()}",context);
    }
  }
}
