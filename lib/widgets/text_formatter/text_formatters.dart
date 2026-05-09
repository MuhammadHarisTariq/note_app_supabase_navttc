import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';
import 'package:notes_taking_app/widgets/buttons/tool_btn.dart';

class FormattingToolbar extends StatefulWidget {
  final ValueChanged<DateTime?>? onDateSelected;

  const FormattingToolbar({super.key, this.onDateSelected});
  @override
  State<FormattingToolbar> createState() => _FormattingToolbarState();
}

class _FormattingToolbarState extends State<FormattingToolbar> {
  DateTime? selectedDate;

  Future<void> datePicker() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    print(date);

    if (date != null) {
      setState(() {
        selectedDate = date;
      });

      widget.onDateSelected?.call(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tools = [
      (Icons.format_bold, 'Bold'),
      (Icons.format_italic, 'Italic'),
      (Icons.format_underlined, 'Underline'),
      null, // divider
      // (Icons.title, 'H1'),
      (Icons.format_size, 'H2'),
      null, // divider
      (Icons.format_list_bulleted, 'Bullets'),
      (Icons.format_list_numbered, 'Numbered'),
      // (Icons.format_quote, 'Quote'),
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF2C3037).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 12),
        ],
      ),
      child: Row(
        children: [
          ...tools.map((t) {
            if (t == null) {
              return Container(
                width: 1,
                height: 20,
                color: AppColor.kSurfaceVariant,
                margin: const EdgeInsets.symmetric(horizontal: 4),
              );
            }
            return ToolBtn(icon: t.$1, tooltip: t.$2);
          }),
          const Spacer(),
          // ToolBtn(icon: Icons.image_outlined, tooltip: 'Image'),
          // ToolBtn(icon: Icons.link, tooltip: 'Link'),
          ToolBtn(
            icon: Icons.calendar_today,
            tooltip: 'Calender',
            onPress: () => datePicker(),
          ),

          if (selectedDate != null)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Chip(
                label: Text(
                  selectedDate!.toString().split(' ')[0],
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
