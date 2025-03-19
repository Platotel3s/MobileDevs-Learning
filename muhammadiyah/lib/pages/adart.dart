import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class AnggaranDasarPage extends StatelessWidget {
  const AnggaranDasarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Anggaran Dasar Muhammadiyah'),
      ),
      body: SfPdfViewer.network(
        'https://arsip.muhammadiyah.or.id/muhfile/download/BUKU%20AD-ART%20MUHAMMADIYAH%20TAHUN%202020.pdf',
      ),
    );
  }
}


