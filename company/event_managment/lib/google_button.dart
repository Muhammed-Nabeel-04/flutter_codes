import 'package:material_ui/material_ui.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isloading ;
  const new({super.key,
  this.onPressed,
  required this.isloading
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(backgroundColor: Colors.blue),
        onPressed: onPressed,

        icon: isloading ? CircularProgressIndicator() : Icon( Icons.g_mobiledata, color: Colors.black, size: 35,),
        label: Text('Continue with google', style: TextStyle(color: Colors.black, fontSize: 20),),
      ),
    );
  }
}
