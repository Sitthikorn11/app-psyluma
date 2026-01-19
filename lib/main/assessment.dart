import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  runApp(const MaterialApp(
    home: AssessmentIntroPage(),
    debugShowCheckedModeBanner: false,
  ));
}

// --- หน้าที่ 1: หน้าคำแนะนำ (Intro Page) ---
class AssessmentIntroPage extends StatelessWidget {
  const AssessmentIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, left: 10, right: 20, bottom: 30),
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
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'แบบประเมิน Dass-21',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'ประเมินสุขภาพจิตของคุณ',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: const BoxDecoration(color: Color(0xFFF0F0FF), shape: BoxShape.circle),
                      child: const Icon(Icons.assignment_rounded, color: Color(0xFF8E97FD), size: 40),
                    ),
                    const SizedBox(height: 20),
                    const Text('คำแนะนำ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text(
                      'กรุณาอ่านข้อความแต่ละข้อแล้วเลือกคำตอบ\nที่ตรงกับความรู้สึกของคุณใน\n2สัปดาห์ที่ผ่านมา',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 30),
                    _buildScoreTable(),
                    const SizedBox(height: 20),
                    const Text('แบบประเมินนี้มี 21 ข้อคำถาม ใช้เวลาประมาณ 5-10 นาที',
                        style: TextStyle(color: Colors.grey, fontSize: 11)),
                    const SizedBox(height: 30),
                    _buildStartButton(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreTable() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFFF5F5FF), borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Row(children: [
            _buildScoreItem('0', 'ไม่เลย', Colors.green),
            _buildScoreItem('1', 'บางครั้ง', Colors.orangeAccent)
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _buildScoreItem('2', 'บ่อยครั้ง', Colors.orange),
            _buildScoreItem('3', 'เกือบตลอด', Colors.redAccent)
          ]),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String score, String label, Color color) {
    return Expanded(
      child: Row(children: [
        Container(
          width: 35, height: 35, alignment: Alignment.center,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
          child: Text(score, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 13)),
      ]),
    );
  }

  Widget _buildStartButton(BuildContext context) {
    return SizedBox(
      width: double.infinity, height: 55,
      child: ElevatedButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AssessmentQuestionsPage())),
        style: ElevatedButton.styleFrom(padding: EdgeInsets.zero, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)]),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(alignment: Alignment.center, child: const Text('เริ่มทำแบบประเมิน', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
        ),
      ),
    );
  }
}

// --- หน้าที่ 2: หน้าข้อคำถาม ---
class AssessmentQuestionsPage extends StatefulWidget {
  const AssessmentQuestionsPage({super.key});
  @override
  State<AssessmentQuestionsPage> createState() => _AssessmentQuestionsPageState();
}

class _AssessmentQuestionsPageState extends State<AssessmentQuestionsPage> {
  final List<int?> _answers = List.filled(21, null);
  final List<String> _questions = [
    '1. ฉันรู้สึกทำอะไรไม่ค่อยถูกลำบากใจ', '2. ฉันรู้สึกปากแห้งบ่อยๆ', '3. ฉันดูเหมือนจะไม่มีความรู้สึกยินดีหรือพอใจเลย',
    '4. ฉันมีอาการหายใจลำบาก', '5. ฉันพบว่าเป็นการยากที่จะเริ่มต้นลงมือทำงานต่างๆ', '6. ฉันมีแนวโน้มที่จะแสดงปฏิกิริยามากเกินไปต่อสถานการณ์ต่างๆ',
    '7. ฉันรู้สึกมือสั่น', '8. ฉันรู้สึกเสียสมาธิได้ง่ายๆ', '9. ฉันรู้สึกกกังวลเกี่ยวกับสถานการณ์ที่อาจทำให้น่าอับอาย',
    '10. ฉันมองไม่เห็นความหวังอะไรเลย', '11. ฉันรู้สึกหงุดหงิดง่ายๆ', '12. ฉันหาทางผ่อนคลายความตึงเครียดไม่ได้',
    '13. ฉันรู้สึกท้อแท้และสิ้นหวังบ่อยครั้ง', '14. ฉันรู้สึกรำคาญใจสิ่งที่มาขัดขวาง', '15. ฉันรู้สึกคล้ายจะเป็นลมบ่อยครั้ง',
    '16. ฉันรู้สึกว่าฉันไม่มีความกระตือรือร้นเลย', '17. ฉันรู้สึกว่าฉันเป็นคนไม่มีคุณค่า', '18. ฉันรู้สึกใจสั่นหรือเต้นแรงบ่อยครั้ง',
    '19. ฉันกลัวที่จะทำงานที่ต้องทำจนใจเต้นสั่น', '20. ฉันรู้สึกกลัวไปหมดโดยไม่มีเหตุผล', '21. ฉันรู้สึกว่าชีวิตไม่มีความหมายเลย'
  ];

  @override
  Widget build(BuildContext context) {
    int completedCount = _answers.where((a) => a != null).length;
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: Column(
        children: [
          _buildHeader(completedCount),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _questions.length,
              itemBuilder: (context, index) => _buildQuestionCard(index),
            ),
          ),
          _buildSubmitButton(completedCount == 21),
        ],
      ),
    );
  }

  Widget _buildHeader(int count) {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)]),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('แบบประเมิน Dass-21', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Text('$count/21', style: const TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(value: count / 21, backgroundColor: Colors.white30, color: Colors.white, minHeight: 8),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_questions[index], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (i) => GestureDetector(
              onTap: () => setState(() => _answers[index] = i),
              child: Container(
                width: 60, height: 40,
                decoration: BoxDecoration(color: _answers[index] == i ? const Color(0xFF8E97FD) : Colors.grey.shade200, borderRadius: BorderRadius.circular(10)),
                child: Center(child: Text('$i', style: TextStyle(color: _answers[index] == i ? Colors.white : Colors.black54, fontWeight: FontWeight.bold))),
              ),
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(bool isEnabled) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        width: double.infinity, height: 50,
        child: ElevatedButton(
          onPressed: isEnabled ? () {
            int stress = _answers[0]! + _answers[5]! + _answers[7]! + _answers[10]! + _answers[11]! + _answers[13]! + _answers[17]!;
            int anxiety = _answers[1]! + _answers[3]! + _answers[6]! + _answers[8]! + _answers[14]! + _answers[18]! + _answers[19]!;
            int depression = _answers[2]! + _answers[4]! + _answers[9]! + _answers[12]! + _answers[15]! + _answers[16]! + _answers[20]!;
            Navigator.push(context, MaterialPageRoute(builder: (context) => AssessmentResultPage(stressScore: stress, anxietyScore: anxiety, depressionScore: depression)));
          } : null,
          style: ElevatedButton.styleFrom(backgroundColor: isEnabled ? const Color(0xFFA1A9FD) : Colors.grey, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
          child: const Text('ส่งแบบประเมิน', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

// --- หน้าที่ 3: หน้าสรุปผล (เพิ่มปุ่มกลับหน้าหลัก) ---
class AssessmentResultPage extends StatelessWidget {
  final int stressScore, anxietyScore, depressionScore;
  const AssessmentResultPage({super.key, required this.stressScore, required this.anxietyScore, required this.depressionScore});

  String _getLabel(int score) => score >= 10 ? 'รุนแรง' : score >= 7 ? 'ปานกลาง' : 'ปกติ';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
                child: Column(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 80),
                    const Text('เสร็จสิ้น', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    const Align(alignment: Alignment.centerLeft, child: Text('ผลการประเมินของคุณ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                    const Align(alignment: Alignment.centerLeft, child: Text('วันที่: 20/01/2026', style: TextStyle(color: Colors.grey, fontSize: 14))),
                    const SizedBox(height: 20),
                    _buildResultBox('ความเครียด', stressScore, const Color(0xFFFFF9C4), Colors.orange),
                    const SizedBox(height: 15),
                    _buildResultBox('ความวิตกกังวล', anxietyScore, const Color(0xFFFFEBEE), Colors.redAccent),
                    const SizedBox(height: 15),
                    _buildResultBox('ภาวะซึมเศร้า', depressionScore, const Color(0xFFE1F5FE), Colors.lightBlue),
                    const SizedBox(height: 30),
                    
                    // --- ปุ่มกลับสู่หน้าหลัก ---
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const MentalHealthHome()));
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFA1A9FD)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text(
                          'กลับสู่หน้าหลัก',
                          style: TextStyle(color: Color(0xFFA1A9FD), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('หมายเหตุ: ผลการประเมินเบื้องต้น ควรปรึกษาผู้เชี่ยวชาญหากมีความกังวล', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 10, bottom: 40),
      width: double.infinity,
      decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)])),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        const Padding(padding: EdgeInsets.only(left: 20), child: Text('แบบประเมิน Dass-21\nสรุปผลการประเมิน', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
      ]),
    );
  }

  Widget _buildResultBox(String title, int score, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: textColor.withOpacity(0.7), fontWeight: FontWeight.bold)), Text('$score', style: TextStyle(color: textColor, fontSize: 22, fontWeight: FontWeight.bold))]),
          Text(_getLabel(score), style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}