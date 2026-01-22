import 'package:flutter/material.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _buildTermsCard(context),
          ),
        ],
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
                  'เงื่อนไขการใช้งาน',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'นโยบายและข้อกำหนด',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- การ์ดเนื้อหาเงื่อนไข ---
  Widget _buildTermsCard(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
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
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('นโยบายความเป็นส่วนตัว'),
                    _buildSectionBody(
                        'แอปพลิเคชัน Psyluma ให้ความสำคัญกับความเป็นส่วนตัวของผู้ใช้งาน ข้อมูลทั้งหมดที่คุณบันทึกจะถูกเก็บรักษาอย่างปลอดภัยและจะไม่ถูกเปิดเผยแก่บุคคลที่สาม'),
                    
                    _buildSectionTitle('การใช้งานข้อมูล'),
                    _buildSectionBody(
                        'ข้อมูลที่คุณบันทึกจะถูกนำไปใช้เพื่อการวิเคราะห์สุขภาพจิตของคุณเท่านั้น เราไม่เก็บข้อมูลส่วนบุคคลที่ไม่จำเป็น'),
                    
                    _buildSectionTitle('ข้อกำหนดการใช้งาน'),
                    _buildBulletPoint('ผู้ใช้งานต้องมีอายุ 13 ปีขึ้นไป'),
                    _buildBulletPoint('ห้ามใช้แอปในทางที่ผิดกฎหมาย'),
                    _buildBulletPoint('ข้อมูลที่บันทึกควรเป็นความจริง'),
                    _buildBulletPoint('ผู้ใช้งานรับผิดชอบข้อมูลของตนเอง'),
                    
                    _buildSectionTitle('การติดต่อ'),
                    _buildSectionBody(
                        'หากมีข้อสงสัยเกี่ยวกับนโยบายและเงื่อนไขการใช้งาน กรุณาติดต่อเราที่ support@Psyluma.com'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildAcceptButton(context),
          ],
        ),
      ),
    );
  }

  // Widget ย่อยสำหรับหัวข้อ
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // Widget ย่อยสำหรับเนื้อหา
  Widget _buildSectionBody(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey[600],
        height: 1.5,
      ),
    );
  }

  // Widget สำหรับรายการ Bullet points
  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18, color: Colors.grey)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  // ปุ่มกดยอมรับ
  Widget _buildAcceptButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFBC85D4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 0,
        ),
        child: const Text(
          'ฉันยอมรับเงื่อนไขการใช้งาน',
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}