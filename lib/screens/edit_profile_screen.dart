import 'package:flutter/material.dart';
import 'package:movies/helpers/firebase_user.dart';
import 'package:movies/models/user_dm.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/app_text_field.dart';
import 'package:movies/widgets/choose_avatar_bottom_sheet.dart';
import 'package:movies/widgets/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  static const String routeName = 'edit_profile';
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  int selectedAvatarIndex = 0;

  final List<String> avatars = [
    AppAssets.gamer1,
    AppAssets.gamer2,
    AppAssets.gamer3,
    AppAssets.gamer4,
    AppAssets.gamer5,
    AppAssets.gamer6,
    AppAssets.gamer7,
    AppAssets.gamer8,
    AppAssets.gamer9,
  ];

  @override
  void initState() {
    super.initState();
    var user = UserDM.currentUser;
    nameController = TextEditingController(text: user?.name ?? "");
    phoneController = TextEditingController(text: user?.phoneNumber ?? "");

    if (user?.image != null) {
      selectedAvatarIndex = avatars.indexOf(user!.image!);
      if (selectedAvatarIndex == -1) selectedAvatarIndex = 0;
    }
  }

  void updateProfile() async {
    UserDM? user = UserDM.currentUser;

    if (user != null) {
      user.name = nameController.text;
      user.phoneNumber = phoneController.text;
      user.image = avatars[selectedAvatarIndex];

      await FirebaseUserUtils.updateUser(user);

      UserDM? updatedUser = await FirebaseUserUtils.readUser(user.id);

      if (updatedUser != null) {
        UserDM.currentUser = updatedUser;
      }

      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile Updated Successfully!")),
        );
      }
    }
  }

  void deleteAccount() async {
    UserDM? user = UserDM.currentUser;
    if (user != null) {
      await FirebaseUserUtils.deleteUser(user.id);
      if (mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121312),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_backspace, color: Color(0xFFFFBB3B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Pick Avatar", style: AppTextStyles.yellow20SemiBold),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () async {
                      String? selectedAvatar = await showModalBottomSheet(
                        context: context,
                        backgroundColor: AppColors.grey,
                        builder: (context) => ChooseAvatarBottomSheet(
                          selectedAvatar: avatars[selectedAvatarIndex],
                        ),
                      );

                      if (selectedAvatar != null) {
                        setState(() {
                          selectedAvatarIndex = avatars.indexOf(selectedAvatar);
                        });
                      }
                    },
                    child: CircleAvatar(
                      radius: 65,
                      backgroundImage: AssetImage(avatars[selectedAvatarIndex]),
                    ),
                  ),
                  const SizedBox(height: 40),

                  AppTextField(
                    controller: nameController,
                    prefixIcon: Icon(Icons.person, color: AppColors.white),
                    hint: "Name",
                  ),
                  const SizedBox(height: 16),

                  AppTextField(
                    controller: phoneController,
                    prefixIcon: Icon(Icons.phone, color: AppColors.white),
                    hint: "Phone Number",
                  ),
                  const SizedBox(height: 16),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Reset Password",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                CustomButton(
                  onPress: () => _showDeleteDialog(),
                  text: 'Delete Account',
                  backGroundColor: AppColors.red,
                  textColor: AppColors.white,
                ),
                SizedBox(height: 16),
                CustomButton(
                  onPress: updateProfile,
                  text: "Update Data",
                  textColor: AppColors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Account?"),
        content: const Text("This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: deleteAccount,
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
