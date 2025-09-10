import 'package:flutter/material.dart';
import 'user_prefs.dart';

class SetupInfoScreen extends StatefulWidget {
  const SetupInfoScreen({super.key});

  @override
  State<SetupInfoScreen> createState() => _SetupInfoScreenState();
}

class _SetupInfoScreenState extends State<SetupInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _avgBillController = TextEditingController();
  final TextEditingController _lastBillController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();

  String? _meterType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("إعداد البيانات"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "دخل بياناتك عشان نقدر نعملك خطة توفير:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),

              // متوسط الفاتورة
              TextFormField(
                controller: _avgBillController,
                decoration: const InputDecoration(
                  labelText: "متوسط الفاتورة الشهرية (جنيه)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "من فضلك دخل متوسط الفاتورة" : null,
              ),
              const SizedBox(height: 15),

              // آخر فاتورة
              TextFormField(
                controller: _lastBillController,
                decoration: const InputDecoration(
                  labelText: "قيمة آخر فاتورة (جنيه)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "من فضلك دخل قيمة آخر فاتورة" : null,
              ),
              const SizedBox(height: 15),

              // نوع العداد
              DropdownButtonFormField<String>(
                value: _meterType,
                decoration: const InputDecoration(
                  labelText: "نوع العداد",
                  border: OutlineInputBorder(),
                ),
                items: ["ديجيتال", "أنالوج", "كارت"]
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _meterType = val;
                  });
                },
                validator: (value) => value == null ? "اختار نوع العداد" : null,
              ),
              const SizedBox(height: 15),

              // الميزانية المستهدفة
              TextFormField(
                controller: _budgetController,
                decoration: const InputDecoration(
                  labelText: "الميزانية اللي عايز توصلها (جنيه)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "دخل الميزانية المطلوبة" : null,
              ),
              const SizedBox(height: 30),

              // زرار التالي
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await UserPrefs.setSetupDone(true);
                      Navigator.pushReplacementNamed(context, "/home");
                    }
                  },
                  child: const Text(
                    "التالي",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
