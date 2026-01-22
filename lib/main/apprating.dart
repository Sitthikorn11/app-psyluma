import 'package:flutter/material.dart';

class AppRatingPage extends StatefulWidget {
  const AppRatingPage({super.key});

  @override
  State<AppRatingPage> createState() => _AppRatingPageState();
}

class _AppRatingPageState extends State<AppRatingPage> {
  int _selectedRating = 0; // เก็บจำนวนดาวที่เลือก
  final TextEditingController _reviewController = TextEditingController();

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildRatingCard(),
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
                  'ให้คะแนนแอป',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'แบ่งปันประสบการณ์ของคุณ',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- การ์ดให้คะแนน ---
  Widget _buildRatingCard() {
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
            // ไอคอนรูปดาวด้านบน
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Color(0xFFF3F2FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.star_rounded,
                size: 50,
                color: Color(0xFFBC85D4),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'คุณชอบ Psyluma มากแค่ไหน?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'ความคิดเห็นของคุณช่วยให้เราพัฒนาแอปได้ดียิ่งขึ้น',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            const SizedBox(height: 25),

            // แถวรูปดาวให้เลือก
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedRating = index + 1;
                    });
                  },
                  child: Icon(
                    index < _selectedRating ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 45,
                    color: const Color(0xFFBC85D4),
                  ),
                );
              }),
            ),
            const SizedBox(height: 25),

            // ช่องกรอกรีวิว
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'แบ่งปันประสบการณ์ของคุณ (ไม่บังคับ)',
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _reviewController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'บอกเราว่าคุณชอบอะไรเกี่ยวกับโซลูม่า',
                hintStyle: TextStyle(color: Colors.grey[300], fontSize: 13),
                contentPadding: const EdgeInsets.all(15),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Color(0xFFBC85D4)),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // ปุ่มส่งคะแนน
            _buildButton(
              text: 'ส่งคะแนน',
              onPressed: () {
                debugPrint('คะแนนที่ได้: $_selectedRating');
                Navigator.pop(context);
              },
              isPrimary: true,
            ),
            const SizedBox(height: 12),

            // ปุ่มข้าม
            _buildButton(
              text: 'ข้าม',
              onPressed: () => Navigator.pop(context),
              isPrimary: false,
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันช่วยสร้างปุ่ม (ทั้งแบบสีม่วงและแบบเส้นขอบ)
  Widget _buildButton({required String text, required VoidCallback onPressed, required bool isPrimary}) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: isPrimary
          ? ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFBC85D4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 0,
              ),
              child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFBC85D4)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text(text, style: const TextStyle(color: Color(0xFFBC85D4), fontWeight: FontWeight.bold)),
            ),
    );
  }
}