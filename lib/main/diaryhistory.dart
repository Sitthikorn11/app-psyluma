import 'package:flutter/material.dart';

class DiaryHistoryPage extends StatefulWidget {
  const DiaryHistoryPage({super.key});

  @override
  State<DiaryHistoryPage> createState() => _DiaryHistoryPageState();
}

class _DiaryHistoryPageState extends State<DiaryHistoryPage> {
  // ตัวแปรสำหรับเลือกหมวดหมู่การกรอง (ทั้งหมด, เดือนนี้, สัปดาห์นี้)
  String _activeFilter = 'ทั้งหมด';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: Column(
        children: [
          // --- 1. Header ส่วนบนสีม่วงไล่เฉด ---
          _buildHeader(),

          // --- 2. ส่วนฟิลเตอร์เลือกช่วงเวลา ---
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Row(
              children: [
                _buildFilterButton('ทั้งหมด'),
                const SizedBox(width: 10),
                _buildFilterButton('เดือนนี้'),
                const SizedBox(width: 10),
                _buildFilterButton('สัปดาห์นี้'),
              ],
            ),
          ),

          // --- 3. รายการบันทึก (List of Diary Cards) ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildDiaryCard(
                  title: 'โมเมนต์ "รักในวัยเรียน" ที่ช่วยให้ผ่านวันแย่ๆ',
                  date: '10 ธ.ค. 2568',
                  content: 'วันนี้คะแนนสอบมิดเทอมออก บอกตามตรงว่านอยด์มาก เพราะอ่านหนังสือแทบตายแต่คะแนน...',
                  tags: ['ความรัก', 'การเรียน', 'ท่องเที่ยว'],
                ),
                _buildDiaryCard(
                  title: 'เมื่อสุขภาพเริ่มส่งสัญญาณเตือนภัย',
                  date: '11 ธ.ค. 2568',
                  content: 'ให้ตายสิ วันนี้ตื่นมาพร้อมกับอาการปวดหลังระดับสิบ สงสัยจะนั่งปั่นงานหน้าคอมนานเกินไปจน...',
                  tags: ['สุขภาพ', 'การเรียน', 'กีฬา'],
                ),
                _buildDiaryCard(
                  title: 'กิจกรรมชมรมและมิตรภาพที่มากกว่าแค่ตำรา',
                  date: '12 ธ.ค. 2568',
                  content: 'วันนี้เป็นวันแรกของกิจกรรมรับน้องชมรม บอกเลยว่าเหนื่อยแต่สนุกแบบสุดๆ การได้มา...',
                  tags: ['เพื่อน', 'อาหาร', 'อื่นๆ'],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- ส่วนหัว (Header) ---
  Widget _buildHeader() {
    return Container(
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
            onPressed: () => Navigator.pop(context),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'บันทึกประจำวันย้อนหลัง',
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
    );
  }

  // --- ปุ่มฟิลเตอร์ ---
  Widget _buildFilterButton(String label) {
    bool isActive = _activeFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _activeFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF9B67CD) : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black54,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // --- การ์ดบันทึกแต่ละอัน ---
  Widget _buildDiaryCard({
    required String title,
    required String date,
    required String content,
    required List<String> tags,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
              const SizedBox(width: 5),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            children: tags.map((tag) => _buildTag(tag)).toList(),
          ),
        ],
      ),
    );
  }

  // --- Widget สำหรับ Tag ---
  Widget _buildTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0FF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFF8E97FD), fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}