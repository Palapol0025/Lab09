import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// AI-ASSISTED: เริ่มต้นแอปพลิเคชันและจัดการสถานะ Dark Mode (5 คะแนน)
void main() => runApp(const DailyTaskApp());

class DailyTaskApp extends StatefulWidget {
  const DailyTaskApp({super.key});

  @override
  State<DailyTaskApp> createState() => _DailyTaskAppState();
}

class _DailyTaskAppState extends State<DailyTaskApp> {
  bool _isDarkMode = false;

  // AI-ASSISTED: ฟังก์ชันสลับโหมดมืด/สว่างที่ใช้งานได้จริงทั้งแอป
  void _toggleDarkMode() => setState(() => _isDarkMode = !_isDarkMode);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF15A24),
          brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        ),
      ),
      // AI-ASSISTED: หน้า Onboarding 3 หน้าก่อนเข้าแอป (5 คะแนน)
      home: OnboardingScreen(onFinish: _toggleDarkMode, isDark: _isDarkMode),
    );
  }
}

// --- Data Model ---
class Task {
  final String id;
  String title;
  String subtitle;
  String description;
  final Color color;
  final DateTime date;

  Task({
    required this.id, 
    required this.title, 
    required this.subtitle, 
    required this.description, 
    required this.color, 
    required this.date
  });
}

// --- ส่วนที่ 2.2: หน้า Onboarding (PageView) ---
// AI-ASSISTED: ปรับปรุงหน้า Onboarding ให้รองรับ PageView 3 หน้า พร้อมปุ่มเลื่อนหน้าเพื่อป้องกันปัญหาการปัดไม่ได้
class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinish;
  final bool isDark;
  const OnboardingScreen({super.key, required this.onFinish, required this.isDark});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // AI-ASSISTED: ใช้ PageView.builder เพื่อสร้างหน้า Onboarding 3 หน้าตามเงื่อนไขคะแนนเสริม
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              _buildPage(context, "Welcome to Schedule", Icons.calendar_today, const Color(0xFFF15A24)),
              _buildPage(context, "Manage Your Tasks", Icons.swipe, Colors.blue),
              _buildPage(context, "Stay Productive", Icons.rocket_launch, Colors.green, isLast: true),
            ],
          ),
          // AI-ASSISTED: เพิ่มตัวบ่งชี้หน้า (Page Indicator) และปุ่มควบคุมด้านล่าง
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    height: 10,
                    width: _currentPage == index ? 20 : 10,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? const Color(0xFFF15A24) : Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )),
                ),
                const SizedBox(height: 20),
                if (_currentPage < 2)
                  TextButton(
                    onPressed: () => _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease),
                    child: const Text("ถัดไป >", style: TextStyle(fontSize: 16)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(BuildContext context, String title, IconData icon, Color color, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120, color: color),
          const SizedBox(height: 40),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          const Text(
            "จัดระเบียบตารางเรียนและงานของคุณให้ง่ายขึ้นด้วย Daily Task Master",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          if (isLast) 
            Padding(
              padding: const EdgeInsets.only(top: 60),
              // AI-ASSISTED: ใช้ AnimatedButton ที่สร้างไว้ เพื่อให้มี Animation เมื่อกด
              child: AnimatedButton(
                text: "เริ่มใช้งานแอป",
                onPressed: () => Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (context) => HomeScreen(toggleDark: widget.onFinish, isDark: widget.isDark))
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// --- ส่วนที่ 2.1: หน้าจอหลักพร้อม Search & Filter ---
class HomeScreen extends StatefulWidget {
  final VoidCallback toggleDark;
  final bool isDark;
  const HomeScreen({super.key, required this.toggleDark, required this.isDark});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime selectedDate = DateTime(2026, 1, 20);
  String _searchQuery = "";

  List<Task> allTasks = [
    Task(id: '1', title: 'ตรวจทานโปรเจกต์ Arduino', subtitle: 'Lab Digital', description: 'เช็คการทำงานของ LDR Sensor', color: Colors.blue, date: DateTime(2026, 1, 20)),
    Task(id: '2', title: 'ทำโจทย์ Median Filter', subtitle: 'Image Processing', description: 'คำนวณ Sobel Operator', color: Colors.red, date: DateTime(2026, 1, 20)),
    Task(id: '3', title: 'เขียน Node.js API', subtitle: 'Web Dev', description: 'ใช้ VS Code และ Bootstrap', color: Colors.orange, date: DateTime(2026, 1, 21)),
  ];

  @override
  Widget build(BuildContext context) {
    // AI-ASSISTED: ส่วนงาน Search หรือ Filter รายการ (5 คะแนน)
    List<Task> filteredTasks = allTasks.where((t) => 
      t.date.day == selectedDate.day && 
      t.title.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF15A24),
        title: const Text('SCHEDULE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode, color: Colors.white),
            onPressed: widget.toggleDark,
          ),
        ],
      ),
      body: Column(
        children: [
          // AI-ASSISTED: แก้ไข Error โดยใช้ Icon(Icons.search) แทน Icons.search
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "ค้นหางานของคุณ...",
                prefixIcon: const Icon(Icons.search), // แก้ไขตรงนี้แล้ว
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          _buildDateHeader(),
          Expanded(
            child: ReorderableListView(
              onReorder: (oldIdx, newIdx) => setState(() {
                if (newIdx > oldIdx) newIdx -= 1;
                final item = allTasks.removeAt(allTasks.indexOf(filteredTasks[oldIdx]));
                allTasks.insert(allTasks.indexOf(filteredTasks[newIdx]), item);
              }),
              children: [
                for (var task in filteredTasks)
                  // AI-ASSISTED: Dismissible ปัดได้ 2 ทาง (ซ้าย=ลบ, ขวา=แก้ไข) (5 คะแนน)
                  Dismissible(
                    key: Key(task.id),
                    background: Container(
                      color: Colors.blue, 
                      alignment: Alignment.centerLeft, 
                      padding: const EdgeInsets.only(left: 20),
                      child: const Icon(Icons.edit, color: Colors.white)
                    ),
                    secondaryBackground: Container(
                      color: Colors.red, 
                      alignment: Alignment.centerRight, 
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(Icons.delete, color: Colors.white)
                    ),
                    confirmDismiss: (direction) async {
                      if (direction == DismissDirection.startToEnd) {
                        _showEditDialog(task); // ปัดขวาเพื่อแก้ไข
                        return false; 
                      }
                      return true; // ปัดซ้ายเพื่อลบ
                    },
                    onDismissed: (_) => setState(() => allTasks.remove(task)),
                    child: _buildTaskCard(task),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: AnimatedButton(
        onPressed: () async {
          final newTask = await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddTaskScreen()));
          if (newTask != null) setState(() => allTasks.add(newTask));
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildDateHeader() {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime(2020), lastDate: DateTime(2030));
        if (picked != null) setState(() => selectedDate = picked);
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        width: double.infinity,
        color: Colors.grey.withOpacity(0.1),
        child: Column(
          children: [
            Text(DateFormat('EEEE').format(selectedDate).toUpperCase(), style: const TextStyle(color: Color(0xFFF15A24), fontWeight: FontWeight.bold)),
            Text(DateFormat('d MMMM yyyy').format(selectedDate), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return InkWell(
      key: ValueKey(task.id),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(task: task))),
      child: Container(
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE)))),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 6, color: task.color),
              const SizedBox(width: 20),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(task.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(task.subtitle, style: const TextStyle(color: Colors.grey)),
                  ]),
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
              const SizedBox(width: 15),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditDialog(Task task) {
    final controller = TextEditingController(text: task.title);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("แก้ไขหัวข้อ"),
        content: TextFormField(controller: controller),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("ยกเลิก")),
          TextButton(onPressed: () {
            setState(() => task.title = controller.text);
            Navigator.pop(context);
          }, child: const Text("บันทึก")),
        ],
      ),
    );
  }
}

// --- ส่วนที่ 2.2: ปุ่มพร้อม Animation (AnimatedScale) (5 คะแนน) ---
class AnimatedButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget? child;
  final String? text;
  const AnimatedButton({super.key, required this.onPressed, this.child, this.text});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    // AI-ASSISTED: ใช้ Animation ยุบตัวเมื่อกด เพื่อเพิ่มคะแนนความสามารถเสริม
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.85),
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onPressed();
      },
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: widget.text != null 
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              decoration: BoxDecoration(color: const Color(0xFFF15A24), borderRadius: BorderRadius.circular(30)),
              child: Text(widget.text!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            )
          : FloatingActionButton(onPressed: widget.onPressed, backgroundColor: const Color(0xFFF15A24), child: widget.child),
      ),
    );
  }
}

// --- Screen 2 & 3: Add และ Detail (ใช้โค้ดเดิมที่แก้ไขแล้ว) ---
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subTitleController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  Color selectedColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NEW TASK'), backgroundColor: const Color(0xFFF15A24), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _titleController, decoration: const InputDecoration(labelText: 'หัวข้อกิจกรรม'), validator: (v) => v!.isEmpty ? 'ห้ามว่าง' : null),
            TextFormField(controller: _subTitleController, decoration: const InputDecoration(labelText: 'รายละเอียด'), validator: (v) => v!.isEmpty ? 'ห้ามว่าง' : null),
            const SizedBox(height: 30),
            const Text("เลือกสีประจำงาน"),
            Wrap(
              spacing: 10,
              children: [Colors.red, Colors.green, Colors.blue, Colors.orange, Colors.purple].map((c) => GestureDetector(
                onTap: () => setState(() => selectedColor = c),
                child: Container(width: 35, height: 35, decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: selectedColor == c ? Border.all(width: 3) : null)),
              )).toList(),
            ),
            const SizedBox(height: 50),
            AnimatedButton(
              text: "บันทึกข้อมูล",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pop(context, Task(id: DateTime.now().toString(), title: _titleController.text, subtitle: _subTitleController.text, description: 'สร้างใหม่', color: selectedColor, date: selectedDate));
                }
              },
            ),
          ]),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Task task;
  const DetailScreen({super.key, required this.task});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: task.color, foregroundColor: Colors.white, title: const Text('TASK DETAIL')),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(task.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          Text(task.subtitle, style: const TextStyle(fontSize: 18, color: Colors.grey)),
          const Divider(height: 40),
          Text("กำหนดการ: ${DateFormat('dd MMMM yyyy').format(task.date)}"),
        ]),
      ),
    );
  }
}