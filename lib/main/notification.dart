import 'package:flutter/material.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  // สร้างตัวแปรเก็บสถานะเปิด-ปิดของแต่ละข้อ
  bool _allNotifications = true;
  bool _dailyReminder = true;
  bool _assessmentReminder = true;
  bool _newFeatures = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF), // พื้นหลังม่วงอ่อนสุด
      body: Column(
        children: [
          _buildHeader(context),
          _buildNotificationCard(),
        ],
      ),
    );
  }

  // ส่วนหัว Gradient พร้อมปุ่มย้อนกลับ
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 40, left: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E99E6), Color(0xFFBC85D4)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'การแจ้งเตือน',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'จัดการการแจ้งเตือนทั้งหมด',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // การ์ดสีขาวที่บรรจุรายการ Switch
  Widget _buildNotificationCard() {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildSwitchTile(
              title: 'การแจ้งเตือนทั้งหมด',
              subtitle: 'เปิด/ปิดการแจ้งเตือนทั้งหมด',
              value: _allNotifications,
              onChanged: (val) {
                setState(() {
                  _allNotifications = val;
                  // ถ้าปิดอันใหญ่ ให้ปิดอันย่อยทั้งหมด (Optional)
                  if (!val) {
                    _dailyReminder = false;
                    _assessmentReminder = false;
                    _newFeatures = false;
                  }
                });
              },
            ),
            _buildSwitchTile(
              title: 'เตือนบันทึกประจำวัน',
              subtitle: 'รับการแจ้งเตือนให้บันทึกอารมณ์',
              value: _dailyReminder,
              onChanged: (val) => setState(() => _dailyReminder = val),
            ),
            _buildSwitchTile(
              title: 'เตือนแบบประเมิน',
              subtitle: 'รับการแจ้งเตือนทำแบบประเมิน',
              value: _assessmentReminder,
              onChanged: (val) => setState(() => _assessmentReminder = val),
            ),
            _buildSwitchTile(
              title: 'อัพเดทฟีเจอร์ใหม่',
              subtitle: 'รับข่าวสารฟีเจอร์ใหม่ๆ',
              value: _newFeatures,
              onChanged: (val) => setState(() => _newFeatures = val),
            ),
          ],
        ),
      ),
    );
  }

  // Widget ย่อยสำหรับแต่ละแถวที่มี Switch
  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontSize: 16,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[500], fontSize: 13),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.white,
        activeTrackColor: const Color(0xFFBC85D4), // สีม่วงตามรูป
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: Colors.grey[300],
      ),
    );
  }
}