// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/place/place_bloc.dart';
import '../../config/graphql_service.dart';
import '../../constants/app_colors.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();
  final _difficultyController = TextEditingController();
  final _durationController = TextEditingController();
  final _distanceController = TextEditingController();
  final _elevationController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();
  final _imagesController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _difficultyController.dispose();
    _durationController.dispose();
    _distanceController.dispose();
    _elevationController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _imagesController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final input = {
        'name': _nameController.text,
        'description': _descriptionController.text,
        'category': _categoryController.text,
        'difficulty': _difficultyController.text,
        'duration': int.parse(_durationController.text),
        'distance': double.parse(_distanceController.text),
        'elevation': int.parse(_elevationController.text),
        'latitude': double.parse(_latitudeController.text),
        'longitude': double.parse(_longitudeController.text),
        'images': _imagesController.text
            .split(',')
            .map((e) => e.trim())
            .toList(),
      };

      final result = await GraphQLService.addPlace(input);

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      // Refresh places
      context.read<PlaceBloc>().add(const PlaceRequested());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Place added successfully!')),
      );

      _clearForm();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _clearForm() {
    _nameController.clear();
    _descriptionController.clear();
    _categoryController.clear();
    _difficultyController.clear();
    _durationController.clear();
    _distanceController.clear();
    _elevationController.clear();
    _latitudeController.clear();
    _longitudeController.clear();
    _imagesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Add New Place')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextField(_nameController, 'Name', 'Enter place name'),
                const SizedBox(height: 16),
                _buildTextField(
                  _descriptionController,
                  'Description',
                  'Enter description',
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _categoryController,
                  'Category',
                  'e.g., hike, trek',
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _difficultyController,
                  'Difficulty',
                  'e.g., easy, medium, hard',
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _durationController,
                  'Duration (hours)',
                  'Enter duration in hours',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _distanceController,
                  'Distance (km)',
                  'Enter distance in km',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _elevationController,
                  'Elevation (m)',
                  'Enter elevation in meters',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _latitudeController,
                  'Latitude',
                  'Enter latitude',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _longitudeController,
                  'Longitude',
                  'Enter longitude',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  _imagesController,
                  'Images (comma separated URLs)',
                  'Enter image URLs separated by commas',
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Add Place',
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String hint, {
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label.toLowerCase()';
        }
        return null;
      },
    );
  }
}
