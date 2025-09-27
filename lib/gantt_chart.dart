import 'package:flutter/material.dart';
import 'job.dart';

class GanttChart extends StatelessWidget {
  final List<Job> jobs;
  final List<Job> schedule;
  final double total;

  const GanttChart({
    super.key,
    required this.jobs,
    required this.schedule,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final displayJobs = schedule.isEmpty ? jobs : schedule;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Gantt Chart (SJF Order)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            if (displayJobs.isEmpty)
              const Expanded(child: Center(child: Text('No jobs to schedule.')))
            else
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.pink.shade100),
                      ),
                      child: Row(
                        children: displayJobs.map((job) {
                          final dur = job.duration.clamp(1, 1000);
                          return Expanded(
                            flex: dur,
                            child: Container(
                              height: 60,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                color: job.color.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.pink.withOpacity(0.12),
                                    blurRadius: 6,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      job.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${job.duration}s',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text(
                          'Total duration: ',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text('${total.toInt()} units'),
                        const SizedBox(width: 12),
                        const Text(
                          'Order: ',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: displayJobs
                                  .map(
                                    (j) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      child: Chip(
                                        avatar: CircleAvatar(
                                          backgroundColor: j.color,
                                        ),
                                        label: Text(
                                          '${j.name} (${j.duration})',
                                        ),
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                          color: j.color.withOpacity(0.7),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                      ],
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
