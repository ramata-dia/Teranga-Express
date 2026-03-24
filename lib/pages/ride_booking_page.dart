import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;

class RideBookingPage extends StatefulWidget {
  const RideBookingPage({Key? key}) : super(key: key);

  @override
  State<RideBookingPage> createState() => _RideBookingPageState();
}

class _RideBookingPageState extends State<RideBookingPage> {
  final MapController _mapController = MapController();

  final TextEditingController _departCtrl = TextEditingController();
  final TextEditingController _arriveeCtrl = TextEditingController();

  final LatLng _initialPosition = LatLng(14.716677, -17.467686); // Dakar

  List<LatLng> _routePoints = [];
  List<Marker> _markers = [];

  String _distance = "";
  String _duration = "";

  @override
  void dispose() {
    _departCtrl.dispose();
    _arriveeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Réserver une course"),
        backgroundColor: const Color(0xFF6366F1),
      ),
      body: Column(
        children: [
          _buildInputs(),
          Expanded(child: _buildMap()),
          if (_distance.isNotEmpty) _buildInfo(),
        ],
      ),
    );
  }

  /// ================= INPUTS =================
  Widget _buildInputs() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: _departCtrl,
            decoration: InputDecoration(
              hintText: "Point de départ (lat,lng)",
              prefixIcon: const Icon(Icons.location_on),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _arriveeCtrl,
            decoration: InputDecoration(
              hintText: "Point d'arrivée (lat,lng)",
              prefixIcon: const Icon(Icons.flag),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.alt_route),
              label: const Text("Afficher l'itinéraire"),
              onPressed: _getRoute,
            ),
          ),
        ],
      ),
    );
  }

  /// ================= MAP =================
  Widget _buildMap() {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(initialCenter: _initialPosition, initialZoom: 13),
      children: [
        TileLayer(
          urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
          userAgentPackageName: 'com.example.app',
        ),
        PolylineLayer(
          polylines: [
            Polyline(points: _routePoints, strokeWidth: 5, color: Colors.blue),
          ],
        ),
        MarkerLayer(markers: _markers),
      ],
    );
  }

  /// ================= INFOS =================
  Widget _buildInfo() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            "📏 $_distance",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            "⏱️ $_duration",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// ================= OSRM =================
  Future<void> _getRoute() async {
    if (_departCtrl.text.isEmpty || _arriveeCtrl.text.isEmpty) return;

    final start = _parseLatLng(_departCtrl.text);
    final end = _parseLatLng(_arriveeCtrl.text);

    final url =
        "https://router.project-osrm.org/route/v1/driving/"
        "${start.longitude},${start.latitude};"
        "${end.longitude},${end.latitude}"
        "?overview=full&geometries=geojson";

    final response = await http.get(Uri.parse(url));
    final data = jsonDecode(response.body);

    final coords = data['routes'][0]['geometry']['coordinates'];
    final distanceMeters = data['routes'][0]['distance'];
    final durationSeconds = data['routes'][0]['duration'];

    final List<LatLng> points = coords
        .map<LatLng>((c) => LatLng(c[1], c[0]))
        .toList();

    setState(() {
      _routePoints = points;
      _distance = "${(distanceMeters / 1000).toStringAsFixed(1)} km";
      _duration = "${(durationSeconds / 60).toStringAsFixed(0)} min";

      _markers = [
        Marker(
          point: points.first,
          child: const Icon(Icons.location_on, color: Colors.green, size: 40),
        ),
        Marker(
          point: points.last,
          child: const Icon(Icons.flag, color: Colors.red, size: 40),
        ),
      ];
    });

    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: LatLngBounds.fromPoints(points),
        padding: const EdgeInsets.all(50),
      ),
    );
  }

  LatLng _parseLatLng(String value) {
    final parts = value.split(',');
    return LatLng(double.parse(parts[0].trim()), double.parse(parts[1].trim()));
  }
}
