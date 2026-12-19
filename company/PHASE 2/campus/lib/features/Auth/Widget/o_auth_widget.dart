import 'package:material_ui/material_ui.dart';

class OauthWidget extends StatelessWidget {
  final String? image;
  final String text;
  final void Function()? onPressed;
  // final VoidCallback on
  const new({
    super.key,
    required this.image,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(30),
      ),
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          
          elevation: 0,
          // backgroundColor: Colors.white,
        ),
        onPressed: image == null ? null : onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            image == null
                ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 3,))
                : Image.asset('assets/logo/$image', width: 25, height: 25),

            SizedBox(width: 10),
            Text(
              'Login with $text',
              style: TextStyle(fontSize: 18, 
              // fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}
