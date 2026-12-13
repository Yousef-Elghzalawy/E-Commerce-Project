import 'package:finalproject/view_model/profile/profile_view_model.dart';
import 'package:finalproject/view/screens/auth/login_screen.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileViewModel viewModel;
  @override
  void initState() { super.initState(); viewModel = ProfileViewModel(); }
  @override
  void dispose() { viewModel.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: viewModel,
    builder: (context, _) {
      final pageColor = viewModel.isDarkTheme ? AppColors.backgroundColor : const Color(0xFFF9F8FC);
      final textColor = viewModel.isDarkTheme ? Colors.white : Colors.black87;
      return Scaffold(
        backgroundColor: pageColor,
        appBar: AppBar(backgroundColor: pageColor, elevation: 0, centerTitle: true, title: Text('My Profile', style: TextStyle(color: textColor, fontWeight: FontWeight.bold))),
        body: SafeArea(child: viewModel.isLoggedIn ? ListView(padding: const EdgeInsets.all(20), children: [
          Row(children: [CircleAvatar(radius: 36, backgroundColor: const Color(0xFFE8E5F4), backgroundImage: viewModel.user.imageUrl?.isNotEmpty == true ? NetworkImage(viewModel.user.imageUrl!) : null, child: viewModel.user.imageUrl?.isNotEmpty == true ? null : const Icon(Icons.person, size: 42, color: Color(0xFF77758A))), const SizedBox(width: 16), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(viewModel.user.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)), const SizedBox(height: 5), Text(viewModel.user.email, style: const TextStyle(fontSize: 13, color: Colors.grey))]))]),
          const SizedBox(height: 28), _sectionTitle('My Orders', textColor), const SizedBox(height: 12),
          _menuCard([_menuItem(Icons.inventory_2_outlined, 'Orders'), const Divider(height: 1, indent: 58), _menuItem(Icons.favorite_border, 'Wishlist')]),
          const SizedBox(height: 26), _sectionTitle('Settings', textColor), const SizedBox(height: 12),
          _menuCard([SwitchListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16), secondary: const Icon(Icons.palette_outlined, color: AppColors.redColor), title: const Text('Change Theme', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)), value: viewModel.isDarkTheme, onChanged: viewModel.toggleTheme, activeThumbColor: AppColors.redColor), const Divider(height: 1, indent: 58), ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16), leading: const Icon(Icons.language, color: AppColors.redColor), title: const Text('Change Language', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Text(viewModel.language, style: const TextStyle(color: Colors.grey)), const SizedBox(width: 8), const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey)]), onTap: viewModel.toggleLanguage)]),
          const SizedBox(height: 28), SizedBox(height: 52, child: OutlinedButton.icon(onPressed: () { viewModel.logout(); Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false); }, icon: const Icon(Icons.logout, color: AppColors.redColor), label: const Text('Logout', style: TextStyle(color: AppColors.redColor, fontWeight: FontWeight.bold, fontSize: 16)), style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.redColor, width: 1.3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))))),
        ]) : const Center(child: Text('You are logged out', style: TextStyle(color: Colors.grey, fontSize: 19, fontWeight: FontWeight.bold)))),
      );
    },
  );

  Widget _sectionTitle(String title, Color color) => Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: color));
  Widget _menuCard(List<Widget> children) => Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEDEBF2))), child: Column(children: children));
  Widget _menuItem(IconData icon, String title) => ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16), leading: Icon(icon, color: AppColors.redColor), title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)), trailing: const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey));
}
