import 'package:flutter/material.dart';

class ReminderTimerPage extends StatefulWidget {
  const ReminderTimerPage({super.key});

  @override
  State<ReminderTimerPage> createState() => _ReminderTimerPageState();
}

class _ReminderTimerPageState extends State<ReminderTimerPage> {
  // เก็บเวลาที่เลือก (ค่าเริ่มต้นคือ 09:00 AM)
  TimeOfDay _selectedTime = const TimeOfDay(hour: 9, minute: 0);

  // เก็บสถานะการแจ้งเตือนของแต่ละวัน
  final Map<String, bool> _daysInWeek = {
    'จันทร์': true,
    'อังคาร': true,
    'พุธ': true,
    'พฤหัสบดี': true,
    'ศุกร์': true,
    'เสาร์': true,
    'อาทิตย์': true,
  };

  // ฟังก์ชันสำหรับเรียกหน้าต่างเลือกเวลา
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildTimerCard(context),
          ],
        ),
      ),
    );
  }

  // --- ส่วนหัว Gradient ---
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
                  'ตั้งเวลาเตือนบันทึก',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'กำหนดเวลาแจ้งเตือนทั้งหมด',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- การ์ดตั้งค่าเวลา ---
  Widget _buildTimerCard(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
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
            // ไอคอนนาฬิกาวงกลม
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F2FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.access_time_filled,
                size: 40,
                color: Color(0xFF8E99E6),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'ตั้งเวลาที่คุณต้องการให้เตือนบันทึกอารมณ์ประจำวัน',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 25),

            // ส่วนแสดงเวลาและปุ่มเลือกเวลา
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('เวลาเตือน', style: TextStyle(color: Colors.grey)),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () => _selectTime(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFBC85D4)),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _selectedTime.format(context),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8E99E6),
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.access_time, color: Color(0xFFBC85D4)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),

            // ส่วนเลือกวัน
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('เลือกวันที่ต้องการเตือน', style: TextStyle(color: Colors.grey)),
            ),
            const SizedBox(height: 10),
            Column(
              children: _daysInWeek.keys.map((day) {
                return _buildDaySwitch(day);
              }).toList(),
            ),
            
            const SizedBox(height: 30),

            // ปุ่มบันทึก
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // ใส่ Logic การบันทึกตรงนี้
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('บันทึกเวลาแจ้งเตือนแล้ว')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFBC85D4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'บันทึก',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget สำหรับแต่ละแถวของวัน
  Widget _buildDaySwitch(String day) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: const TextStyle(color: Colors.grey)),
          Transform.scale(
            scale: 0.8,
            child: Switch(
              value: _daysInWeek[day]!,
              onChanged: (val) {
                setState(() {
                  _daysInWeek[day] = val;
                });
              },
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFFBC85D4),
            ),
          ),
        ],
      ),
    );
  }
}