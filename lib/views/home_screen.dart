// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:doc_scanner/constant/app_colors.dart';
import 'package:doc_scanner/constant/custome_button.dart';
import 'package:doc_scanner/helpers/permission_helper.dart'
    as permission_helper;
import 'package:doc_scanner/models/document_model.dart';
import 'package:doc_scanner/routes/routes.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:doc_scanner/views/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<DocumentModel> documents = [];

  @override
  void initState() {
    super.initState();
    loadDocuments();
  }

  void loadDocuments() {
    documents = documentModel.getAll();
    if (!mounted) return;
    setState(() {});
  }

  Future<void> scanDocument() async {
    try {
      await permission_helper.requestCameraPermission();

      final result = await FlutterDocScanner().getScanDocuments(page: 3);

      if (result == null) return;

      String? path;
      int pageCount = 0;

      if (result is Map && result['pdfUri'] != null) {
        path = result['pdfUri'];
      } else if (result is List && result.isNotEmpty) {
        final first = result.first;
        if (first is File) path = first.path;
      }

      if (result is Map && result["pageCount"] != null) {
        pageCount = result["pageCount"];
      }

      if (path == null) return;

      moveToAppDir(File(path), pageCount);
    } catch (e) {
      debugPrint("Scan error: $e");
    }
  }

  Future<void> moveToAppDir(File oldFile, int pageCount) async {
    try {
      final Directory appDocumentsDir =
          await getApplicationDocumentsDirectory();

      final cleanedOldPath = Uri.parse(oldFile.path).toFilePath();
      final correctOldFile = File(cleanedOldPath);

      final Directory docDir = Directory("${appDocumentsDir.path}/doc");
      if (!await docDir.exists()) {
        await docDir.create(recursive: true);
      }

      String fileName = "scan_${DateTime.now().toIso8601String()}";
      String newPath = "${docDir.path}/$fileName.pdf";

      File newFile = await correctOldFile.copy(newPath);

      final doc = DocumentModel(
        title: fileName,
        description: "Pages : $pageCount",
        imagePath: newFile.path,
        createdAt: DateTime.now(),
      );

      documentModel.put(doc);
      loadDocuments();
    } catch (e) {
      debugPrint("Error saving file :: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: CustomDrawer(),

      appBar: AppBar(
        backgroundColor: AppColors.whiteSmoke,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("assets/images/welcomelogo.png", height: 28),
            const Spacer(),
            const Text(
              "Scanner",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.redAccent,
              ),
            ),
            const Spacer(),
          ],
        ),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.menu, color: Colors.grey),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: documents.isEmpty
            ? const Center(
                child: Text(
                  "No Documents Found\nTap Scan to Add",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      pushNamed(
                        routeName: RoutesName.pdfviewer,
                        arguments: documents[index],
                      );
                    },
                    child: Slidable(
                      key: ValueKey(documents[index].id),
                      startActionPane: ActionPane(
                        motion: const ScrollMotion(),

                        dismissible: DismissiblePane(
                          onDismissed: () {
                            documentModel.remove(documents[index].id);

                            final file = File(documents[index].imagePath);
                            if (file.existsSync()) file.delete();

                            loadDocuments();
                            setState(() {});
                          },
                        ),

                        children: [
                          SlidableAction(
                            onPressed: (v) {
                              documentModel.remove(documents[index].id);

                              final file = File(documents[index].imagePath);
                              if (file.existsSync()) file.delete();

                              loadDocuments();
                            },
                            backgroundColor: const Color(0xFFFE4A49),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'Delete',
                          ),

                          SlidableAction(
                            flex: 2,
                            onPressed: (v) async {
                              final file = File(documents[index].imagePath);

                              if (!file.existsSync()) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("File not found"),
                                  ),
                                );
                                return;
                              }

                              await Share.shareXFiles([
                                XFile(file.path),
                              ], text: "Sharing scanned document");
                            },
                            backgroundColor: const Color(0xFF7BC043),
                            foregroundColor: Colors.white,
                            icon: Icons.share,
                            label: 'Share',
                          ),
                        ],
                      ),
                      child: _docWidget(model: documents[index]),
                    ),
                  );
                },
              ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: CustomeButton(
          title: "Scan",
          height: 60,
          width: 390,
          onPressed: scanDocument,
        ),
      ),
    );
  }

  Widget _docWidget({required DocumentModel model}) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.whiteSmoke,
      ),
      child: Row(
        children: [
          SizedBox(
            height: 80,
            width: 80,
            child: Image.asset("assets/images/demo.png"),
          ),
          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  model.createdAt.toString().substring(0, 16),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
