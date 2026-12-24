import 'package:material_ui/material_ui.dart';

class CustomDividerWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.4,
                          child: Divider(height: 40),
                        ),
                        Text('   Or   '),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.4,
                          child: Divider(height: 40),
                        ),
                      ],
                    );
  }
}