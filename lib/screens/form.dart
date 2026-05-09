import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';
import 'package:notes_taking_app/widgets/text_field/underline.dart';
import 'package:notes_taking_app/widgets/text_formatter/text_formatters.dart';
import 'package:notes_taking_app/widgets/topbar/top_chin.dart';
import 'package:notes_taking_app/widgets/topbar/topbar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NoteFormScreen extends StatefulWidget {
  final String? noteId;
  const NoteFormScreen({super.key, this.noteId});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  TextEditingController titleCtr = TextEditingController();
  TextEditingController descCtr = TextEditingController();

  DateTime? pickedDate;
  bool isLoading = false;

  // Future<void> add_data(
  // String title,
  // String description,
  // DateTime? date,
  // ) async {
  //   try {
  //     Supabase.instance.client.from("notes").insert({
  //       "title": title,
  //       "description": description,
  //       "date": date,
  //     });
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  Future<void> addEditRecord(
    String title,
    String description,
    DateTime? date,
  ) async {
    try {
      setState(() {
        isLoading = true;
      });
      final data = {"title": title, "description": description, "date": date};

      if (widget.noteId == null) {
        await Supabase.instance.client.from("notes").insert(data);
      } else {
        await Supabase.instance.client
            .from("notes")
            .update(data)
            .eq('id', widget.noteId!);
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        isLoading = false;
      });
      titleCtr.clear();
      descCtr.clear();
      pickedDate = null;
    }
  }

  int _selectedCategory = 0;
  final List<String> _categories = [
    'Thoughts',
    'Research',
    'Journal',
    'Projects',
  ];
  final List<String> _tags = ['design-system', 'architecture'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kBackground,
      body: Stack(
        children: [
          // Atmospheric background gradients
          Positioned(
            left: -100,
            top: MediaQuery.of(context).size.height * 0.2,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColor.kPrimaryContainer.withValues(alpha: 0.03),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Column(
            children: [
              // ─── Top App Bar ─────────────────────────────────────────────
              TopBar(
                onPress: () => addEditRecord(
                  titleCtr.text.trim(),
                  descCtr.text.trim(),
                  pickedDate,
                ),
              ),

              // ─── Scrollable Content ───────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      // Category pills
                      SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (ctx, i) {
                            final active = i == _selectedCategory;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedCategory = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9999),
                                  color: active
                                      ? AppColor.kPrimaryContainer.withValues(
                                          alpha: 0.1,
                                        )
                                      : AppColor.kBackground.withValues(
                                          alpha: 0.5,
                                        ),
                                  border: Border.all(
                                    color: active
                                        ? AppColor.kPrimaryContainer.withValues(
                                            alpha: 0.3,
                                          )
                                        : AppColor.kSurfaceVariant,
                                  ),
                                ),
                                child: Text(
                                  _categories[i],
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w600,
                                    color: active
                                        ? const Color(0xFFFFDDB4)
                                        : AppColor.kOnSurfaceVariant,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Title input
                      UnderlineInput(
                        controller: titleCtr,
                        hintText: 'Note Title...',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 42,
                          fontWeight: FontWeight.w700,
                          color: AppColor.kOnSurface,
                          letterSpacing: -0.8,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tags row
                      Container(
                        padding: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AppColor.kSurfaceVariant),
                          ),
                        ),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Icon(
                              Icons.sell_outlined,
                              color: AppColor.kOnSurfaceVariant.withValues(
                                alpha: 0.5,
                              ),
                              size: 16,
                            ),
                            ..._tags.map(
                              (tag) => TagChip(
                                label: tag,
                                onRemove: () =>
                                    setState(() => _tags.remove(tag)),
                              ),
                            ),
                            SizedBox(
                              width: 120,
                              child: TextField(
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 14,
                                  color: AppColor.kOnSurface,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Add tag...',
                                  hintStyle: TextStyle(
                                    color: AppColor.kOnSurfaceVariant
                                        .withValues(alpha: 0.4),
                                    fontFamily: 'Manrope',
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: const EdgeInsets.all(4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Toolbar
                      FormattingToolbar(
                        onDateSelected: (date) => setState(() {
                          pickedDate = date;
                        }),
                      ),

                      const SizedBox(height: 16),

                      // Text editor area
                      TextField(
                        controller: descCtr,
                        maxLines: null,
                        minLines: 18,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 18,
                          color: AppColor.kOnSurface,
                          height: 1.7,
                          letterSpacing: -0.2,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Start writing...',
                          hintStyle: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 18,
                            color: AppColor.kOnSurfaceVariant.withValues(
                              alpha: 0.3,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),

                      const SizedBox(height: 80), // space for footer
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ─── Footer meta bar ─────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: AppColor.kBackground.withValues(alpha: 0.8),
                border: Border(
                  top: BorderSide(
                    color: AppColor.kSurfaceVariant.withValues(alpha: 0.5),
                  ),
                ),
              ),
              child: ClipRect(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.text_snippet_outlined,
                            color: AppColor.kOnSurfaceVariant.withValues(
                              alpha: 0.6,
                            ),
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '1,402 words',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: AppColor.kOnSurfaceVariant.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColor.kPrimaryContainer,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColor.kPrimaryContainer.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Saved just now',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: AppColor.kOnSurfaceVariant.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
