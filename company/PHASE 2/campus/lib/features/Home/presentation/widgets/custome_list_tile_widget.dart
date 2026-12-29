import 'package:campus/features/Home/presentation/screens/add_subjects_screen.dart';
import 'package:material_ui/material_ui.dart';

class CustomeListTileWidget extends StatelessWidget {
  final String from;
  final List docs;
  final String title;
  const new({
    super.key,
    required this.docs,
    required this.from,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$title :',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        // Divider(),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              return InkWell(
                onTap: from == 'classScreen'
                    ? () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddSubjectsScreen(
                            classId: docs[i].id,
                            className: docs[i].name,
                          ),
                        ),
                      )
                    : null,
                child: Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey.shade300,
                        child: from == 'classScreen'
                            ? const Icon(Icons.school)
                            : Text(
                                docs[i].name[0].toUpperCase(),
                                style: const TextStyle(color: Colors.black),
                              ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        from == 'classScreen'
                            ? '${docs[i].name} ${docs[i].section}'
                            : docs[i].name,
                        style: const TextStyle(fontSize: 17),
                      ),

                      if (from == 'classScreen') ...[
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddSubjectsScreen(
                                  classId: docs[i].id,
                                  className: docs[i].name,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.arrow_forward_ios),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
