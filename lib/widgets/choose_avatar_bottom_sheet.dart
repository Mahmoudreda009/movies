import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';

class ChooseAvatarBottomSheet extends StatefulWidget {
  final String selectedAvatar;
  ChooseAvatarBottomSheet({super.key, required this.selectedAvatar});

  @override
  State<ChooseAvatarBottomSheet> createState() =>
      _ChooseAvatarBottomSheetState();
}

class _ChooseAvatarBottomSheetState extends State<ChooseAvatarBottomSheet> {

  final List<String> gamerImages = [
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
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Container(
      padding: const EdgeInsets.all(20),

      height: isKeyboardOpen ? MediaQuery.of(context).size.height * 0.8 : null,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: gamerImages.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.95,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                bool isSelected =  widget.selectedAvatar == gamerImages[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pop(context, gamerImages[index]);
                  },
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: isSelected?AppColors.yellow.withOpacity(0.5):AppColors.grey,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.yellow),
                    ),
                    child: Image.asset(gamerImages[index], width: 100,height: 100,),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
