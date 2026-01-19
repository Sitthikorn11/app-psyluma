import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  runApp(const MaterialApp(
    home: HistoryPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  // ลบ _selectedIndex ออกได้เลยเพราะไม่ได้ใช้กับ BottomNavigationBar แล้ว

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: Column(
        children: [
          // --- Header ส่วนบนสีม่วงไล่เฉด ---
          _buildHeader(context),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- ส่วนอารมณ์ 7 วันที่ผ่านมา ---
                  const Text('อารมณ์ 7 วันที่ผ่านมา', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 15),
                  _buildWeeklyMood(),

                  const SizedBox(height: 25),

                  // --- ส่วนกราฟความรู้สึก ---
                  const Text('กราฟความรู้สึก', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 15),
                  _buildFeelingChart(),

                  const SizedBox(height: 25),

                  // --- ผลประเมิน DASS-21 ล่าสุด ---
                  const Text('ผลประเมิน DASS-21 ล่าสุด', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 15),
                  _buildLatestAssessment(),

                  const SizedBox(height: 25),

                  // --- ประวัติการประเมินทั้งหมด ---
                  const Text('ประวัติการประเมินทั้งหมด', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 15),
                  _buildAssessmentHistory(),
                ],
              ),
            ),
          ),
        ],
      ),
      // --- ส่วน bottomNavigationBar ถูกลบออกแล้วที่นี่ ---
    );
  }

  // --- Widget ย่อยๆ (คงเดิม) ---
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 10, bottom: 30),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MentalHealthHome(),
                      ),
                      (route) => false, // ล้างหน้าเก่าออกทั้งหมด
                    );
                  },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ประวัติและแบบประเมิน',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  'กราฟและแบบประเมินย้อนหลัง',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyMood() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        bool isToday = index == 3;
        return Column(
          children: [
            Container(
              width: 40,
              height: 45,
              decoration: BoxDecoration(
                color: isToday ? const Color(0xFF8E97FD) : Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
              ),
              child: Center(
                child: Text('${['จ', 'อ', 'พ', 'พฤ', 'ศ', 'ส', 'อา'][index]}\n${index + 1}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isToday ? Colors.white : Colors.black54,
                    fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Icon(Icons.face, color: isToday ? Colors.red : Colors.grey, size: 30),
          ],
        );
      }),
    );
  }

  Widget _buildFeelingChart() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: const SizedBox(
        height: 180,
        child: Center(child: Text('ส่วนแสดงกราฟวงกลม', style: TextStyle(color: Colors.grey))),
      ),
    );
  }

  Widget _buildLatestAssessment() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          _buildAssessmentRow('ความเครียด', 'ปานกลาง', Colors.yellow.shade100, Colors.orange),
          const SizedBox(height: 10),
          _buildAssessmentRow('ความวิตกกังวล', 'ปกติ', Colors.green.shade100, Colors.green),
          const SizedBox(height: 10),
          _buildAssessmentRow('ภาวะซึมเศร้า', 'ปกติ', Colors.green.shade100, Colors.green),
        ],
      ),
    );
  }

  Widget _buildAssessmentRow(String label, String status, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.purple.shade100),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
            child: Text(status, style: TextStyle(color: textColor, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildAssessmentHistory() {
    return Column(
      children: [
        _buildHistoryCard('20 พ.ย. 2568', 'ความเครียด : ปานกลาง  ความวิตกกังวล : รุนแรง ภาวะซึมเศร้า : เล็กน้อย'),
        const SizedBox(height: 10),
        _buildHistoryCard('20 ธ.ค. 2568', 'ความเครียด : ปานกลาง  ความวิตกกังวล : ปกติ ภาวะซึมเศร้า : ปกติ'),
      ],
    );
  }

  Widget _buildHistoryCard(String date, String detail) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(date, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          Text(detail, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}