import 'package:flutter/material.dart';
import '../models/relative.dart';

class ControlBar extends StatelessWidget {
  final Gender selectedGender;
  final ValueChanged<Gender> onGenderChanged;
  final VoidCallback onClear;
  final VoidCallback onBackspace;

  const ControlBar({
    super.key,
    required this.selectedGender,
    required this.onGenderChanged,
    required this.onClear,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Gender Switch
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                _buildGenderButton(context, Gender.male, '👨 Male'),
                _buildGenderButton(context, Gender.female, '👩 Female'),
              ],
            ),
          ),
          
          // Delete Actions
          Row(
            children: [
               IconButton(
                onPressed: onBackspace,
                icon: const Icon(Icons.backspace_outlined, color: Colors.black54),
                tooltip: 'Backspace',
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: onClear,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
                child: const Text('AC', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildGenderButton(BuildContext context, Gender gender, String label) {
    final bool isSelected = gender == selectedGender;
    return GestureDetector(
      onTap: () => onGenderChanged(gender),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.black54,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
