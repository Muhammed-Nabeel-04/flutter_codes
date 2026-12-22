import 'package:material_ui/material_ui.dart';
import 'package:segmented_button_slide/segmented_button_slide.dart';

class CustomSegmentedButtonWidget extends StatelessWidget {
  final int selectedOption;
  final void Function(int) onChange;
  const new({super.key, required this.selectedOption, required this.onChange });

  @override
  Widget build(BuildContext context) {
    return SegmentedButtonSlide(
                    selectedEntry: selectedOption,
                    onChange: onChange,
                    entries: const [
                      SegmentedButtonSlideEntry(label: "Student"),
                      SegmentedButtonSlideEntry(label: "Parent"),
                      SegmentedButtonSlideEntry(label: "Teacher"),
                    ],
                    colors: SegmentedButtonSlideColors(
                      barColor: const Color(0xFFD1D8D4),
                      backgroundSelectedColor: Theme.of(context)
                          .colorScheme
                          .secondary,
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    height: 48,
          
                    // padding: const EdgeInsets.all(16),
                    borderRadius: BorderRadius.circular(30),
                    selectedTextStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    unselectedTextStyle: const TextStyle(
                      // fontWeight: FontWeight.bold,
                      color: Color(0xFF616161),
                    ),
                  );
  }
}