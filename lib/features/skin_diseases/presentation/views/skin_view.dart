import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skin_disease_detect/core/di/injection.dart';
import 'package:skin_disease_detect/features/history/data/cubit/history_cubit.dart';
import 'package:skin_disease_detect/features/history/presentation/views/history_view.dart';
import 'package:skin_disease_detect/features/skin_diseases/presentation/cubit/skin_cubit.dart';
import 'package:skin_disease_detect/features/skin_diseases/presentation/cubit/skin_state.dart';
import '../widgets/image_section.dart';
import '../widgets/result_section.dart';

class SkinView extends StatefulWidget {
  final String userId;
  const SkinView({super.key, required this.userId});

  @override
  State<SkinView> createState() => _SkinViewState();
}

class _SkinViewState extends State<SkinView> {
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SkinCubit>(),
      child: BlocConsumer<SkinCubit, SkinState>(
        listener: (context, state) {
          if (state is SkinError) {
            _showErrorDialog(context, state.error);
          } else if (state is SkinSuccess) {
             // Save to history
             context.read<HistoryCubit>().saveAnalysisResult(
                imageFile: _selectedImage!,
                diseaseName: state.result.name,
                confidence: state.result.confidence,
                userId: widget.userId,
             );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: const Text(
                "Skin Disease Detection",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              surfaceTintColor: Colors.white,
              shadowColor: Colors.transparent,
              iconTheme: const IconThemeData(color: Colors.black),
              actions: [
                IconButton(
                  icon: const Icon(Icons.history),
                  onPressed: () {
                    _navigateToHistory(context);
                  },
                  tooltip: "View History",
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ImageSection(
                    selectedImage: _selectedImage,
                    state: state,
                  ),
                  const SizedBox(height: 24),
                  _buildImageSelectionButtons(context),
                  const SizedBox(height: 24),
                  ResultSection(
                    state: state,
                    // These callbacks are now using data from the entity in the state
                    getDiseaseAdvice: (name) => state is SkinSuccess ? state.result.treatment : '',
                    getDiseaseDescription: (name) => state is SkinSuccess ? state.result.description : '',
                    onViewHistory: () => _navigateToHistory(context),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageSelectionButtons(BuildContext context) {
    return BlocBuilder<SkinCubit, SkinState>(
      builder: (context, state) {
        return Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.photo_library, color: Colors.white),
                label: const Text("Gallery", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _pickImage(context, ImageSource.gallery),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt, color: Colors.white),
                label: const Text("Camera", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _pickImage(context, ImageSource.camera),
              ),
            ),
          ],
        );
      }
    );
  }

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
        
        final skinCubit = context.read<SkinCubit>();
        skinCubit.reset();
        skinCubit.predict(_selectedImage!);
      }
    } catch (e) {
      _showErrorDialog(context, "Image selection error: $e");
    }
  }

  void _navigateToHistory(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(userId: widget.userId),
      ),
    );
  }

  void _showErrorDialog(BuildContext context, String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Error"),
        content: Text(error),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
