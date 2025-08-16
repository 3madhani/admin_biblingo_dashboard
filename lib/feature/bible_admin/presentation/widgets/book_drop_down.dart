import 'package:flutter/material.dart';

class BookDropdown extends StatelessWidget {
  final String? value;
  final Function(String?) onChanged;
  final String? selectedTestament;
  final String label;
  final IconData icon;

  const BookDropdown({
    super.key,
    required this.onChanged,
    required this.value,
    this.selectedTestament,
    this.label = "اختر السفر",
    this.icon = Icons.menu_book,
  });

  @override
  Widget build(BuildContext context) {
    // تقسيم الكتب بحسب العهد
    final allBooks = {
      "قديم": [
        "سفر التكوين",
        "سفر الخروج",
        "سفر اللاويين",
        "سفر العدد",
        "سفر التثنية",
        "سفر يشوع",
        "سفر القضاة",
        "سفر راعوث",
        "سفر صموئيل الأول",
        "سفر صموئيل الثاني",
        "سفر الملوك الأول",
        "سفر الملوك الثاني",
        "سفر أخبار الأيام الأول",
        "سفر أخبار الأيام الثاني",
        "سفر عزرا",
        "سفر نحميا",
        "سفر إستير",
        "سفر أيوب",
        "سفر المزامير",
        "سفر الأمثال",
        "سفر الجامعة",
        "سفر نشيد الأنشاد",
        "سفر الحكمة",
        "سفر يشوع بن سيراخ",

        "سفر إشعياء",
        "سفر إرميا",
        "سفر مراثي إرميا",
        "سفر حزقيال",
        "سفر دانيال",
        "سفر هوشع",
        "سفر يوئيل",
        "سفر عاموس",
        "سفر عوبديا",
        "سفر يونان",
        "سفر ميخا",
        "سفر ناحوم",
        "سفر حبقوق",
        "سفر صفنيا",
        "سفر حجي",
        "سفر زكريا",
        "سفر ملاخي",
        "سفر المكابيين الأول",
        "سفر المكابيين الثاني",
      ],
      "جديد": [
        "سفر متى",
        "سفر مرقس",
        "سفر لوقا",
        "سفر يوحنا",
        "سفر أعمال الرسل",
        "سفر رومية",
        "سفر كورنثوس الأولى",
        "سفر كورنثوس الثانية",
        "سفر غلاطية",
        "سفر أفسس",
        "سفر فيلبي",
        "سفر كولوسي",
        "سفر تسالونيكي الأولى",
        "سفر تسالونيكي الثانية",
        "سفر تيموثاوس الأولى",
        "سفر تيموثاوس الثانية",
        "سفر تيطس",
        "سفر فليمون",
        "سفر عبرانيين",
        "سفر يعقوب",
        "سفر بطرس الأولى",
        "سفر بطرس الثانية",
        "سفر يوحنا الأولى",
        "سفر يوحنا الثانية",
        "سفر يوحنا الثالثة",
        "سفر يهوذا",
        "سفر الرؤيا",
      ],
    };

    final books = selectedTestament != null
        ? allBooks[selectedTestament!]!
        : [];

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      initialValue: books.contains(value) ? value : null,
      items: books
          .map<DropdownMenuItem<String>>(
            (b) => DropdownMenuItem<String>(
              alignment: Alignment.centerRight,
              value: b,
              child: Text(
                b,
                textAlign: TextAlign.right,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? "من فضلك اختر السفر" : null,
    );
  }
}
