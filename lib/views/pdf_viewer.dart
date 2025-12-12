import 'dart:io';
import 'package:doc_scanner/models/document_model.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewer extends StatefulWidget {
  final DocumentModel documentModel;
  const PdfViewer({super.key, required this.documentModel});

  @override
  State<PdfViewer> createState() => _PdfViewerState();
}

class _PdfViewerState extends State<PdfViewer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.documentModel.title)),

      body: SfPdfViewer.file(File(widget.documentModel.imagePath)),
    );
  }
}
