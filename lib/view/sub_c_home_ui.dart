import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_ui.dart';

class SubCHomeUI extends StatefulWidget {
  const SubCHomeUI({super.key});

  @override
  State<SubCHomeUI> createState() => _SubCHomeUIState();
}

class _SubCHomeUIState extends State<SubCHomeUI> {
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
                const Text('ธนาคาร', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: const Color(0xFFFF7A00).withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8))]),
                  child: Center(
                    child: SizedBox(width: 100, height: 70, child: Image.asset('assets/images/logo.png', fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.account_balance, color: Color(0xFFFF7A00), size: 40))),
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
                _buildHotlineCard('ธนาคารกรุงเทพ', '1333', 'assets/icons/bbl.png'),
                _buildHotlineCard('ออมสิน', '1115', 'assets/icons/gsb.jpg'),
                _buildHotlineCard('ธนาคารกสิกรไทย', '02 888 8888', 'assets/icons/kbank.jpg'),
                _buildHotlineCard('ธนาคารกรุงไทย', '02 111 1111', 'assets/icons/ktb.png'),
                _buildHotlineCard('กรุงศรี', '1572', 'assets/icons/krungsri.jpg'),
                _buildHotlineCard('ttb', '1428', 'assets/icons/ttb.jpg'),
                _buildHotlineCard('citibank', '1588', 'assets/icons/citibank.png'),
                _buildHotlineCard('LH BANK', '1327', 'assets/icons/lhbank.png'),
                _buildHotlineCard('ธอส', '02 645 9000', 'assets/icons/ghb.png'),
                _buildHotlineCard('SCB', '02 777 7777', 'assets/icons/scb.jpg'),
                _buildHotlineCard('เกียรตินาคิน', '02 165 5555', 'assets/icons/kkp.png'),
                _buildHotlineCard('ไทยเครดิต', '02 697 5454', 'assets/icons/thaicredit.png'),
                _buildHotlineCard('UOB', '02 285 1555', 'assets/icons/uob.png'),
                _buildHotlineCard('TISCO', '02 633 6000', 'assets/icons/tisco.png'),
                _buildHotlineCard('ธนาคารอิสลาม', '02 204 2766', 'assets/icons/ibank.png'),
                _buildHotlineCard('CIMB THAI', '02 626 7777', 'assets/icons/cimb.png'),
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