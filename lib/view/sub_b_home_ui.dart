import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_ui.dart';

class SubBHomeUI extends StatefulWidget {
  const SubBHomeUI({super.key});

  @override
  State<SubBHomeUI> createState() => _SubBHomeUIState();
}

class _SubBHomeUIState extends State<SubBHomeUI> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanNumber = phoneNumber.replaceAll(' ', '');
    final Uri launchUri = Uri(scheme: 'tel', path: cleanNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        elevation: 0, backgroundColor: Colors.transparent, foregroundColor: Colors.black87,
        title: const Text('สายด่วน THAILAND', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 2))]),
            child: IconButton(
              icon: const Icon(Icons.info_outline, color: Color(0xFFFF7A00)), 
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutUI())),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Text('อุบัติเหตุ-เหตุฉุกเฉิน', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: const Color(0xFFFF7A00).withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8))]),
                  child: Center(
                    child: SizedBox(width: 100, height: 70, child: Image.asset('assets/images/logo.png', fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF7A00), size: 40))),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              children: [
                _buildHotlineCard('เหตุด่วนเหตุร้าย', '191', 'assets/icons/191.png'),
                _buildHotlineCard('แจ้งไฟไหม้ สัตว์เข้าบ้าน', '199', 'assets/icons/199.png'),
                _buildHotlineCard('สายด่วนรถหาย', '1192', 'assets/icons/191.png'),
                _buildHotlineCard('อุบัติเหตุทางน้ำ', '1196', 'assets/icons/1196.png'),
                _buildHotlineCard('แจ้งคนหาย', '1300', 'assets/icons/1300.png'),
                _buildHotlineCard('ศูนย์ปลอดภัยคมนาคม', '1356', 'assets/icons/1356.png'),
                _buildHotlineCard('หน่วยแพทย์กู้ชีพ', '1554', 'assets/icons/1554.jpg'),
                _buildHotlineCard('ศูนย์เอราวัณ', '1646', 'assets/icons/1646.png'),
                _buildHotlineCard('เจ็บป่วยฉุกเฉิน', '1669', 'assets/icons/1669.jpg'),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHotlineCard(String name, String number, String imagePath) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 5))]),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20), onTap: () => _makePhoneCall(number),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 55, height: 55, padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFFFF6ED), borderRadius: BorderRadius.circular(14)),
                  child: Image.asset(imagePath, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, color: Colors.grey)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(number, style: const TextStyle(color: Color(0xFFFF7A00), fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1.5)),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(color: const Color(0xFFFF7A00).withOpacity(0.1), shape: BoxShape.circle),
                  child: IconButton(icon: const Icon(Icons.call_rounded, color: Color(0xFFFF7A00), size: 24), onPressed: () => _makePhoneCall(number)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}