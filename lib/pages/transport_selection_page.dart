import 'package:flutter/material.dart';
import 'driver_tracking_page.dart';

class TransportSelectionPage extends StatefulWidget {
  @override
  _TransportSelectionPageState createState() => _TransportSelectionPageState();
}

class _TransportSelectionPageState extends State<TransportSelectionPage> {
  String selectedTransport = 'Motos Livraison';

  Widget _buildTransportOption(
    String title,
    String price,
    String time,
    IconData icon,
    String transportType,
  ) {
    bool isSelected = selectedTransport == transportType;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTransport = transportType;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? Colors.green : Colors.transparent,
                border: Border.all(
                  color: isSelected ? Colors.green : Colors.grey[400]!,
                  width: 2,
                ),
              ),
            ),
            SizedBox(width: 16),
            Icon(icon, size: 40, color: Colors.grey[700]),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    time,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Retour',
          style: TextStyle(color: Colors.green, fontSize: 16),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selectionner le type de Transport',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            _buildTransportOption(
              'Velo Livraison',
              '2500 F CFA',
              '30 ms de route',
              Icons.pedal_bike,
              'Velo Livraison',
            ),

            _buildTransportOption(
              'Motos Livraison',
              '2500 F CFA',
              '30 ms de route',
              Icons.motorcycle,
              'Motos Livraison',
            ),

            _buildTransportOption(
              'Voiture Livraison',
              '3500 F CFA',
              '30 ms de route',
              Icons.directions_car,
              'Voiture Livraison',
            ),

            _buildTransportOption(
              'Car Livraison',
              '2500 F CFA',
              '30 ms de route',
              Icons.local_shipping,
              'Car Livraison',
            ),

            Spacer(),

            // Continue button
            Container(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  //  Navigator.push(
                  //context
                  // MaterialPageRoute(
                  //builder: (context) => DriverTrackingPage(),
                  // ),
                  //);
                },
                child: Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
