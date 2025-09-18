import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  Future<File> generatePatientPdf(Map<String, dynamic> data) async {
    final pdf = pw.Document();

    // Load logo from assets
    final logoData = await rootBundle.load("assets/logo.png");
    final logoImage = pw.MemoryImage(logoData.buffer.asUint8List());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Image(logoImage, height: 60),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Text("KUMARAKOM",
                      style: pw.TextStyle(
                          fontSize: 14, fontWeight: pw.FontWeight.bold)),
                  pw.Text("Cheepunkal P.O. Kumarakom, Kerala - 686563"),
                  pw.Text("Mob: +91 9876543210"),
                  pw.Text("GST No: 32AABCU9603R1ZW"),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 20),
          pw.Text("Patient Details",
              style: pw.TextStyle(
                  fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 10),
          pw.Table(
            columnWidths: {
              0: const pw.FlexColumnWidth(2),
              1: const pw.FlexColumnWidth(3),
            },
            children: [
              _row("Name", data["name"]),
              _row("Address", data["address"]),
              _row("WhatsApp", data["phone"]),
              _row("Booked On", data["bookedOn"]),
              _row("Treatment Date", data["treatmentDate"]),
              _row("Treatment Time", data["treatmentTime"]),
            ],
          ),
          pw.SizedBox(height: 20),
          pw.Text("Treatments",
              style: pw.TextStyle(
                  fontSize: 14, fontWeight: pw.FontWeight.bold)),
          pw.Table.fromTextArray(
            headers: ["Treatment", "Price", "Male", "Female", "Total"],
            data: (data["treatments"] as List<dynamic>)
                .map((t) => [
                      t["name"],
                      "₹${t["price"]}",
                      "${t["male"]}",
                      "${t["female"]}",
                      "₹${t["total"]}",
                    ])
                .toList(),
          ),
          pw.SizedBox(height: 20),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Container(
                width: 200,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    _summaryRow("Total Amount", "₹${data["totalAmount"]}"),
                    _summaryRow("Discount", "₹${data["discount"]}"),
                    _summaryRow("Advance", "₹${data["advance"]}"),
                    _summaryRow("Balance", "₹${data["balance"]}"),
                  ],
                ),
              )
            ],
          ),
          pw.SizedBox(height: 30),
          pw.Center(
            child: pw.Text("Thank you for choosing us",
                style: pw.TextStyle(
                    fontSize: 12,
                    color: PdfColors.green,
                    fontWeight: pw.FontWeight.bold)),
          ),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/patient_invoice.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  pw.TableRow _row(String key, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 4),
          child: pw.Text(key, style: const pw.TextStyle(fontSize: 12)),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(vertical: 4),
          child: pw.Text(value, style: const pw.TextStyle(fontSize: 12)),
        ),
      ],
    );
  }

  pw.Widget _summaryRow(String key, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(key,
              style:  pw.TextStyle(
                  fontSize: 12, fontWeight: pw.FontWeight.bold)),
          pw.Text(value, style: const pw.TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
