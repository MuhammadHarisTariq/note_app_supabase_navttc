// ============================================================
//  SCREEN 3 — Library (Notes Grid)
//  Masonry-style note cards · search bar · FAB · bottom nav
// ============================================================

import 'package:flutter/material.dart';

const kBg           = Color(0xFF101417);
const kSurfaceCHigh = Color(0xFF272A2E);
const kSurfaceC     = Color(0xFF1C2024);
const kPrimary      = Color(0xFFFFc880);
const kPrimaryC     = Color(0xFFF5A623);
const kOnSurface    = Color(0xFFE0E2E8);
const kOnSurfaceV   = Color(0xFFD7C3AE);
const kOutline      = Color(0xFF9F8E7A);
const kError        = Color(0xFFFFB4AB);
const kTertiary     = Color(0xFFD0D1DA);
const kSurfaceTint  = Color(0xFFFFB955);

void main() => runApp(const MaterialApp(home: LibraryScreen(), debugShowCheckedModeBanner: false));

// ── Note Data Model ───────────────────────────────────────────
class NoteItem {
  final String title;
  final String body;
  final List<String> tags;
  final Color dotColor;
  final bool starred;

  const NoteItem({
    required this.title,
    required this.body,
    required this.tags,
    required this.dotColor,
    this.starred = false,
  });
}

const _notes = [
  NoteItem(
    title: 'The Architecture of Stillness',
    body: 'Space is not merely the absence of objects; it is an active participant in our cognitive process.',
    tags: ['PHILOSOPHY', 'DESIGN'],
    dotColor: kPrimaryC,
    starred: false,
  ),
  NoteItem(
    title: 'Q4 Strategic Imperatives',
    body: 'Consolidated framework for the upcoming quarter. Emphasis on transitioning legacy systems to the new architecture.',
    tags: ['WORK', 'PLANNING'],
    dotColor: kPrimaryC,
  ),
  NoteItem(
    title: 'Meditations on Form',
    body: 'Form does not merely follow function; it dictates the emotional resonance of the interaction. If the container is flawed, the water takes its shape.',
    tags: ['PHILOSOPHY', 'DESIGN'],
    dotColor: kTertiary,
    starred: true,
  ),
  NoteItem(
    title: 'Grocery & Supplies',
    body: 'Coffee beans (Ethiopian Yirgacheffe), oat milk, artisanal bread. Need to pick up dry cleaning by Thursday.',
    tags: ['PERSONAL'],
    dotColor: kError,
  ),
  NoteItem(
    title: 'Client Meeting: Nexus',
    body: 'They requested a revision on the primary navigation pattern. Suggested moving to a contextual sidebar.',
    tags: ['WORK', 'MEETING'],
    dotColor: kPrimaryC,
  ),
  NoteItem(
    title: 'Novel Draft - Ch 4',
    body: 'The city below looked like scattered embers. Elias stood by the vast window, the ambient light of the spire casting long, sharp shadows.',
    tags: ['CREATIVE', 'WRITING'],
    dotColor: kTertiary,
  ),
  NoteItem(
    title: 'System Architecture Ideas',
    body: 'Investigating Rust for the core processing engine to reduce latency in concurrent read operations.',
    tags: ['IDEAS', 'TECH'],
    dotColor: kSurfaceTint,
    starred: true,
  ),
];

// ─────────────────────────────────────────────────────────────

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: Stack(
        children: [
          // ambient blobs
          Positioned(
            top: -80, left: -60,
            child: _Blob(size: 320, color: kSurfaceCHigh.withOpacity(0.35)),
          ),
          Positioned(
            bottom: -80, right: -60,
            child: _Blob(size: 280, color: kPrimaryC.withOpacity(0.04)),
          ),

          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _TopBar(),
                _SearchBar(),
                _FilterChips(),
                Expanded(
                  child: _NotesGrid(),
                ),
              ],
            ),
          ),
        ],
      ),

      // ── FAB ─────────────────────────────────────────────────
      floatingActionButton: Container(
        width: 56, height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kPrimaryC,
          boxShadow: [BoxShadow(color: kPrimaryC.withOpacity(0.4), blurRadius: 24, spreadRadius: -4)],
        ),
        child: const Icon(Icons.add, color: Color(0xFF644000), size: 26),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // ── Bottom Nav ───────────────────────────────────────────
      bottomNavigationBar: _BottomNav(
        current: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }
}

// ── Top App Bar ───────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.arrow_back, color: kPrimaryC),
          const Text(
            'Library',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: kPrimaryC,
              letterSpacing: 1,
            ),
          ),
          Row(
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.grid_view, color: kOnSurface, size: 22)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.person_outline, color: kPrimaryC, size: 22)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Search Bar ────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: kSurfaceCHigh.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search, color: kOutline.withOpacity(0.6), size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                style: const TextStyle(fontSize: 15, color: kOnSurface),
                cursorColor: kPrimaryC,
                decoration: InputDecoration(
                  hintText: 'Search notes...',
                  hintStyle: TextStyle(color: kOnSurfaceV.withOpacity(0.4), fontSize: 15),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            Icon(Icons.tune, color: kOutline.withOpacity(0.6), size: 20),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }
}

// ── Filter Chips ──────────────────────────────────────────────
class _FilterChips extends StatefulWidget {
  @override
  State<_FilterChips> createState() => _FilterChipsState();
}

class _FilterChipsState extends State<_FilterChips> {
  int _sel = 0;
  final _labels = ['All', 'Philosophy', 'Work', 'Creative', 'Personal'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final active = i == _sel;
          return GestureDetector(
            onTap: () => setState(() => _sel = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: active ? kPrimaryC.withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: active ? kPrimaryC.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                ),
              ),
              child: Text(
                _labels[i],
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  color: active ? kPrimary : kOnSurfaceV.withOpacity(0.7),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Notes Grid ───────────────────────────────────────────────
class _NotesGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.72,
        ),
        itemCount: _notes.length,
        itemBuilder: (_, i) => _NoteCard(note: _notes[i]),
      ),
    );
  }
}

// ── Note Card ─────────────────────────────────────────────────
class _NoteCard extends StatelessWidget {
  final NoteItem note;
  const _NoteCard({required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurfaceCHigh.withOpacity(0.22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 12)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8, height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: note.dotColor,
                  boxShadow: note.dotColor == kPrimaryC
                      ? [BoxShadow(color: kPrimaryC.withOpacity(0.6), blurRadius: 8)]
                      : null,
                ),
              ),
              const Spacer(),
              Icon(
                note.starred ? Icons.grade : Icons.grade_outlined,
                color: note.starred ? kPrimaryC : kOnSurfaceV.withOpacity(0.4),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            note.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: kOnSurface,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Text(
              note.body,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: kOnSurfaceV.withOpacity(0.75),
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x0DFFFFFF))),
            ),
            child: Wrap(
              spacing: 6,
              runSpacing: 4,
              children: note.tags
                  .map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF323539).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.white.withOpacity(0.05)),
                        ),
                        child: Text(
                          t,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.9,
                            color: Color(0xFFC4C6CE),
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Bottom Nav ────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int current;
  final void Function(int) onTap;
  const _BottomNav({required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final icons = [Icons.description_outlined, Icons.grade_outlined, Icons.folder_open_outlined, Icons.delete_outline];
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xCC0C0F12),
        border: const Border(top: BorderSide(color: Color(0x1AFFFFFF))),
        boxShadow: [BoxShadow(color: kPrimaryC.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (i) {
          final sel = i == current;
          return GestureDetector(
            onTap: () => onTap(i),
            child: Icon(
              sel ? _filledIcon(icons[i]) : icons[i],
              color: sel ? kPrimaryC : const Color(0xFF6B7280),
              size: 26,
            ),
          );
        }),
      ),
    );
  }

  IconData _filledIcon(IconData icon) {
    if (icon == Icons.description_outlined) return Icons.description;
    if (icon == Icons.grade_outlined) return Icons.grade;
    if (icon == Icons.folder_open_outlined) return Icons.folder_open;
    return Icons.delete;
  }
}

// ── Blob helper ───────────────────────────────────────────────
class _Blob extends StatelessWidget {
  final double size;
  final Color color;
  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: const _NoFilter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _NoFilter extends _BlurFilter {
  const _NoFilter() : super(sigmaX: 140, sigmaY: 140);
}

class _BlurFilter extends ImageFilter {
  final double sigmaX;
  final double sigmaY;
  const _BlurFilter({required this.sigmaX, required this.sigmaY});
}
