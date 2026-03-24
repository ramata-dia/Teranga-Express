import 'package:flutter/material.dart';

import 'package:flutter_icons_plus/flutter_icons_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Icon(
            FlutterIcons.keyboardBackspaceMdi,
            color: Color.fromRGBO(33, 45, 82, 1),
          ),
        ),
        title: Text(
          "Select Dates",
          style: TextStyle(color: Color.fromRGBO(33, 45, 82, 1)),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Container(
                height: 350.0,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: SfDateRangePicker(
                  selectionMode: DateRangePickerSelectionMode.range,
                  headerStyle: DateRangePickerHeaderStyle(
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              BookingDetails(),
              BookingPropertyFeatures(),
              SizedBox(height: 10.0),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingPropertyFeatures extends StatelessWidget {
  const BookingPropertyFeatures({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      padding: EdgeInsets.symmetric(vertical: 20.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [item("Room", "01"), item("Adult", "02"), item("Child", "0")],
      ),
    );
  }
}

Widget item(String title, String count) {
  return Expanded(
    child: Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Color.fromRGBO(138, 150, 190, 0.2)),
        ),
      ),
      child: Column(
        children: [
          Text(title, style: GoogleFonts.inter()),
          Text(count, style: GoogleFonts.inter()),
        ],
      ),
    ),
  );
}

class BookingDetails extends StatelessWidget {
  const BookingDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      padding: EdgeInsets.symmetric(vertical: 20.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Book a Room",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontWeight: FontWeight.w600),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("CHECK IN", style: GoogleFonts.inter(fontSize: 12.0)),
                    SizedBox(height: 5.0),
                    Text("Oct 14", style: GoogleFonts.inter(fontSize: 20.0)),
                    SizedBox(height: 5.0),
                    Text("Wednesday", style: GoogleFonts.inter(fontSize: 20.0)),
                  ],
                ),
                Container(
                  width: 45.0,
                  height: 45.0,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: Icon(FlutterIcons.arrowRightAnt, color: Colors.white),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("CHECK OUT", style: GoogleFonts.inter(fontSize: 12.0)),
                    SizedBox(height: 5.0),
                    Text("Oct 17", style: GoogleFonts.inter(fontSize: 20.0)),
                    SizedBox(height: 5.0),
                    Text("Saturday", style: GoogleFonts.inter(fontSize: 20.0)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
