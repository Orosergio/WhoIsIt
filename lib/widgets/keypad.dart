import 'package:flutter/material.dart';
import '../models/relative.dart';

class Keypad extends StatelessWidget {
  final Function(RelativeInput) onRelativePressed;
  final VoidCallback onEqualPressed;

  const Keypad({
    super.key,
    required this.onRelativePressed,
    required this.onEqualPressed,
  });

  final List<RelativeInput> _buttons = const [
    RelativeInput(id: 'baba', label: 'Father'),
    RelativeInput(id: 'mama', label: 'Mother'),
    RelativeInput(id: 'husband', label: 'Husband'),
    
    RelativeInput(id: 'gege', label: 'Older Bro'),
    RelativeInput(id: 'jiejie', label: 'Older Sis'),
    RelativeInput(id: 'wife', label: 'Wife'),
    
    RelativeInput(id: 'didi', label: 'Younger Bro'),
    RelativeInput(id: 'meimei', label: 'Younger Sis'),
    RelativeInput(id: 'son', label: 'Son'),
    
    RelativeInput(id: 'daughter', label: 'Daughter'),
    // Placeholders or empty for layout if needed, but 12 fits 4x3?
    // 10 buttons so far.
    // Let's add 2 more or rearrange.
    // Spec said 4x3 grid.
    // 1. Father 2. Mother 3. Older Bro 4. Older Sis
    // 5. Younger Bro 6. Younger Sis 7. Husband 8. Wife
    // 9. Son 10. Daughter.
    // That's 10.
    // We can add "Equal" as a big button or part of the grid.
    // Let's fit them nicely.
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF2F2F7), // iOS Light Grey background
      padding: const EdgeInsets.all(16.0),
      child: GridView.count(
        crossAxisCount: 3, // 3 columns
        childAspectRatio: 1.3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
            _buildButton(context, 'Father', 'baba'),
            _buildButton(context, 'Mother', 'mama'),
            _buildButton(context, 'Husband', 'husband'),
            
            _buildButton(context, 'Older Bro', 'gege'),
            _buildButton(context, 'Older Sis', 'jiejie'),
             _buildButton(context, 'Wife', 'wife'),
            
            _buildButton(context, 'Younger Bro', 'didi'),
            _buildButton(context, 'Younger Sis', 'meimei'),
             _buildButton(context, 'Son', 'son'),

             _buildButton(context, 'Daughter', 'daughter'),
             Container(), // Empty slot
             
             // Equal Button
            GestureDetector(
                onTap: onEqualPressed,
                child: Container(
                decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(30), // Pill/Circle
                    boxShadow: [
                    BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                    )
                    ]
                ),
                alignment: Alignment.center,
                child: const Text(
                    '=',
                    style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    ),
                ),
                ),
            ),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, String id) {
    return GestureDetector(
      onTap: () => onRelativePressed(RelativeInput(id: id, label: label)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ]
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
