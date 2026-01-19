import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  runApp(
    const MaterialApp(
      home: MentalHealthEntryPage(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class MentalHealthEntryPage extends StatefulWidget {
  const MentalHealthEntryPage({super.key});

  @override
  State<MentalHealthEntryPage> createState() => _MentalHealthEntryPageState();
}

class _MentalHealthEntryPageState extends State<MentalHealthEntryPage> {
  // เก็บตำแหน่งที่เลือก (-1 คือยังไม่ได้เลือก)
  int _selectedIndex = -1;

  // Controller สำหรับรับค่าจากช่องข้อความ
  final TextEditingController _noteController = TextEditingController();

  // ข้อมูลอารมณ์ (Path ตรงตามโครงสร้าง assets/ ที่คุณตั้งไว้)
  final List<Map<String, String>> _emotions = [
    {'label': 'โกรธ', 'image': 'assets/angry.png'},
    {'label': 'เฉยๆ', 'image': 'assets/neutral.png'},
    {'label': 'ยิ้ม', 'image': 'assets/happy.png'},
    {'label': 'เศร้า', 'image': 'assets/sad.png'},
    {'label': 'มึน', 'image': 'assets/confused.png'},
    {'label': 'ตื่นเต้น', 'image': 'assets/excited.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: Column(
        children: [
          // --- Header ส่วนบน ---
          Container(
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
                        'บันทึกสุขภาพจิต',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'วันนี้คุณรู้สึกอย่างไร?',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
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
              child: Column(
                children: [
                  // --- ส่วนเลือกอารมณ์ ---
                  _buildSectionCard(
                    title: 'เลือกอารมณ์ของคุณ',
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 15,
                            crossAxisSpacing: 15,
                            childAspectRatio: 0.85,
                          ),
                      itemCount: _emotions.length,
                      itemBuilder: (context, index) {
                        bool isSelected = _selectedIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFE8E9FF)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF8E97FD)
                                    : Colors.grey.shade200,
                                width: 2,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF8E97FD,
                                        ).withOpacity(0.3),
                                        blurRadius: 8,
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // แก้ไขจุดนี้: เรียกใช้ Path จาก List โดยตรง ไม่ต้องเติม assets/images/ ซ้ำ
                                Image.asset(
                                  _emotions[index]['image']!,
                                  height: 55,
                                  opacity: isSelected
                                      ? const AlwaysStoppedAnimation(1.0)
                                      : const AlwaysStoppedAnimation(0.5),
                                  errorBuilder: (context, error, stackTrace) {
                                    // หากโหลดรูปไม่ขึ้น จะแสดง Icon แทนเพื่อบอกว่า Path ผิด
                                    return const Icon(
                                      Icons.emoji_emotions_outlined,
                                      size: 40,
                                      color: Colors.grey,
                                    );
                                  },
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _emotions[index]['label']!,
                                  style: TextStyle(
                                    color: isSelected
                                        ? const Color(0xFF8E97FD)
                                        : Colors.grey,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- ส่วนเพิ่มเติม ---
                  _buildSectionCard(
                    title: 'เพิ่มเติม',
                    child: TextField(
                      controller: _noteController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'เขียนความรู้สึกของคุณ...',
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // --- ปุ่มบันทึก ---
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_selectedIndex == -1) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('กรุณาเลือกอารมณ์ก่อนบันทึก'),
                            ),
                          );
                          return;
                        }
                        print(
                          'อารมณ์ที่เลือก: ${_emotions[_selectedIndex]['label']}',
                        );
                        print('บันทึกเพิ่มเติม: ${_noteController.text}');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)],
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: const Text(
                            'บันทึก',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
