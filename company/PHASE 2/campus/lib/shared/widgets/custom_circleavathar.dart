import 'dart:io';

import 'package:campus/features/Auth/presentation/controllers/Providers/authentication_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/profile/presentation/controllers/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/presentation/widgets/custom_list_tile_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CustomCircleavathar extends StatelessWidget {
  final bool onClick;
  final String calling;
  final bool small;
  const new({
    super.key,
    required this.onClick,
    required this.calling,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final authenticationProviderWatch = context.watch<AuthenticationProvider>();
    final authenticationProviderRead = context.read<AuthenticationProvider>();

    final profileProviderWatch = context.watch<ProfileFillScreenProvider>();
    final profileProviderRead = context.read<ProfileFillScreenProvider>();

    final homeProviderWatch = context.watch<HomeScreenProvider>();

    return GestureDetector(
      onTap: () => onClick
          ? showModalBottomSheet(
              showDragHandle: true,
              context: context,
              builder: (context) {
                return SizedBox(
                  // decoration: BoxDecoration(color: Colors.grey),
                  height:
                      (profileProviderRead.imagePicked ||
                          authenticationProviderRead.imagePicked)
                      ? 300
                      : 230,
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        const Text(
                          'Profile Picture',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 30),
                        CustomListTileWidget(
                          onTap: () {
                            (calling == 'profile')
                                ? profileProviderRead.selfieImagePicker()
                                : (calling == 'auth')
                                ? authenticationProviderRead.selfieImagePicker()
                                : null;
                          },
                          title: 'Camera',
                          icon: Icons.camera,
                        ),
                        const SizedBox(height: 10),
                        CustomListTileWidget(
                          onTap: () {
                            (calling == 'profile')
                                ? profileProviderRead.imagePicker()
                                : (calling == 'auth')
                                ? authenticationProviderRead.imagePicker()
                                : null;
                          },
                          title: 'Gallery',
                          icon: Icons.image,
                        ),
                        const SizedBox(height: 10),

                        if (profileProviderRead.imagePicked ||
                            authenticationProviderRead.imagePicked)
                          CustomListTileWidget(
                            onTap: () {
                              (calling == 'profile')
                                  ? profileProviderRead.clearProfileImage()
                                  : (calling == 'auth')
                                  ? authenticationProviderRead
                                        .clearProfileImage()
                                  : null;
                            },
                            title: 'Delete',
                            icon: Icons.delete,
                          ),
                      ],
                    ),
                  ),
                );
              },
            )
          : null,
      child: Stack(
        // alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade300,
            radius: small ? 33 : 67,
            backgroundImage:
                (calling == 'home' && homeProviderWatch.userData?.image != null)
                ? FileImage(File(homeProviderWatch.userData!.image!))
                : (calling == 'auth' &&
                      authenticationProviderWatch.imagePicked &&
                      authenticationProviderWatch.imagePath != null)
                ? FileImage(authenticationProviderWatch.imagePath!)
                : (calling == 'profile' &&
                      profileProviderWatch.imagePicked &&
                      profileProviderWatch.imagePath != null)
                ? FileImage(profileProviderWatch.imagePath!)
                : null,

            child:
                (calling == 'home' &&
                        homeProviderWatch.userData?.image == null) ||
                    (calling == 'auth' &&
                        !authenticationProviderWatch.imagePicked) ||
                    (calling == 'profile' && !profileProviderWatch.imagePicked)
                ? Icon(Icons.person_outlined, size: small ? 32 : 55)
                : null,
          ),

          // Positioned( bottom: 5, right: 5,child: Icon(Icons.edit),)
          if (onClick) ...[
            const Positioned(
              bottom: 5,
              right: 5,
              child: CircleAvatar(
                radius: 17,
                backgroundColor: Colors.white70,
                child: Icon(Icons.edit, size: 20),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
