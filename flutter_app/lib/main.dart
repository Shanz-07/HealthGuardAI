// ignore_for_file: deprecated_member_use, duplicate_ignore, use_build_context_synchronously, sort_child_properties_last, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

// ---------- MAIN APP ----------
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HEALTHGUARD AI',
      themeMode: _themeMode,
      theme: ThemeData.light().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 18, 97, 88),
          brightness: Brightness.light,
        ),
        // ignore: deprecated_member_use
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 18, 97, 88),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: MyHomePage(
        title: 'HEALTH GUARD AI',
        onToggleTheme: _toggleTheme,
        themeMode: _themeMode,
      ),
    );
  }
}

// ---------- HOME PAGE ----------
class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.onToggleTheme,
    required this.themeMode,
  });

  final String title;
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final Map<String, String> _employees = {"4421": "Rehan@123"};

  @override
  void dispose() {
    _employeeIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _loginEmployee() {
    String employeeId = _employeeIdController.text.trim();
    String password = _passwordController.text.trim();

    if (_employees.containsKey(employeeId) &&
        _employees[employeeId] == password) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => EmployeeDashboard(
            employeeId: employeeId,
            themeMode: widget.themeMode,
            onToggleTheme: widget.onToggleTheme,
          ),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Login Failed"),
          content: const Text("Invalid Volunteer ID or Password."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }
  }

  void _loginCitizen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => CitizenDashboard(
          themeMode: widget.themeMode,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                colorScheme.primary.withOpacity(0.95),
                colorScheme.primary.withOpacity(0.30),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48),
                  Text(
                    widget.title,
                    style: TextStyle(
                      color: colorScheme.onPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      widget.themeMode == ThemeMode.dark
                          ? Icons.light_mode
                          : Icons.dark_mode,
                      color: colorScheme.onPrimary,
                    ),
                    onPressed: widget.onToggleTheme,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: colorScheme.onPrimary.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.health_and_safety,
                            size: 72,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Welcome',
                        style: TextStyle(
                          color: colorScheme.onPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Health Guard AI — Monitoring water & patient reports',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: colorScheme.onPrimary.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Login Card
                      Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildInputField(
                                controller: _employeeIdController,
                                label: 'Volunteer ID',
                                hint: 'Enter Volunteer id',
                                icon: Icons.badge,
                                colorScheme: colorScheme,
                              ),
                              const SizedBox(height: 12),
                              _buildInputField(
                                controller: _passwordController,
                                label: 'Password',
                                hint: 'Enter password',
                                icon: Icons.lock,
                                obscure: true,
                                colorScheme: colorScheme,
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: _loginEmployee,
                                      icon: const Icon(Icons.login),
                                      label: const Text('Volunteer Login'),
                                      style: ElevatedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        minimumSize: const Size(0, 48),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _loginCitizen,
                                      icon: const Icon(Icons.person),
                                      label: const Text('Citizen Login'),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        side: BorderSide(
                                          color: colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    String? hint,
    IconData? icon,
    bool obscure = false,
    required ColorScheme colorScheme,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: TextStyle(color: colorScheme.onSurface),
      decoration: InputDecoration(
        prefixIcon: icon != null ? Icon(icon) : null,
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// ---------- COMMON MODELS ----------
class ChartData {
  final DateTime time;
  final double value;
  ChartData(this.time, this.value);
}

// ---------- EMPLOYEE DASHBOARD ----------
class EmployeeDashboard extends StatefulWidget {
  final String employeeId;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const EmployeeDashboard({
    super.key,
    required this.employeeId,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<EmployeeDashboard> createState() => _EmployeeDashboardState();
}

class _EmployeeDashboardState extends State<EmployeeDashboard> {
  bool showLiveGraphs = false;

  final List<String> villages = [
    "Sonitpur",
    "Kamrup",
    "Pherzawl",
    "Jampuihills",
    "Lakhuti",
    "Dhubri",
  ];

  final Map<String, List<ChartData>> phData = {};
  final Map<String, List<ChartData>> turbidityData = {};
  final Map<String, double> lastPH = {};
  final Map<String, double> lastTurbidity = {};

  MqttServerClient? client;

  @override
  void initState() {
    super.initState();
    for (var v in villages) {
      phData[v] = [];
      turbidityData[v] = [];
      lastPH[v] = 7.0;
      lastTurbidity[v] = 0.0;
    }
    _connectMQTT();
  }

  Future<void> _connectMQTT() async {
    final mqttServer = "d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud";
    final mqttUser = "hivemq.webclient.1757931978266";
    final mqttPass = ";:8<c?D0lIdj91kAaBJC";

    client = MqttServerClient(
      mqttServer,
      'employee_client_${DateTime.now().millisecondsSinceEpoch}',
    );
    client!.port = 8883;
    client!.secure = true;
    client!.logging(on: false);
    client!.keepAlivePeriod = 20;

    client!.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(
          'employee_client_${DateTime.now().millisecondsSinceEpoch}',
        )
        .startClean()
        .authenticateAs(mqttUser, mqttPass);

    try {
      await client!.connect();
      for (var village in villages) {
        client!.subscribe("$village/sensordata", MqttQos.atMostOnce);
      }

      client!.updates!.listen((c) {
        final recMess = c[0].payload as MqttPublishMessage;
        final message = MqttPublishPayload.bytesToStringAsString(
          recMess.payload.message,
        );

        String village = c[0].topic.split("/")[0];
        List<String> parts = message.split(",");

        double pH = 7.0;
        double turbidity = 0.0;
        try {
          pH = double.parse(parts[0].split("=")[1]);
          turbidity = double.parse(parts[1].split("=")[1]);
        } catch (e) {
          // parsing error - ignore malformed
        }

        setState(() {
          lastPH[village] = pH;
          lastTurbidity[village] = turbidity;

          phData[village]!.add(ChartData(DateTime.now(), pH));
          turbidityData[village]!.add(ChartData(DateTime.now(), turbidity));

          phData[village]!.removeWhere(
            (d) => d.time.isBefore(
              DateTime.now().subtract(const Duration(seconds: 60)),
            ),
          );
          turbidityData[village]!.removeWhere(
            (d) => d.time.isBefore(
              DateTime.now().subtract(const Duration(seconds: 60)),
            ),
          );
        });
      });
    } catch (e) {
      debugPrint("MQTT Connection failed: $e");
      client?.disconnect();
    }
  }

  @override
  void dispose() {
    client?.disconnect();
    super.dispose();
  }

  Color getPHColor(double pH) =>
      (pH < 5 || pH > 10) ? Colors.red : Colors.green;
  Color getTurbidityColor(double turbidity) =>
      turbidity > 5 ? Colors.orange : Colors.blue;

  int _selectedIndex = 0;

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      setState(() {
        showLiveGraphs = !showLiveGraphs;
      });
    } else if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PatientRecordPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        title: Text("Welcome Volunteer ${widget.employeeId}"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => MyHomePageWrapper(
                  themeMode: widget.themeMode,
                  onToggleTheme: widget.onToggleTheme,
                ),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: showLiveGraphs
            ? ListView.builder(
                itemCount: villages.length,
                itemBuilder: (context, index) {
                  final village = villages[index];
                  return _villageCard(village, colorScheme);
                },
              )
            : Center(
                child: Text(
                  'Tap "Live Sensor Data" below to show real-time graphs',
                  style: TextStyle(
                    color: colorScheme.onBackground.withOpacity(0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: "Live Sensor Data",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add_alt),
            label: "Patient Records",
          ),
        ],
      ),
    );
  }

  Widget _villageCard(String village, ColorScheme colorScheme) {
    final pH = lastPH[village] ?? 7.0;
    final turb = lastTurbidity[village] ?? 0.0;
    final unsafePH = pH < 5 || pH > 10;
    final highTurb = turb > 5;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  village,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    if (unsafePH)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Unsafe pH',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    const SizedBox(width: 8),
                    if (highTurb)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orangeAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'High Turbidity',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'pH: ${pH.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: 140,
              child: SfCartesianChart(
                primaryXAxis: DateTimeAxis(dateFormat: null),
                primaryYAxis: NumericAxis(minimum: 0, maximum: 14),
                series: <LineSeries<ChartData, DateTime>>[
                  LineSeries<ChartData, DateTime>(
                    dataSource: phData[village]!,
                    xValueMapper: (ChartData d, _) => d.time,
                    yValueMapper: (ChartData d, _) => d.value,
                    color: getPHColor(pH),
                    markerSettings: const MarkerSettings(isVisible: true),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Turbidity: ${turb.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: 140,
              child: SfCartesianChart(
                primaryXAxis: DateTimeAxis(),
                primaryYAxis: NumericAxis(minimum: 0),
                series: <LineSeries<ChartData, DateTime>>[
                  LineSeries<ChartData, DateTime>(
                    dataSource: turbidityData[village]!,
                    xValueMapper: (ChartData d, _) => d.time,
                    yValueMapper: (ChartData d, _) => d.value,
                    color: getTurbidityColor(turb),
                    markerSettings: const MarkerSettings(isVisible: true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- LIVE SENSOR PAGE ----------
class LiveSensorPage extends StatefulWidget {
  const LiveSensorPage({super.key});

  @override
  State<LiveSensorPage> createState() => _LiveSensorPageState();
}

class _LiveSensorPageState extends State<LiveSensorPage> {
  MqttServerClient? client;

  final List<String> villages = [
    "Sonitpur",
    "Kamrup",
    "Pherzawl",
    "Jampuihills",
    "Lakhuti",
    "Dhubri",
  ];

  final String mqttServer =
      "d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud";
  final int mqttPort = 8883;
  final String mqttUser = "hivemq.webclient.1757931978266";
  final String mqttPass = ";:8<c?D0lIdj91kAaBJC";

  final List<String> topics = [
    "Sonitpur/sensordata",
    "Kamrup/sensordata",
    "Pherzawl/sensordata",
    "Jampuihills/sensordata",
    "Lakhuti/sensordata",
    "Dhubri/sensordata",
  ];

  Map<String, List<ChartData>> phData = {};
  Map<String, List<ChartData>> turbidityData = {};
  Map<String, double> lastPH = {};
  Map<String, double> lastTurbidity = {};

  @override
  void initState() {
    super.initState();
    for (var v in villages) {
      phData[v] = [];
      turbidityData[v] = [];
      lastPH[v] = 7.0;
      lastTurbidity[v] = 0.0;
    }
    _connectMQTT();
  }

  Future<void> _connectMQTT() async {
    client = MqttServerClient(
      mqttServer,
      'flutter_client_${DateTime.now().millisecondsSinceEpoch}',
    );
    client!.port = mqttPort;
    client!.secure = true;
    client!.logging(on: false);
    client!.keepAlivePeriod = 20;

    client!.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(
          'flutter_client_${DateTime.now().millisecondsSinceEpoch}',
        )
        .startClean()
        .authenticateAs(mqttUser, mqttPass);

    try {
      await client!.connect();
      debugPrint("MQTT Connected");

      for (var t in topics) {
        client!.subscribe(t, MqttQos.atMostOnce);
      }

      client!.updates!.listen((c) {
        final recMess = c[0].payload as MqttPublishMessage;
        final message = MqttPublishPayload.bytesToStringAsString(
          recMess.payload.message,
        );

        String village = c[0].topic.split("/")[0];
        List<String> parts = message.split(",");
        double pH = 7.0;
        double turbidity = 0.0;
        try {
          pH = double.parse(parts[0].split("=")[1]);
          turbidity = double.parse(parts[1].split("=")[1]);
        } catch (e) {
          // ignore
        }

        setState(() {
          lastPH[village] = pH;
          lastTurbidity[village] = turbidity;

          phData[village]!.add(ChartData(DateTime.now(), pH));
          turbidityData[village]!.add(ChartData(DateTime.now(), turbidity));

          phData[village]!.removeWhere(
            (d) => d.time.isBefore(
              DateTime.now().subtract(const Duration(seconds: 60)),
            ),
          );
          turbidityData[village]!.removeWhere(
            (d) => d.time.isBefore(
              DateTime.now().subtract(const Duration(seconds: 60)),
            ),
          );
        });
      });
    } catch (e) {
      debugPrint("MQTT Connection failed: $e");
      client!.disconnect();
    }
  }

  @override
  void dispose() {
    client?.disconnect();
    super.dispose();
  }

  Color getPHColor(double pH) {
    return (pH < 5 || pH > 10) ? Colors.red : Colors.green;
  }

  Color getTurbidityColor(double turbidity) {
    return turbidity > 5 ? Colors.orange : Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Sensor Data"),
        backgroundColor: colorScheme.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: villages.map((village) {
          bool unsafePH = lastPH[village]! < 5 || lastPH[village]! > 10;
          bool highTurbidity = lastTurbidity[village]! > 5;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        village,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          if (unsafePH)
                            Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                '⚠️ Unsafe pH!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (highTurbidity)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orangeAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                '⚠️ High Turbidity!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'pH: ${lastPH[village]!.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: 150,
                    child: SfCartesianChart(
                      primaryXAxis: DateTimeAxis(),
                      primaryYAxis: NumericAxis(minimum: 0, maximum: 14),
                      series: <LineSeries<ChartData, DateTime>>[
                        LineSeries<ChartData, DateTime>(
                          dataSource: phData[village]!,
                          xValueMapper: (ChartData d, _) => d.time,
                          yValueMapper: (ChartData d, _) => d.value,
                          color: getPHColor(lastPH[village]!),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Turbidity: ${lastTurbidity[village]!.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: 150,
                    child: SfCartesianChart(
                      primaryXAxis: DateTimeAxis(),
                      primaryYAxis: NumericAxis(minimum: 0),
                      series: <LineSeries<ChartData, DateTime>>[
                        LineSeries<ChartData, DateTime>(
                          dataSource: turbidityData[village]!,
                          xValueMapper: (ChartData d, _) => d.time,
                          yValueMapper: (ChartData d, _) => d.value,
                          color: getTurbidityColor(lastTurbidity[village]!),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ---------- PATIENT RECORD PAGE ----------
class PatientRecordPage extends StatefulWidget {
  const PatientRecordPage({super.key});

  @override
  State<PatientRecordPage> createState() => _PatientRecordPageState();
}

class _PatientRecordPageState extends State<PatientRecordPage> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _villageController = TextEditingController();
  final _diseaseController = TextEditingController();
  final _severityController = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _villageController.dispose();
    _diseaseController.dispose();
    _severityController.dispose();
    super.dispose();
  }

  Future<void> _submitPatient() async {
    setState(() {
      _submitting = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://mohdnouman.pythonanywhere.com/add_patient'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "name": _nameController.text,
          "age": int.tryParse(_ageController.text) ?? 0,
          "village": _villageController.text,
          "disease": _diseaseController.text,
          "severity": _severityController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['alert'] != "") {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Alert!"),
              content: Text(data['alert']),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Patient record added successfully!")),
          );
          _nameController.clear();
          _ageController.clear();
          _villageController.clear();
          _diseaseController.clear();
          _severityController.clear();
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${response.statusCode}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error submitting: $e")));
    }

    setState(() {
      _submitting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Records"),
        backgroundColor: colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _labelledField('Patient Name', controller: _nameController),
            const SizedBox(height: 10),
            _labelledField(
              'Age',
              controller: _ageController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Village',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _villageController.text.isEmpty
                      ? null
                      : _villageController.text,
                  items: const [
                    DropdownMenuItem(value: "Lakhuti", child: Text("Lakhuti")),
                    DropdownMenuItem(
                      value: "Jampuihills",
                      child: Text("Jampuihills"),
                    ),
                    DropdownMenuItem(
                      value: "Sonitpur",
                      child: Text("Sonitpur"),
                    ),
                    DropdownMenuItem(value: "Kamrup", child: Text("Kamrup")),
                    DropdownMenuItem(
                      value: "Pherzawl",
                      child: Text("Pherzawl"),
                    ),
                    DropdownMenuItem(value: "Dhubri", child: Text("Dhubri")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _villageController.text = value!;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            _labelledField('Disease', controller: _diseaseController),
            const SizedBox(height: 10),
            _labelledField('Severity', controller: _severityController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitting ? null : _submitPatient,
              child: _submitting
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Submit'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _labelledField(
    String label, {
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }
}

class CitizenDashboard extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const CitizenDashboard({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<CitizenDashboard> createState() => _CitizenDashboardState();
}

class _CitizenDashboardState extends State<CitizenDashboard> {
  int _selectedIndex = 0;

  final List<String> villages = [
    "Sonitpur",
    "Kamrup",
    "Pherzawl",
    "Jampuihills",
    "Lakhuti",
    "Dhubri",
  ];

  Map<String, double> lastPH = {};
  Map<String, double> lastTurbidity = {};

  MqttServerClient? client;

  @override
  void initState() {
    super.initState();
    for (var v in villages) {
      lastPH[v] = 7.0;
      lastTurbidity[v] = 0.0;
    }
    _connectMQTT();
  }

  Future<void> _connectMQTT() async {
    const mqttServer = "d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud";
    const mqttUser = "hivemq.webclient.1757931978266";
    const mqttPass = ";:8<c?D0lIdj91kAaBJC";

    client = MqttServerClient(
      mqttServer,
      'citizen_client_${DateTime.now().millisecondsSinceEpoch}',
    );
    client!.port = 8883;
    client!.secure = true;
    client!.logging(on: false);
    client!.keepAlivePeriod = 20;

    client!.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(
          'citizen_client_${DateTime.now().millisecondsSinceEpoch}',
        )
        .startClean()
        .authenticateAs(mqttUser, mqttPass);

    try {
      await client!.connect();
      debugPrint("MQTT Connected for Citizen Dashboard");

      for (var village in villages) {
        client!.subscribe("$village/sensordata", MqttQos.atMostOnce);
      }

      client!.updates!.listen((c) {
        final recMess = c[0].payload as MqttPublishMessage;
        final message = MqttPublishPayload.bytesToStringAsString(
          recMess.payload.message,
        );

        String village = c[0].topic.split("/")[0];
        List<String> parts = message.split(",");
        double pH = 7.0;
        double turbidity = 0.0;

        try {
          pH = double.parse(parts[0].split("=")[1]);
          turbidity = double.parse(parts[1].split("=")[1]);
        } catch (e) {
          // ignore malformed
        }

        setState(() {
          lastPH[village] = pH;
          lastTurbidity[village] = turbidity;
        });
      });
    } catch (e) {
      debugPrint("MQTT Connection failed: $e");
      client?.disconnect();
    }
  }

  @override
  void dispose() {
    client?.disconnect();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final List<Widget> _pages = [
      SafeWaterPage(
        villageWaterData: lastPH,
        villageTurbidityData: lastTurbidity,
      ),
      const PatientReportsDashboard(),
      const EducationalModulePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Citizen Dashboard"),
        backgroundColor: colorScheme.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => MyHomePageWrapper(
                  themeMode: widget.themeMode,
                  onToggleTheme: widget.onToggleTheme,
                ),
              ),
            );
          },
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop),
            label: "Water Safety",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Patient Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Health Awareness",
          ),
        ],
      ),
    );
  }
}

class SafeWaterPage extends StatelessWidget {
  final Map<String, double> villageWaterData;
  final Map<String, double> villageTurbidityData;

  const SafeWaterPage({
    super.key,
    required this.villageWaterData,
    required this.villageTurbidityData,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: villageWaterData.keys.map((village) {
        final ph = villageWaterData[village]!;
        final turbidity = villageTurbidityData[village]!;

        String phStatus = "";
        if (ph < 5) phStatus = "pH is low";
        if (ph > 9) phStatus = "pH is high";

        String turbidityStatus = "";
        if (turbidity > 1) turbidityStatus = "High turbidity";

        bool isSafe = ph >= 5 && ph <= 9 && turbidity <= 1;

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(village),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (phStatus.isNotEmpty)
                  Text(phStatus, style: const TextStyle(color: Colors.red)),
                if (turbidityStatus.isNotEmpty)
                  Text(
                    turbidityStatus,
                    style: const TextStyle(color: Colors.red),
                  ),
                Text(
                  isSafe
                      ? "Water is safe to drink"
                      : "Water is unsafe to drink",
                  style: TextStyle(
                    color: isSafe ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ---------- EDUCATIONAL MODULE PAGE ----------
class EducationalModulePage extends StatelessWidget {
  const EducationalModulePage({super.key});

  final List<Map<String, String>> modules = const [
    {
      "title": "Water Safety",
      "content":
          "Always drink water that is boiled, filtered, or treated. Avoid stagnant water.",
    },
    {
      "title": "Hand Hygiene",
      "content":
          "Wash hands with soap and water before eating and after using the toilet.",
    },
    {
      "title": "Common Diseases",
      "content":
          "Be aware of symptoms like diarrhea, fever, vomiting. Seek medical attention early.",
    },
    {
      "title": "Preventive Measures",
      "content":
          "Ensure proper sanitation, clean utensils, and avoid stagnant water.",
    },
    {
      "title": "Community Reporting",
      "content":
          "Report unsafe water sources or illness symptoms to local health authorities or via the app.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: modules.length,
      itemBuilder: (context, index) {
        final module = modules[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ExpansionTile(
            title: Text(
              module["title"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(module["content"]!),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------- SMALL WRAPPER TO RETURN HOME ----------
class MyHomePageWrapper extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const MyHomePageWrapper({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return MyHomePage(
      title: 'HEALTH GUARD AI',
      onToggleTheme: onToggleTheme,
      themeMode: themeMode,
    );
  }
}

// ---------- PATIENT REPORT DASHBOARD ----------
class PatientReportsDashboard extends StatelessWidget {
  const PatientReportsDashboard({super.key});

  final List<String> villages = const [
    "Sonitpur",
    "Kamrup",
    "Pherzawl",
    "Jampuihills",
    "Lakhuti",
    "Dhubri",
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Reports by Village"),
        backgroundColor: colorScheme.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: villages.map((village) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VillagePatientReportPage(village: village),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(village),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class VillagePatientReportPage extends StatefulWidget {
  final String village;
  const VillagePatientReportPage({super.key, required this.village});

  @override
  State<VillagePatientReportPage> createState() =>
      _VillagePatientReportPageState();
}

class _VillagePatientReportPageState extends State<VillagePatientReportPage> {
  List<Map<String, dynamic>> reports = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchReports();
  }

  Future<void> fetchReports() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://mohdnouman.pythonanywhere.com/get_patient_reports?village=${widget.village}',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        setState(() {
          reports = data.map((e) => e as Map<String, dynamic>).toList();
          loading = false;
        });
      } else {
        setState(() {
          loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${response.statusCode}")),
        );
      }
    } catch (e) {
      setState(() {
        loading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
    }
  }

  Color getColor(int cases) {
    if (cases > 9) return Colors.red;
    if (cases >= 5) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.village} Patient Reports")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : reports.isEmpty
          ? const Center(child: Text("No patient reports available."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reports.length,
              itemBuilder: (context, index) {
                final report = reports[index];
                final cases = report['cases'] as int;
                final disease = report['disease'] as String;

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: getColor(cases).withOpacity(0.18),
                  child: ListTile(
                    leading: Icon(Icons.warning, color: getColor(cases)),
                    title: Text(disease),
                    trailing: Text(
                      "$cases cases",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: getColor(cases),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// ---------- UTIL COLORS ----------
Color getPHColor(double pH) => (pH < 5 || pH > 10) ? Colors.red : Colors.green;
Color getTurbidityColor(double turbidity) =>
    turbidity > 5 ? Colors.orange : Colors.blue;
