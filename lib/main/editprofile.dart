import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // 1. สร้าง Controllers สำหรับเก็บค่าที่พิมพ์
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _birthDateController;
  
  // ตัวแปรสำหรับเลือกเพศ (ตัวอย่างการจัดการ State)
  String _selectedGender = 'หญิง';

  @override
  void initState() {
    super.initState();
    // กำหนดค่าเริ่มต้นให้กับช่องกรอกข้อมูล
    _nameController = TextEditingController(text: 'ppee_12');
    _emailController = TextEditingController(text: 'user@gmail.com');
    _birthDateController = TextEditingController(text: '20/10/2004');
  }

  @override
  void dispose() {
    // ล้างหน่วยความจำเมื่อเลิกใช้งาน
    _nameController.dispose();
    _emailController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  // ฟังก์ชันแสดง Dialog เลือกเพศ
  void _showGenderPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: ['ชาย', 'หญิง', 'อื่นๆ'].map((gender) {
            return ListTile(
              title: Text(gender),
              onTap: () {
                setState(() => _selectedGender = gender);
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildFormCard(),
          ],
        ),
      ),
    );
  }

  // --- Widgets ส่วนหัว ---
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E99E6), Color(0xFFBC85D4)],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ข้อมูลส่วนตัว',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'แก้ไขโปรไฟล์และข้อมูลของคุณ',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Widgets การ์ดฟอร์ม ---
  Widget _buildFormCard() {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          children: [
            _buildProfileImage(),
            const SizedBox(height: 30),
            
            // ช่องที่พิมพ์ได้จริง
            _buildTextField(label: 'ชื่อผู้ใช้งาน', controller: _nameController, icon: Icons.person_outline),
            
            // ช่องเลือกเพศ (ใช้การกดแทนการพิมพ์)
            _buildClickableField(label: 'เพศ', value: _selectedGender, icon: Icons.wc, onTap: _showGenderPicker),
            
            _buildTextField(label: 'วันเกิด', controller: _birthDateController, icon: Icons.calendar_today_outlined),
            _buildTextField(label: 'อีเมล', controller: _emailController, icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
            
            const SizedBox(height: 30),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 45,
          backgroundColor: Colors.purple[50],
          child: const Icon(Icons.person, size: 60, color: Colors.purple),
        ),
        GestureDetector(
          onTap: () => debugPrint("Change Image Clicked"),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(color: Colors.purple, shape: BoxShape.circle),
            child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
          ),
        ),
      ],
    );
  }

  // Widget สำหรับช่องที่พิมพ์ได้
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20, color: Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFBC85D4), width: 2),
          ),
        ),
      ),
    );
  }

  // Widget สำหรับช่องที่ต้องกดเลือก (เช่น เพศ)
  Widget _buildClickableField({required String label, required String value, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: Colors.grey),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(value, style: const TextStyle(fontSize: 14)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // ตัวอย่างการดึงค่าไปใช้
          debugPrint("บันทึกชื่อ: ${_nameController.text}");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อยแล้ว!'), backgroundColor: Colors.green),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFBC85D4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: const Text('บันทึกข้อมูล', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}