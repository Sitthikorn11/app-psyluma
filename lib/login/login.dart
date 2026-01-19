import 'package:flutter/material.dart';
import '../main/main.dart'; 
import 'register.dart'; 
import 'forgot.dart';

void main() {
  // เพิ่มส่วนนี้เพื่อให้รันไฟล์นี้โดดๆ ได้
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginPage(), 
  ));
}


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF), // พื้นหลังม่วงอ่อนมากตามภาพ
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- ส่วน Logo และชื่อ App ---
              // ในที่นี้ผมใช้ Icon แทนก่อน คุณสามารถเปลี่ยนเป็น Image.asset ได้ครับ
              const Icon(
                Icons.dark_mode_outlined, // เปลี่ยนเป็นรูปโลโก้ดวงจันทร์ของคุณ
                size: 100,
                color: Color(0xFF8E97FD),
              ),
              const SizedBox(height: 10),
              const Text(
                'PsyLuma',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3142),
                  letterSpacing: 1.2,
                ),
              ),
              const Text(
                'MENTAL WELLNESS PLATFORM',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 40),

              // --- ส่วนของ Card สำหรับ Login ---
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // ช่องกรอกอีเมล
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'อีเมล',
                        hintStyle: const TextStyle(color: Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // ช่องกรอกรหัสผ่าน
                    TextField(
                      obscureText: _isObscured,
                      decoration: InputDecoration(
                        hintText: 'รหัสผ่าน',
                        hintStyle: const TextStyle(color: Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                    
                    TextButton(
                       onPressed: () {
                        // ใช้ pushAndRemoveUntil เพื่อล้าง stack หน้าจอเก่าออก
                        // และกลับไปที่หน้า Login เสมือนการเริ่มต้นใหม่
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ResetPasswordPage(),
                          ),
                          (route) => false,
                        );
                      },
                      child: const Text(
                        'ลืมรหัสผ่าน',
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // ปุ่มเข้าสู่ระบบ (สีม่วงไล่เฉด)
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const MentalHealthHome()));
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
                              'เข้าสู่ระบบ',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // ปุ่มลงทะเบียน (เส้นขอบม่วง)
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton(
                        onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage()));
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFC193D8)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          'ลงทะเบียน',
                          style: TextStyle(color: Color(0xFFC193D8), fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}