import 'package:flutter/material.dart';
import 'package:simple/main/mental_health_entry.dart';
// หมายเหตุ: ตรวจสอบว่าไฟล์เหล่านี้อยู่ในโปรเจกต์ของคุณ
import 'assessment.dart';
import 'history.dart';
import 'profile.dart';
import 'diaryhistory.dart';

void main() {
  runApp(
    const MaterialApp(
      home: MentalHealthHome(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

// แก้ไขเป็น StatefulWidget เพื่อรองรับการสลับหน้า
class MentalHealthHome extends StatefulWidget {
  const MentalHealthHome({super.key});

  @override
  State<MentalHealthHome> createState() => _MentalHealthHomeState();
}

class _MentalHealthHomeState extends State<MentalHealthHome> {
  // สร้างตัวแปรเก็บ Index ปัจจุบัน
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // ตรวจสอบโหมด Dark Mode
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // รายการหน้าต่างๆ ที่ต้องการสลับ (เรียงตามลำดับเมนู)
    final List<Widget> pages = [
      _buildHomeContent(context), // หน้าหลัก (Index 0)
      const AssessmentIntroPage(), // Index 1
      const MentalHealthEntryPage(), // หน้าบันทึก (Index 2)
      const HistoryPage(), // Index 3
      const ProfilePage(), // Index 4
    ];

    return Scaffold(
      // ใช้ IndexedStack เพื่อรักษา State ของแต่ละหน้าเมื่อสลับไปมา
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        // ปรับสีพื้นหลังตามโหมดแสดงผล
        backgroundColor: isDark ? const Color(0xFF1C261C) : Colors.white,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // อัปเดต index เพื่อสลับหน้า
          });
        },
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าหลัก'),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'ประเมิน',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'บันทึก'),
          BottomNavigationBarItem(icon: Icon(Icons.restore), label: 'ประวัติ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
      ),
    );
  }

  // --- ฟังก์ชันสำหรับเนื้อหาหน้าหลัก (โครงสร้างเดิมของคุณทั้งหมด) ---
  Widget _buildHomeContent(BuildContext context) {
    return Column(
      children: [
        // ส่วนหัวด้านบน (Header)
        Container(
          padding: const EdgeInsets.only(
            top: 60,
            left: 25,
            right: 25,
            bottom: 40,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF8E97FD),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'สวัสดี, คุณผู้ใช้',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'สถานะจิตใจของคุณวันนี้',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        Text(
                          'ดีมาก',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ส่วนของเมนู (List of Cards)
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildMenuCard(
                icon: Icons.assignment_outlined,
                title: 'แบบประเมิน DASS-21',
                subtitle: 'ประเมินสุขภาพจิต',
                onTap: () {
                  setState(() => _currentIndex = 1); // สลับหน้าไป Index 1
                },
              ),
              _buildMenuCard(
                icon: Icons.menu_book_rounded,
                title: 'บันทึกประจำวัน',
                subtitle: 'เขียนเรื่องราวของคุณ',
                onTap: () {
                  setState(() => _currentIndex = 2); // สลับหน้าไป Index 2
                },
              ),
              _buildMenuCard(
                icon: Icons.library_books_outlined,
                title: 'บันทึกประจำวันย้อนหลัง',
                subtitle: 'ดูบันทึกทั้งหมด',
                onTap: () {
                  // สั่งเปิดหน้า DiaryHistoryPage ซ้อนทับขึ้นมา
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DiaryHistoryPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget สำหรับสร้าง Card เมนู (โครงสร้างเดิมของคุณ)
  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF8E97FD)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}

// --- หน้า NotePage (คงเนื้อหาเดิมของคุณไว้ทั้งหมด) ---
class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final List<String> _categories = [
    'ครอบครัว',
    'เพื่อน',
    'งาน',
    'การเรียน',
    'ความรัก',
    'สุขภาพ',
    'อาหาร',
    'กีฬา',
    'งานอดิเรก',
    'ท่องเที่ยว',
    'อื่นๆ',
  ];

  String _selectedCategory = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          // Header ส่วนบนสีม่วงไล่เฉด
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              left: 20,
              right: 20,
              bottom: 30,
            ),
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
                    // หากต้องการให้กด Back แล้วกลับหน้าหลักในระบบ Index
                    // context.findAncestorStateOfType<_MentalHealthHomeState>()?.setState(() { ... });
                  },
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'บันทึกประจำวัน',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'เขียนเรื่องราวของคุณวันนี้',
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
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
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
                    const Text(
                      'หัวข้อ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(hint: 'เช่น วันนี้เป็นวันที่ดี'),

                    const SizedBox(height: 20),
                    const Text(
                      'เนื้อหา',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      hint:
                          'เขียนบันทึกของคุณ... บอกเล่าเรื่องราวที่เกิดขึ้นวันนี้',
                      maxLines: 6,
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      'หมวดหมู่',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: _categories.map((category) {
                        final isSelected = _selectedCategory == category;
                        return ChoiceChip(
                          label: Text(category),
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF8E97FD),
                            fontSize: 12,
                          ),
                          selected: isSelected,
                          selectedColor: const Color(0xFFC193D8),
                          backgroundColor: const Color(0xFFF0F0FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          side: BorderSide.none,
                          showCheckmark: false,
                          onSelected: (bool selected) {
                            setState(() {
                              _selectedCategory = selected ? category : '';
                            });
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade300,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_outlined, color: Colors.grey),
                          SizedBox(width: 10),
                          Text(
                            'เลือกรูปภาพ',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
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
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({required String hint, int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(15),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFA1A9FD)),
        ),
      ),
    );
  }
}
