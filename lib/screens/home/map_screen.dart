import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/place/place_bloc.dart';
import '../../constants/app_colors.dart';
import '../../models/hiking_place_model.dart';

class MapScreen extends StatefulWidget {
  final String? placeId;
  final bool embedded;

  const MapScreen({super.key, this.placeId, this.embedded = false});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  LatLng _currentLocation = const LatLng(37.773972, -122.431297);

  @override
  void initState() {
    super.initState();
    _loadCurrentLocation();
  }

  Future<void> _loadCurrentLocation() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
    });
    if (_controller.isCompleted) {
      final controller = await _controller.future;
      controller.animateCamera(CameraUpdate.newLatLng(_currentLocation));
    }
  }

  @override
  Widget build(BuildContext context) {
    final mapBody = BlocBuilder<PlaceBloc, PlaceState>(
      builder: (context, state) {
        final markers = _buildMarkers(state.places);
        return GoogleMap(
          initialCameraPosition: CameraPosition(
            target: _currentLocation,
            zoom: 12,
          ),
          onMapCreated: (controller) {
            if (!_controller.isCompleted) {
              _controller.complete(controller);
            }
          },
          markers: markers,
          myLocationEnabled: true,
          zoomControlsEnabled: false,
        );
      },
    );

    if (widget.embedded) {
      return Stack(
        children: [
          Positioned.fill(child: mapBody),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              backgroundColor: AppColors.primary,
              onPressed: _loadCurrentLocation,
              child: const Icon(Icons.my_location),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(title: const Text('Trail Map')),
      body: mapBody,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: _loadCurrentLocation,
        child: const Icon(Icons.my_location),
      ),
    );
  }

  Set<Marker> _buildMarkers(List<HikingPlaceModel> places) {
    return places.map((place) {
      return Marker(
        markerId: MarkerId(place.id),
        position: LatLng(place.latitude, place.longitude),
        infoWindow: InfoWindow(title: place.name, snippet: place.category),
      );
    }).toSet();
  }
}
