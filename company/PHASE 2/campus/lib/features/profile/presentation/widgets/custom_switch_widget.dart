import 'package:material_ui/material_ui.dart';

class CustomSwitchWidget extends StatelessWidget {
  final void Function(bool value)? onChanged;
  final bool value;
  const new({super.key, required this.onChanged, required this.value});

  @override
  Widget build(BuildContext context) {
    return Switch(
      inactiveThumbColor: Theme.of(context).colorScheme.secondary,
      activeThumbColor: Colors.white,
      activeTrackColor: Theme.of(context).colorScheme.secondary,
      value: value,
      onChanged: onChanged,
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      // WidgetStateProperty.all(
      //   Theme.of(context).colorScheme.secondary,
      // ),
    );
  }
}
