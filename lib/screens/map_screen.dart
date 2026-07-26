import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';

class MapScreen extends StatefulWidget {
  final String channelId;
  final String channelName;

  const MapScreen({
    super.key,
    required this.channelId,
    required this.channelName,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  final Map<String, Marker> _markers = {};
  StreamSubscription<Position>? _positionStream;
  bool _isSharingLocation = false;
  Timer? _updateTimer;
  List<String> _channelMembers = [];
  bool _isEmergency = false;
  String? _emergencyName;
  double? _emergencyLat;
  double? _emergencyLng;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    _loadChannelMembers();
    _listenEmergency();
  }

  void _listenEmergency() {
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .snapshots()
        .listen((snapshot) {
      final data = snapshot.data();
      if (data == null) return;
      final emergencyUid = data['emergencyUid'];
      setState(() {
        _isEmergency = emergencyUid != null && emergencyUid != '';
        _emergencyName = data['emergencyName'];
        _emergencyLat = data['emergencyLat'];
        _emergencyLng = data['emergencyLng'];
      });

      // Acil durum konumunu haritaya ekle
      if (_isEmergency && _emergencyLat != null && _emergencyLng != null) {
        _addEmergencyMarker();
        // Haritayı acil konum üzerine odakla
        _mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(
            LatLng(_emergencyLat!, _emergencyLng!),
            15,
          ),
        );
      } else {
        setState(() => _markers.remove('emergency'));
      }
    });
  }

  void _addEmergencyMarker() {
    if (_emergencyLat == null || _emergencyLng == null) return;
    setState(() {
      _markers['emergency'] = Marker(
        markerId: const MarkerId('emergency'),
        position: LatLng(_emergencyLat!, _emergencyLng!),
        infoWindow: InfoWindow(
          title: '🚨 ACİL DURUM',
          snippet: _emergencyName ?? 'Kullanıcı',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          BitmapDescriptor.hueOrange,
        ),
      );
    });
  }

  Future<void> _loadChannelMembers() async {
    final doc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    final members = List<String>.from(doc.data()?['members'] ?? []);
    setState(() => _channelMembers = members);
    _listenToUserLocations();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    final position = await Geolocator.getCurrentPosition();
    setState(() => _currentPosition = position);

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(
        LatLng(position.latitude, position.longitude),
        14,
      ),
    );
  }

  void _startSharingLocation() {
    setState(() => _isSharingLocation = true);

    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((position) {
      _updateLocationOnFirestore(position);
    });

    _updateTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_currentPosition != null) {
        _updateLocationOnFirestore(_currentPosition!);
      }
    });
  }

  void _stopSharingLocation() {
    setState(() => _isSharingLocation = false);
    _positionStream?.cancel();
    _updateTimer?.cancel();

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('locations')
        .doc(user.uid)
        .delete();
  }

  Future<void> _updateLocationOnFirestore(Position position) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('locations')
        .doc(user.uid)
        .set({
      'uid': user.uid,
      'name': userDoc.data()?['name'] ?? 'Kullanıcı',
      'latitude': position.latitude,
      'longitude': position.longitude,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    setState(() => _currentPosition = position);
  }

  void _listenToUserLocations() {
    FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .collection('locations')
        .snapshots()
        .listen((snapshot) {
      final user = FirebaseAuth.instance.currentUser;
      setState(() {
        // Acil durum markerını koru
        final emergencyMarker = _markers['emergency'];
        _markers.clear();
        if (emergencyMarker != null) {
          _markers['emergency'] = emergencyMarker;
        }

        for (final doc in snapshot.docs) {
          final data = doc.data();
          if (!_channelMembers.contains(data['uid'])) continue;
          final isMe = data['uid'] == user?.uid;
          final isEmergencyUser = data['isEmergency'] == true;

          _markers[doc.id] = Marker(
            markerId: MarkerId(doc.id),
            position: LatLng(data['latitude'], data['longitude']),
            infoWindow: InfoWindow(
              title: isEmergencyUser
                  ? '🚨 ${data['name']}'
                  : isMe
                      ? '${data['name']} (Ben)'
                      : data['name'],
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              isEmergencyUser
                  ? BitmapDescriptor.hueOrange
                  : isMe
                      ? BitmapDescriptor.hueGreen
                      : BitmapDescriptor.hueRed,
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _updateTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor:
            _isEmergency ? const Color(0xFF1A0000) : const Color(0xFF0A0A0A),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          children: [
            Icon(
              _isEmergency ? Icons.warning : Icons.map,
              color: _isEmergency ? Colors.red : const Color(0xFF1DB954),
            ),
            const SizedBox(width: 8),
            Text(
              _isEmergency
                  ? 'ACİL DURUM HARİTASI'
                  : '${widget.channelName} Haritası',
              style: TextStyle(
                color: _isEmergency ? Colors.red : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Switch(
            value: _isSharingLocation,
            activeColor: const Color(0xFF1DB954),
            onChanged: (val) {
              if (val) {
                _startSharingLocation();
              } else {
                _stopSharingLocation();
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          _currentPosition == null
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF1DB954),
                  ),
                )
              : GoogleMap(
                  onMapCreated: (controller) => _mapController = controller,
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      _currentPosition!.latitude,
                      _currentPosition!.longitude,
                    ),
                    zoom: 14,
                  ),
                  markers: Set<Marker>.of(_markers.values),
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  mapType: MapType.normal,
                  style: _mapStyle,
                ),

          // Acil durum bandı
          if (_isEmergency)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.red.shade800,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.warning, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      '🚨 $_emergencyName ACİL DURUMDA!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Acil konuma git butonu
          if (_isEmergency && _emergencyLat != null)
            Positioned(
              bottom: 90,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    _mapController?.animateCamera(
                      CameraUpdate.newLatLngZoom(
                        LatLng(_emergencyLat!, _emergencyLng!),
                        16,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                  ),
                  icon: const Icon(Icons.location_on, color: Colors.white),
                  label: const Text(
                    'Acil Konuma Git',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

          if (_isSharingLocation)
            Positioned(
              top: _isEmergency ? 50 : 16,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1DB954),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on, color: Colors.white, size: 16),
                      SizedBox(width: 6),
                      Text(
                        'Konum paylaşılıyor',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getCurrentLocation,
        backgroundColor: const Color(0xFF1DB954),
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }
}

const String _mapStyle = '''
[
  {"elementType": "geometry", "stylers": [{"color": "#212121"}]},
  {"elementType": "labels.icon", "stylers": [{"visibility": "off"}]},
  {"elementType": "labels.text.fill", "stylers": [{"color": "#757575"}]},
  {"elementType": "labels.text.stroke", "stylers": [{"color": "#212121"}]},
  {"featureType": "road", "elementType": "geometry", "stylers": [{"color": "#373737"}]},
  {"featureType": "road.highway", "elementType": "geometry", "stylers": [{"color": "#3c3c3c"}]},
  {"featureType": "water", "elementType": "geometry", "stylers": [{"color": "#000000"}]},
  {"featureType": "poi", "elementType": "geometry", "stylers": [{"color": "#181818"}]}
]
''';
