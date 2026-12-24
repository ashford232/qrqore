import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gal/gal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qrqore/views/select_barcode_option.dart';
import 'package:share_plus/share_plus.dart';

class ViewBarcode extends StatefulWidget {
  final BarcodeContent content;
  final QrOption option;

  const new({super.key, required this.content, required this.option});

  @override
  State<ViewBarcode> createState() => _ViewBarcodeState();
}

class _ViewBarcodeState extends State<ViewBarcode> {
  final qrKey = GlobalKey();

  Future<Uint8List> captureQr() async {
    final boundary =
        qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);

    image.dispose();
    return data!.buffer.asUint8List();
  }

  Future<void> saveQr() async {
    try {
      final bytes = await captureQr();
      await Gal.putImageBytes(
        bytes,
        name: 'qr_${widget.option.title}_${DateTime.now()}',
      );
      Fluttertoast.showToast(msg: "Saved");
    } catch (err) {
      Fluttertoast.showToast(msg: "$err");
    }
  }

  Future<void> shareQr() async {
    try {
      final bytes = await captureQr();

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: 'image/png')],
          fileNameOverrides: ['qrqore.png'],
        ),
      );
    } catch (err) {
      Fluttertoast.showToast(msg: "$err");
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.option.title),
        backgroundColor: colors.surfaceContainer,
        actions: [
          IconButton(onPressed: saveQr, icon: Icon(Icons.save_alt)),
          IconButton(onPressed: shareQr, icon: Icon(Icons.share)),
          const SizedBox(width: 16),
        ],
      ),
      backgroundColor: colors.surfaceContainer,

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .center,
          children: [
            Center(
              child: Column(
                children: [
                  RepaintBoundary(
                    key: qrKey,
                    child: Material(
                      clipBehavior: .antiAlias,
                      shape: ContinuousRectangleBorder(
                        borderRadius: .circular(35),
                      ),
                      child: BarcodeView(
                        width: MediaQuery.of(context).size.width * 0.8,
                        widget.content.toPayload(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
