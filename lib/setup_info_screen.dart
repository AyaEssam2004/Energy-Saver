import 'package:flutter/material.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController _lastBillController = TextEditingController();
  final TextEditingController _targetBillController = TextEditingController();

  final TextEditingController _deviceNameController = TextEditingController();
  final TextEditingController _deviceTypeController = TextEditingController();
  final TextEditingController _deviceSizeController = TextEditingController();
  final TextEditingController _deviceCountController = TextEditingController();
  final TextEditingController _deviceHoursController = TextEditingController();

  List<Map<String, String>> devices = [];

  void _addDevice() {
    setState(() {
      devices.add({
        "name": _deviceNameController.text,
        "type": _deviceTypeController.text,
        "size": _deviceSizeController.text,
        "count": _deviceCountController.text,
        "hours": _deviceHoursController.text,
      });
      _deviceNameController.clear();
      _deviceTypeController.clear();
      _deviceSizeController.clear();
      _deviceCountController.clear();
      _deviceHoursController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.green],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Let's setup your profile ⚡",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // last bill
                _buildTextField(
                  controller: _lastBillController,
                  label: "Last month bill (EGP)",
                  icon: Icons.receipt,
                ),
                const SizedBox(height: 15),

                // target bill
                _buildTextField(
                  controller: _targetBillController,
                  label: "Target bill amount (EGP)",
                  icon: Icons.savings,
                ),
                const SizedBox(height: 25),

                Text(
                  "Add your devices 🔌",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                _buildTextField(
                  controller: _deviceNameController,
                  label: "Device Name (e.g. Fridge, Fan)",
                  icon: Icons.devices,
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller: _deviceTypeController,
                  label: "Device Type (e.g. Toshiba, Fresh) ",
                  icon: Icons.category,
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller: _deviceSizeController,
                  label: "Device Size (Small / Large)",
                  icon: Icons.straighten,
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller: _deviceCountController,
                  label: "Device Count",
                  icon: Icons.confirmation_number,
                ),
                const SizedBox(height: 10),

                _buildTextField(
                  controller: _deviceHoursController,
                  label: "Usage hours per day",
                  icon: Icons.timer,
                ),
                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: _addDevice,
                  icon: const Icon(Icons.add),
                  label: const Text("Add Device"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Show devices list
                if (devices.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Devices you added:",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: devices.length,
                        itemBuilder: (context, index) {
                          final device = devices[index];
                          return Card(
                            color: Colors.white.withOpacity(0.9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              leading: const Icon(
                                Icons.devices,
                                color: Colors.deepPurple,
                              ),
                              title: Text(device["name"] ?? ""),
                              subtitle: Text(
                                "Type: ${device["type"]}, Size: ${device["size"]}, Count: ${device["count"]}, Hours: ${device["hours"]}",
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, "/home");
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Save"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.2),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white),
        prefixIcon: Icon(icon, color: Colors.white),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
