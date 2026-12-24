import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TextformfieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String? Function(String? value)? validator;
  final bool sufixIcon;
  final bool show;
  final bool readOnly;
  final TextInputType type;

 const new({
    super.key,
    required this.controller,
    this.validator,
    required this.label,
    required this.hint,
    this.sufixIcon = false,
    this.show = true,
    this.readOnly = false, this.type = TextInputType.text
  });

  @override
  State<TextformfieldWidget> createState() => _TextformfieldWidgetState();
}

class _TextformfieldWidgetState extends State<TextformfieldWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(width: 9,),
            Text(widget.label),
          ],
        ),
        SizedBox(height: 6),
        TextFormField(
          keyboardType: widget.type, 
          readOnly: widget.readOnly,
          controller: widget.controller,
          obscureText: !widget.show,
          obscuringCharacter: '*',
          autovalidateMode: AutovalidateMode.onUserInteractionIfError,
          decoration: InputDecoration(
            suffixIcon: widget.sufixIcon
                ? IconButton(
                    onPressed: () {
                      
                        context.read<AuthenticationProvider>().chnageEye();
                    
                    },
                    icon: widget.show
                        ? Icon(Icons.visibility)
                        : Icon(Icons.visibility_off),
                  )
                : null,
        
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.0),
              borderSide: BorderSide.none,
            ), 
            // enabledBorder: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(30),
            //   borderSide: BorderSide(color: Colors.black),
            // ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.blue.shade300, width: 0.2),
            ),
            filled: true,
            //enabled: false,
        
            // fillColor: Colors.white,
            // label: Text(widget.label),
            hint: Text(widget.hint),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
