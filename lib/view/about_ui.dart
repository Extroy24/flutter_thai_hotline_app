import 'package:flutter/material.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});

  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,

        title: const Text('สายด่วน THAILAND', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, letterSpacing: 0.5)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text('ผู้จัดทำ', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
              
              const SizedBox(height: 30),
              
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/sau_logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.school, size: 40, color: Color(0xFFFF7A00)),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              const Text('มหาวิทยาลัยเอเชียอาคเนย์', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
              
              const SizedBox(height: 40),
              
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFFFF7A00).withOpacity(0.15), blurRadius: 20, spreadRadius: 2)],
                ),
                child: const CircleAvatar(
                  radius: 65,
                  backgroundColor: Color(0xFFFFF6ED),
                  backgroundImage: AssetImage('assets/images/profile.jpg'),

                  child: null, 
                ),
              ),
              
              const SizedBox(height: 30),
              

              _buildCenterText('รหัสนักศึกษา: ', '6819M10014'),
              _buildCenterText('ชื่อ-สกุลนักศึกษา: ', 'นายภานุเดช กัณหาเรียง'),
              _buildCenterText('อีเมล์นักศึกษา: ', 's6819m10014@sau.ac.th'),
              _buildCenterText('ชื่อสาขาวิชา: ', 'วิศวกรรมคอมพิวเตอร์'),
              _buildCenterText('ชื่อคณะ: ', 'วิศวกรรมศาสตร์'),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFFFF7A00))),
        ],
      ),
    );
  }
}