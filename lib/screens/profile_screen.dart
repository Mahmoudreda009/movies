import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies/helpers/firebase_user.dart';
import 'package:movies/models/user_dm.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_routes.dart';
import 'package:movies/ui/utils/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String uid = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: FutureBuilder<UserDM?>(
          future: FirebaseUserUtils.readUser(uid),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFFFFBB3B)));
            }
            if (snapshot.hasError || snapshot.data == null) {
              return Center(child: Text("Error loading profile", style: AppTextStyles.white20Regular));
            }

            UserDM user = snapshot.data!;
            UserDM.currentUser = user;

            return DefaultTabController(
              length: 2,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      color: const Color(0xFF212121),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 45,
                                      backgroundColor: Colors.grey.shade800,
                                      backgroundImage: user.image != null && user.image!.isNotEmpty
                                          ? AssetImage(user.image!) as ImageProvider
                                          : const NetworkImage('https://via.placeholder.com/150'),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(user.name, style: AppTextStyles.white24Bold),
                                  ],
                                ),
                                _buildStatColumn("0", "Wish List"),
                                _buildStatColumn("${user.history.length}", "History"),
                              ],
                            ),
                          ),
                          const SizedBox(height: 25),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.yellow,
                                      foregroundColor: AppColors.black,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    onPressed: () => Navigator.push(context, AppRoutes.editProfile),
                                    child: Text("Edit Profile", style: AppTextStyles.black20SemiBold),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  flex: 1,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.red,
                                      foregroundColor: AppColors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    onPressed: () => FirebaseAuth.instance.signOut(),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("Exit", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                        SizedBox(width: 5),
                                        Icon(Icons.exit_to_app, size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          TabBar(
                            indicatorColor: AppColors.yellow,
                            indicatorWeight: 3,
                            dividerColor: Colors.transparent,
                            labelColor: AppColors.yellow,
                            unselectedLabelColor: AppColors.white,
                            tabs: const [
                              Tab(icon: Icon(Icons.list), text: "Watch List"),
                              Tab(icon: Icon(Icons.folder), text: "History"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 500,
                      child: TabBarView(
                        children: [
                          _buildEmptyState(),
                          user.history.isEmpty ? _buildEmptyState() : _buildHistoryGrid(user.history),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Image.asset(AppAssets.empty, width: 130, height: 130)],
      ),
    );
  }

  Widget _buildHistoryGrid(List<Map<String, dynamic>> history) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: history.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.7,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        var movie = history[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Image.network(movie['image'] ?? "", fit: BoxFit.cover, height: double.infinity, width: double.infinity),
              Positioned(
                top: 5,
                left: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.7), borderRadius: BorderRadius.circular(4)),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.yellow, size: 12),
                      const SizedBox(width: 2),
                      Text("${movie['rating']}", style: const TextStyle(color: Colors.white, fontSize: 10)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}