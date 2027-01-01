import 'package:campus/shared/widgets/custom_back_button_widget.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final List<Widget>? actions;
  final String title;
  final bool leading;
  const new({super.key, this.actions, this.title = '', this.leading = false});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: leading
          ? Padding(
              padding: const EdgeInsets.only(top: 5),
              child: CustomeBackButtonWidget(),
            )
          : null,
      toolbarHeight: 40,
      backgroundColor: Theme.of(context).colorScheme.surface,
      scrolledUnderElevation: 0,

      title: Padding(
        padding: const EdgeInsets.only(top: 10, left: 8),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
      ),
      // flexibleSpace: const CustomAppBarWidget(),

      centerTitle: false,
      actions: actions,
    );

    //  Container(
    //   decoration: BoxDecoration(
    //     borderRadius: const BorderRadiusGeometry.only(
    //       bottomLeft: Radius.circular(0),
    //       bottomRight: Radius.circular(0),
    //     ),
    //     gradient: LinearGradient(
    //       begin: Alignment.topLeft,
    //       end: Alignment.bottomRight,
    //       colors: [Colors.teal, Theme.of(context).colorScheme.secondary],
    //     ),
    //   ),
    // );
  }

  @override
  Size get preferredSize => const Size.fromHeight(45);
}
