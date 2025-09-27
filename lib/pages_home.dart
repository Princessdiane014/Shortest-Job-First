import 'dart:math';
import 'package:flutter/material.dart';
import 'job.dart';
import 'gantt_chart.dart';

class SJFHome extends StatefulWidget {
  const SJFHome({super.key});

  @override
  State<SJFHome> createState() => _SJFHomeState();
}

class _SJFHomeState extends State<SJFHome> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _durCtrl = TextEditingController();
  final List<Job> _jobs = [];
  final Random _rand = Random();
  int _nextId = 0;
  List<Job> _schedule = [];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _durCtrl.dispose();
    super.dispose();
  }

  Color _randomPinkShade() {
    final r = 230 + _rand.nextInt(26);
    final g = 140 + _rand.nextInt(56);
    final b = 170 + _rand.nextInt(56);
    return Color.fromARGB(255, r, g, b);
  }

  void _addJob() {
    final name = _nameCtrl.text.trim();
    final durText = _durCtrl.text.trim();
    if (name.isEmpty || durText.isEmpty) return;
    final parsed = int.tryParse(durText);
    if (parsed == null || parsed < 1) return;

    final job = Job(
      name: name,
      duration: parsed,
      color: _randomPinkShade(),
      id: _nextId++,
    );
    setState(() {
      _jobs.add(job);
      _nameCtrl.clear();
      _durCtrl.clear();
      _schedule = [];
    });
  }

  void _clearJobs() {
    setState(() {
      _jobs.clear();
      _schedule.clear();
      _nextId = 0;
    });
  }

  void _runSJF() {
    final sorted = List<Job>.from(_jobs);
    sorted.sort((a, b) {
      final cmp = a.duration.compareTo(b.duration);
      if (cmp != 0) return cmp;
      return a.id.compareTo(b.id);
    });
    setState(() {
      _schedule = sorted;
    });
  }

  double _totalDuration(List<Job> jobs) =>
      jobs.fold(0.0, (p, e) => p + e.duration);

  @override
  Widget build(BuildContext context) {
    final total = _totalDuration(_schedule.isEmpty ? _jobs : _schedule);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shortest Job First',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFD3E0), Color(0xFFFF9ECF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 6,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _nameCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Job name',
                                  hintText: 'e.g. Task A',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 140,
                              child: TextField(
                                controller: _durCtrl,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Duration',
                                  hintText: 'int >= 1',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: _addJob,
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 16,
                                ),
                                backgroundColor: const Color(0xFFFF6FA3),
                              ),
                              child: const Text('Add'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: _clearJobs,
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Clear'),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: _runSJF,
                              icon: const Icon(Icons.play_arrow),
                              label: const Text('Run SJF'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF3B81),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Job Queue',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Expanded(
                                  child: _jobs.isEmpty
                                      ? const Center(
                                          child: Text(
                                            'No jobs added yet. Add jobs to get started.',
                                            textAlign: TextAlign.center,
                                          ),
                                        )
                                      : ListView.builder(
                                          itemCount: _jobs.length,
                                          itemBuilder: (context, idx) {
                                            final j = _jobs[idx];
                                            return ListTile(
                                              leading: CircleAvatar(
                                                backgroundColor: j.color,
                                                child: Text(
                                                  j.name[0].toUpperCase(),
                                                ),
                                              ),
                                              title: Text(j.name),
                                              subtitle: Text(
                                                'Duration: ${j.duration}',
                                              ),
                                              trailing: IconButton(
                                                icon: const Icon(
                                                  Icons.delete_outline,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    _jobs.removeAt(idx);
                                                    _schedule = [];
                                                  });
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 3,
                        child: GanttChart(
                          jobs: _jobs,
                          schedule: _schedule,
                          total: total,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
