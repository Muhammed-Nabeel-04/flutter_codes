import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/add_subject_screen_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CustomeListTileWidget extends StatefulWidget {
  final String from;
  final List docs;
  final String title;
  // final void Function()? onTap;
  const new({
    super.key,
    required this.docs,
    required this.from,
    required this.title,
    // this.onTap,
  });

  @override
  State<CustomeListTileWidget> createState() => _CustomeListTileWidgetState();
}

class _CustomeListTileWidgetState extends State<CustomeListTileWidget> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     context.read<AddClassScreenProvider>().docsFilter = List.from(
  //       widget.docs,
  //     );
  //   });
  //   // if (context.watch<AddClassScreenProvider>().docsFilter.isEmpty) {
  //   //   context.watch<AddClassScreenProvider>().docsFilter = List.from(
  //   //     widget.docs,
  //   //   );
  //   //   // log(docsFilter.toString());
  //   // }
  //   // context.watch<AddClassScreenProvider>().docsFilter = widget.docs;
  // }

  @override
  Widget build(BuildContext context) {
    List<dynamic> docfilter = widget.from == 'classScreen'
        ? context.watch<AddClassScreenProvider>().docsFilter
        : context.watch<AddSubjectScreenProvider>().docsFilter;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          elevation: 2,
          borderRadius: BorderRadius.circular(30),
          child: TextField(
            controller: widget.from == 'classScreen'
                ? context.watch<AddClassScreenProvider>().searchControllerClass
                : context
                      .watch<AddSubjectScreenProvider>()
                      .searchControllerSubject,
            onChanged: (value) {
              context.read<AddClassScreenProvider>().selectedItx = 0;
              if (widget.from == 'classScreen') {
                context.read<AddClassScreenProvider>().searchFilterClass(
                  value,
                  widget.docs,
                );
              } else {
                context.read<AddSubjectScreenProvider>().searchFilterSubject(
                  value,
                  widget.docs,
                );
              }
            },
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: Colors.black45, width: 0.2),
              ),
              hintText: 'Search ${widget.title}',
              fillColor: Colors.white,
              filled: true,
            ),
          ),
        ),
        const SizedBox(height: 10),

        if (widget.from == 'classScreen') ...[
          SizedBox(
            height: 50,
            child: ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemCount: context
                  .read<AddClassScreenProvider>()
                  .docsFilterSet
                  .length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, i) {
                return ChoiceChip(
                  selected:
                      context.watch<AddClassScreenProvider>().selectedItx == i,
                  onSelected: (value) {
                    context.read<AddClassScreenProvider>().choiceChipSelection(
                      value,
                      i,
                    );
                    context.read<AddClassScreenProvider>().chipSelection(
                      context
                          .read<AddClassScreenProvider>()
                          .docsFilterSet[i]
                          .toString(),
                      context.read<AddClassScreenProvider>().allDocs,
                    );
                  },
                  selectedColor: Theme.of(context).colorScheme.secondary,
                  backgroundColor: Colors.grey.shade400,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  label: Text(
                    'Grade ${context.read<AddClassScreenProvider>().docsFilterSet[i]}',
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ),
        ],

        // Row(
        //   children: [
        //     Container(
        //       width: 4,
        //       height: 40,
        //       decoration: BoxDecoration(
        //         color: Theme.of(context).colorScheme.secondary,
        //       ),
        //     ),
        //     const SizedBox(width: 8),
        //     Text(
        //       '$title :',
        //       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        //     ),
        //   ],
        // ),
        // const Divider(),
        const SizedBox(height: 10),
        Row(
          children: [
            Text(
              'Assigned ${widget.title}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Spacer(),
            Text(
              '${context.watch<AddClassScreenProvider>().allDocs.length.toString()} Active',
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: docfilter.isEmpty
              ? Center(
                  child: widget.from == 'classScreen'
                      ? Text(
                          'No ${widget.title} named ${context.watch<AddClassScreenProvider>().searchingValue}',
                        )
                      : Text(
                          'No ${widget.title} named ${context.watch<AddSubjectScreenProvider>().searchingValue}',
                        ),
                )
              : ListView.separated(
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: docfilter.length,
                  itemBuilder: (context, i) {
                    return InkWell(
                      onTap: widget.from == 'classScreen'
                          ? () => context
                                .read<AddClassScreenProvider>()
                                .navToSubjectScreen(context, i)
                          : null,
                      child: Container(
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.2),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              // radius: 23,
                              backgroundColor: Colors.grey.shade300,
                              child: widget.from == 'classScreen'
                                  ? const Icon(Icons.school)
                                  // ? Text(
                                  //     '${docs[i].name.toUpperCase()} ${docs[i].section.toUpperCase()}',
                                  //     style: const TextStyle(color: Colors.black),
                                  //   )
                                  : Text(
                                      docfilter[i].name[0].toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.black,
                                      ),
                                    ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              widget.from == 'classScreen'
                                  ? 'Class ${docfilter[i].name} - Section ${docfilter[i].section.toUpperCase()}'
                                  : docfilter[i].name,
                              style: const TextStyle(fontSize: 17),
                            ),

                            if (widget.from == 'classScreen') ...[
                              const Spacer(),
                              IconButton(
                                onPressed: () {
                                  context
                                      .read<AddClassScreenProvider>()
                                      .navToSubjectScreen(context, i);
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
