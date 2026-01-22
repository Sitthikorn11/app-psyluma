import 'package:flutter/material.dart';
import 'main.dart';
import '../login/login.dart';
import 'editprofile.dart';
import 'notification.dart';
import 'reminderTimer.dart';
import 'changepassword.dart ';
import 'termsandconditions.dart';
import 'contactus.dart';
import 'apprating.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            _buildSection(
              title: 'การตั้งค่า',
              items: [
                _buildListTile(
                  context,
                  Icons.person,
                  Colors.red,
                  'ข้อมูลส่วนตัว',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfilePage(),
                      ),
                    );
                  },
                ),
                _buildListTile(
                  context,
                  Icons.notifications,
                  Colors.orange,
                  'การแจ้งเตือน',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NotificationSettingsPage(),
                      ),
                    );
                  },
                ),
                _buildListTile(
                  context,
                  Icons.alarm,
                  Colors.yellow[700]!,
                  'ตั้งเวลาเตือนบันทึก',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ReminderTimerPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            _buildSection(
              title: 'ความเป็นส่วนตัว',
              items: [
                _buildListTile(
                  context,
                  Icons.lock,
                  const Color(0xFFB71C1C),
                  'รหัสผ่านและการรักษาความปลอดภัย',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChangePasswordPage(),
                      ),
                    );
                  },
                ),
                _buildListTile(
                  context,
                  Icons.description,
                  Colors.yellow[600]!,
                  'เงื่อนไขในการใช้งาน',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TermsAndConditionsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            _buildSection(
              title: 'ช่วยเหลือ',
              items: [
                _buildListTile(
                  context,
                  Icons.chat_bubble_outline,
                  Colors.orange,
                  'ติดต่อเรา',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ContactUsPage(),
                      ),
                    );
                  },
                ),
                _buildListTile(
                  context,
                  Icons.star_border,
                  Colors.yellow[700]!,
                  'ให้คะแนนแอป',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AppRatingPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildLogoutButton(context), // ส่ง context เข้าไปแก้ไข Error
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- Widgets ย่อย ---

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E99E6), Color(0xFFBC85D4)],
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    // กลับไปหน้าหลักและล้าง Stack
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MentalHealthHome(),
                      ),
                      (route) => false,
                    );
                  },
                ),
                const Text(
                  'โปรไฟล์',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'แก้ไข',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 50, color: Colors.purple),
          ),
          const SizedBox(height: 10),
          const Text(
            'คุณผู้ใช้',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const Text(
            'user@gmail.com',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> items}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15, top: 15),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildListTile(
  BuildContext context,
  IconData icon,
  Color color,
  String title, {
  VoidCallback? onTap, // เพิ่ม parameter แบบ optional ตรงนี้
}) {
  return ListTile(
    leading: Icon(icon, color: color),
    title: Text(title, style: const TextStyle(fontSize: 14)),
    trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    onTap: onTap ?? () {
      // ถ้าไม่ได้ส่ง onTap มา ให้ทำคำสั่ง default นี้แทน
      debugPrint('Tapped on $title');
    },
  );
}

  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFD5D5),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginPage(),
            ), // ตรวจสอบว่ามี const นำหน้าถ้าคลาสเป็น constant
            (route) => false,
          );
        },
        child: const Text(
          'ออกจากระบบ',
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
