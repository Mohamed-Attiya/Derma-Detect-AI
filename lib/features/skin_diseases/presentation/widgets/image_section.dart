import 'dart:io';
import 'package:flutter/material.dart';

import 'package:skin_disease_detect/features/skin_diseases/presentation/cubit/skin_state.dart';
class ImageSection extends StatelessWidget
{
  final File? selectedImage;
  final SkinState state;
  const ImageSection({
    super.key,
    required this.selectedImage,
    required this.state,
  });
  @override
  Widget build(BuildContext context)
  {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: double.infinity,
        height: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: _buildImageContent(),
      ),
    );
  }
  Widget _buildImageContent()
  {
    if (selectedImage != null)
    {
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              selectedImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          if (state is SkinLoading)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.black54,
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      );
    } else
    {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.photo_camera_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            "No Image Selected",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      );
    }
  }
}