import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: NotePage()));
}

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  // รายการหมวดหมู่ทั้งหมด
  final List<String> _categories = [
    'ครอบครัว', 'เพื่อน', 'งาน', 'การเรียน', 'ความรัก',
    'สุขภาพ', 'อาหาร', 'กีฬา', 'งานอดิเรก', 'ท่องเที่ยว', 'อื่นๆ'
  ];

  // ตัวแปรเก็บหมวดหมู่ที่เลือก (สามารถเลือกได้หลายอัน หรืออันเดียวก็ได้)
  String _selectedCategory = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          // --- Header ส่วนบนสีม่วงไล่เฉด ---
          Container(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 30),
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
                  onPressed: () => Navigator.pop(context),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'บันทึกประจำวัน',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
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

          // --- ส่วนของฟอร์มกรอกข้อมูล ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('หัวข้อ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 10),
                    _buildTextField(hint: 'เช่น วันนี้เป็นวันที่ดี'),
                    
                    const SizedBox(height: 20),
                    const Text('เนื้อหา', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 10),
                    _buildTextField(hint: 'เขียนบันทึกของคุณ... บอกเล่าเรื่องราวที่เกิดขึ้นวันนี้', maxLines: 6),
                    
                    const SizedBox(height: 20),
                    const Text('หมวดหมู่', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 10),
                    
                    // --- ส่วนปุ่มหมวดหมู่ (เปลี่ยนสีเมื่อกด) ---
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: _categories.map((category) {
                        final isSelected = _selectedCategory == category;
                        return ChoiceChip(
                          label: Text(category),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF8E97FD),
                            fontSize: 12,
                          ),
                          selected: isSelected,
                          selectedColor: const Color(0xFFC193D8), // สีเมื่อกดเลือก (ภาพขวา)
                          backgroundColor: const Color(0xFFF0F0FF), // สีปกติ (ภาพซ้าย)
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                    // ปุ่มเลือกรูปภาพ
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image_outlined, color: Colors.grey),
                          SizedBox(width: 10),
                          Text('เลือกรูปภาพ', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // --- ปุ่มบันทึกด้านล่างสุด ---
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFA1A9FD), Color(0xFFC193D8)]),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: const Text('บันทึก', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ฟังก์ชันสร้าง TextField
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