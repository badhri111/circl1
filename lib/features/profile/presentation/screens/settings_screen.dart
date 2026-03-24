import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Appearance'),
          _buildSettingTile(Icons.palette_outlined, 'Theme', 'System', () {}),
          
          _buildSectionHeader('Notifications'),
          _buildSwitchTile(Icons.notifications_outlined, 'Push Notifications', true, (val) {}),
          _buildSwitchTile(Icons.email_outlined, 'Email Notifications', false, (val) {}),
          
          _buildSectionHeader('Privacy'),
          _buildSettingTile(Icons.visibility_outlined, 'Profile Visibility', 'Public', () {}),
          _buildSettingTile(Icons.message_outlined, 'Allow Messages', 'Everyone', () {}),
          _buildSwitchTile(Icons.location_on_outlined, 'Share Location', true, (val) {}),
          
          _buildSectionHeader('Account'),
          _buildSettingTile(Icons.email_outlined, 'Change Email', '', () {}),
          _buildSettingTile(Icons.lock_outline, 'Change Password', '', () {}),
          _buildSettingTile(Icons.block_outlined, 'Blocked Users', '', () {}),
          _buildSettingTile(Icons.download_outlined, 'Download Data', '', () {}),
          _buildSettingTile(Icons.delete_forever_outlined, 'Delete Account', '', () {}, color: Colors.red),
          
          _buildSectionHeader('About'),
          ListTile(
            title: const Text('Version'),
            trailing: const Text('1.0.0', style: TextStyle(color: Colors.grey)),
          ),
          _buildSettingTile(Icons.description_outlined, 'Terms of Service', '', () {}),
          _buildSettingTile(Icons.privacy_tip_outlined, 'Privacy Policy', '', () {}),
          _buildSettingTile(Icons.info_outline, 'Licenses', '', () {}),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryBlue,
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String value, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black87),
      title: Text(title, style: TextStyle(color: color ?? Colors.black87)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value.isNotEmpty)
            Text(value, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(IconData icon, String title, bool value, Function(bool) onChanged) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.primaryBlue,
      ),
    );
  }
}
