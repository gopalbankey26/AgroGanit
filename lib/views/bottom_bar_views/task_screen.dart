import 'package:flutter/material.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  bool isListView = true;

  final List<Map<String, dynamic>> todayTasks = [
    {
      'title': 'Irrigation - Wheat Field',
      'time': '6:00 AM - 8:00 AM',
      'priority': 'Medium',
      'color': Colors.yellow.shade100,
      'icon': Icons.water_drop,
    },
    {
      'title': 'Check Seedling Growth',
      'time': '9:00 AM - 10:30 AM',
      'location': 'East Field',
      'priority': 'High',
      'color': Colors.red.shade100,
      'icon': Icons.high_quality,
    },
  ];

  final List<Map<String, dynamic>> upcomingTasks = [
    {
      'title': 'Apply Fertilizer - Potato Field',
      'date': 'June 2, 2025',
      'time': '8:00 AM',
      'priority': 'Low',
      'color': Colors.green.shade100,
      'icon': Icons.medical_services,
    },
    {
      'title': 'Pest Control - Rice Field',
      'date': 'June 3, 2025',
      'time': '7:30 AM',
      'priority': 'Medium',
      'color': Colors.yellow.shade100,
      'icon': Icons.bug_report,
    },
    {
      'title': 'Harvest - Tomato Greenhouse',
      'date': 'June 5, 2025',
      'time': '6:00 AM',
      'priority': 'High',
      'color': Colors.red.shade100,
      'icon': Icons.content_cut,
    },
  ];

  final List<Map<String, dynamic>> completedTasks = [
    {
      'title': 'Irrigation - Corn Field',
      'date': 'May 31, 2025',
      'assignee': 'You',
      'icon': Icons.water_drop,
    },
    {
      'title': 'Equipment Maintenance',
      'date': 'May 30, 2025',
      'assignee': 'John',
      'icon': Icons.build,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {},
        ),
        title: const Text('Tasks1'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Search", style: TextStyle(fontSize: 18)),
                      TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.search))),
                      const SizedBox(height: 16),
                      const Text("Recent Searches"),
                      ListTile(title: Text("Irrigation")),
                      ListTile(title: Text("Fertilizer")),
                      ListTile(title: Text("Wheat field")),
                    ],
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Filter Tasks", style: TextStyle(fontSize: 18)),
                            IconButton(icon: Icon(Icons.close), onPressed: Navigator.of(context).pop),
                          ],
                        ),
                        const Divider(),
                        const Text("Task Status", style: TextStyle(fontWeight: FontWeight.bold)),
                        CheckboxListTile(title: Text("Upcoming"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("In Progress"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Completed"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Overdue"), value: false, onChanged: (_) {}),
                        const SizedBox(height: 16),
                        const Text("Priority", style: TextStyle(fontWeight: FontWeight.bold)),
                        CheckboxListTile(title: Text("High"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Medium"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Low"), value: true, onChanged: (_) {}),
                        const SizedBox(height: 16),
                        const Text("Field/Location", style: TextStyle(fontWeight: FontWeight.bold)),
                        CheckboxListTile(title: Text("Wheat Field"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Rice Field"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Potato Field"), value: true, onChanged: (_) {}),
                        CheckboxListTile(title: Text("Tomato Greenhouse"), value: true, onChanged: (_) {}),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.check),
                          label: Text("Apply Filters"),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: ListView(
          children: [
            // View Switcher
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isListView ? Colors.white : Colors.grey[200],
                        foregroundColor: isListView ? const Color(0xFF2E7D32) : Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      onPressed: () => setState(() => isListView = true),
                      child: const Text("List View"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !isListView ? Colors.white : Colors.grey[200],
                        foregroundColor: !isListView ? const Color(0xFF2E7D32) : Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      onPressed: () => setState(() => isListView = false),
                      child: const Text("Calendar"),
                    ),
                  ),
                ],
              ),
            ),

            if (isListView)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Today's Tasks (June 1)", style: TextStyle(fontWeight: FontWeight.bold)),
                        TextButton(onPressed: () {}, child: const Text("View All")),
                      ],
                    ),
                    ...todayTasks.map((task) => TaskCard(task: task)).toList(),
                  ],
                ),
              ),

            if (!isListView)
              const CalendarGrid(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Upcoming Tasks", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ...upcomingTasks.map((task) => TaskCard(task: task)).toList(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Completed Tasks", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ...completedTasks.map((task) => TaskCard(task: task, completed: true)).toList(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF2E7D32),
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => AddTaskModal(),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("Add Task"),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.grass), label: "Advisory"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
        ],
      ),
    );
  }
}

class AddTaskModal extends StatefulWidget {
  const AddTaskModal({Key? key}) : super(key: key);

  @override
  State<AddTaskModal> createState() => _AddTaskModalState();
}

class _AddTaskModalState extends State<AddTaskModal> {
  late TextEditingController taskNameController;
  String selectedCategory = 'irrigation';
  String selectedPriority = 'low';
  String selectedLocation = '';
  bool recurring = false;
  bool notifyCall = false;
  bool notifySMS = true;

  @override
  void initState() {
    taskNameController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    taskNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("New Task", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            TextFormField(controller: taskNameController, decoration: InputDecoration(labelText: "Task Name *")),
            const SizedBox(height: 16),
            const Text("Start Date & Time *"),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "Date",
                      prefixIcon: Icon(Icons.calendar_today),
                    ),
                    onTap: () async {
                      final date = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2024), lastDate: DateTime(2030));
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "Time",
                      prefixIcon: Icon(Icons.access_time),
                    ),
                    onTap: () async {
                      final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Task Category *"),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                categoryOption("Irrigation", Icons.water_drop, "irrigation"),
                categoryOption("Fertilization", Icons.medical_services, "fertilization"),
                categoryOption("Harvesting", Icons.content_cut, "harvesting"),
                categoryOption("Planting", Icons.high_quality, "planting"),
                categoryOption("Maintenance", Icons.build, "maintenance"),
                categoryOption("Other", Icons.add, "other"),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Priority Level *"),
            Row(
              children: ["low", "medium", "high"].map((prio) {
                final isSelected = selectedPriority == prio;
                return Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        selectedPriority = prio;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isSelected ? const Color(0xFF2E7D32) : Colors.grey),
                        color: isSelected ? Colors.green[50] : Colors.white,
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            margin: const EdgeInsets.only(bottom: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: prio == "low" ? Colors.green : prio == "medium" ? Colors.yellow : Colors.red,
                                width: 2,
                              ),
                            ),
                          ),
                          Text(prio.capitalize()),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text("Field / Location *"),
            DropdownButtonFormField<String>(
              hint: const Text("Select field or location"),
              value: selectedLocation.isNotEmpty ? selectedLocation : null,
              items: ["Wheat Field", "Rice Field", "Potato Field", "Tomato Greenhouse"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedLocation = val!;
                });
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text("Create Task"),
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryOption(String name, IconData icon, String category) {
    final isSelected = selectedCategory == category;
    return InkWell(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: isSelected ? const Color(0xFF2E7D32) : Colors.grey),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.1) : Colors.white,
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: category == "planting"
                    ? const Color(0xFF2E7D32).withOpacity(0.2)
                    : Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Center(child: Icon(icon, color: category == "planting" ? const Color(0xFF2E7D32) : Colors.grey)),
            ),
            const SizedBox(height: 8),
            Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

extension on String {
  String capitalize() => length > 0 ? this[0].toUpperCase() + substring(1) : "";
}


class TaskCard extends StatelessWidget {
  final Map<String, dynamic> task;
  final bool completed;

  const TaskCard({Key? key, required this.task, this.completed = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF2E7D32).withOpacity(0.1),
                  child: Icon(
                    task['icon'],
                    color: completed ? Colors.grey : const Color(0xFF2E7D32),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(task['title'], style: completed ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
                          Chip(
                            label: Text(task['priority'] ?? ''),
                            backgroundColor: task['color'],
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16),
                    const SizedBox(width: 4),
                    Text(task['time'] ?? task['date'] ?? '', style: const TextStyle(fontSize: 12)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 4),
                    Text(task['location'] ?? '', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
            if (!completed)
              const Divider(),
            if (!completed)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check),
                    label: const Text("Mark Complete"),
                  ),
                  IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
                ],
              ),
          ],
        ),
      ),
    );
  }
}



class CalendarGrid extends StatelessWidget {
  const CalendarGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final dates = List.generate(35, (i) => i + 1);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.0,
      ),
      itemCount: dates.length,
      itemBuilder: (context, index) {
        final date = dates[index];
        final isToday = date == 1;
        final isHighlighted = date == 2 || date == 30;

        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text('$date'),
              if (isToday || isHighlighted)
                Positioned(
                  bottom: 4,
                  left: 16,
                  right: 16,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: isToday ? const Color(0xFF2E7D32) : Colors.yellow,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}


