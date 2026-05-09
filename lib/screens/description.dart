import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';
import 'package:notes_taking_app/widgets/buttons/glass_icon_btn.dart';

class NoteDetailScreen extends StatelessWidget {
  const NoteDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kBackground,
      body: Stack(
        children: [
          // Top glow
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.0,
                  colors: [
                    AppColor.kPrimaryContainer.withOpacity(0.03),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Column(
            children: [
              // ─── Top App Bar ─────────────────────────────────────────────
              SafeArea(
                bottom: false,
                child: SizedBox(
                  height: 64,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        // Back + Library label
                        GlassIconButton(
                          icon: Icons.arrow_back,
                          color: const Color(0xFFF5A623),
                          func: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Library',
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFF5A623),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const Spacer(),
                        GlassIconButton(
                          icon: Icons.edit_outlined,
                          color: const Color(0xFFD7C3AE),
                        ),
                        GlassIconButton(
                          icon: Icons.delete_outline,
                          color: const Color(0xFFD7C3AE),
                        ),
                        GlassIconButton(
                          icon: Icons.star_border,
                          color: const Color(0xFFD7C3AE),
                        ),
                        GlassIconButton(
                          icon: Icons.more_vert,
                          color: const Color(0xFFF5A623),
                        ),
                        GlassIconButton(
                          icon: Icons.account_circle_outlined,
                          color: const Color(0xFFF5A623),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ─── Scrollable body ──────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),

                      // Category + read time
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9999),
                              color: AppColor.kSurfaceContainer.withOpacity(
                                0.5,
                              ),
                              border: Border.all(
                                color: AppColor.kOutlineVariant,
                              ),
                            ),
                            child: Text(
                              'PHILOSOPHY',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 12,
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w600,
                                color: AppColor.kOnSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.schedule_outlined,
                            color: AppColor.kOutline,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '2 min read',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: AppColor.kOutline,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Title
                      Text(
                        'The Architecture of Stillness',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 44,
                          fontWeight: FontWeight.w700,
                          color: AppColor.kOnSurface,
                          letterSpacing: -0.8,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tags
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['#meditation', '#space', '#design-theory']
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: AppColor.kSurfaceContainer,
                                  border: Border.all(
                                    color: AppColor.kSurfaceVariant,
                                  ),
                                ),
                                child: Text(
                                  tag,
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    letterSpacing: 1,
                                    color: AppColor.kOutline,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),

                      const SizedBox(height: 24),

                      // Featured image
                      Container(
                        width: double.infinity,
                        height: 220,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColor.kSurfaceContainerHigh.withOpacity(
                            0.6,
                          ),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColor.kSurfaceContainerHigh.withOpacity(0.3),
                              AppColor.kBackground,
                            ],
                          ),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.image_outlined,
                              color: AppColor.kOutline.withOpacity(0.3),
                              size: 48,
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(12),
                                  ),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      AppColor.kBackground.withOpacity(0.8),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Article body
                      _DropCapParagraph(
                        dropCap: 'S',
                        rest:
                            'pace is not merely the absence of objects; it is an active participant in our cognitive process. When we design environments—whether physical rooms or digital canvases—we are essentially choreographing attention. The modern obsession with density creates a cacophony that drowns out the subtle frequencies of deep thought.',
                      ),

                      const SizedBox(height: 24),

                      _BodyText(
                        'Consider the traditional Japanese concept of ',
                      ),

                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 18,
                            color: AppColor.kOnSurfaceVariant,
                            height: 1.6,
                          ),
                          children: const [
                            TextSpan(
                              text:
                                  'Consider the traditional Japanese concept of ',
                            ),
                            TextSpan(
                              text: 'Ma ',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                            TextSpan(
                              text:
                                  '(間), which refers to the space between structural parts. It is the silence between notes that makes music possible. In our daily intellectual labor, we rarely afford ourselves this emptiness.',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Blockquote
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(
                              color: AppColor.kPrimaryContainer,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          '"The luxury of the future will not be measured in accumulation, but in the deliberate curation of emptiness."',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 22,
                            fontStyle: FontStyle.italic,
                            color: AppColor.kOnSurface,
                            height: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'To construct a true architecture of stillness, one must ruthlessly eliminate the non-essential. This applies to the tools we use. A note-taking system should not feel like an overflowing filing cabinet, but rather a quiet gallery where ideas are granted the dignity of space to breathe and expand.',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 18,
                          color: AppColor.kOnSurfaceVariant,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Bullet list
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(color: AppColor.kSurfaceVariant),
                          ),
                        ),
                        child: Column(
                          children: const [
                            _BulletItem(
                              title: 'Reduction of noise:',
                              body:
                                  'Strip away formatting until only the structural essence of the thought remains.',
                            ),
                            _BulletItem(
                              title: 'Intentional friction:',
                              body:
                                  'Slow down the capture process to ensure only what resonates is recorded.',
                            ),
                            _BulletItem(
                              title: 'Atmospheric depth:',
                              body:
                                  'Create a visual environment that signals importance and demands presence.',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Ultimately, the goal is not to remember everything, but to create an environment where the right things cannot be forgotten.',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 18,
                          color: AppColor.kOnSurfaceVariant,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 32),
                      Divider(
                        color: AppColor.kSurfaceVariant.withOpacity(0.5),
                        thickness: 1,
                      ),
                      const SizedBox(height: 24),

                      // Metadata row
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColor.kSurfaceContainerLow.withOpacity(0.3),
                          border: Border.all(
                            color: AppColor.kPrimaryContainer.withOpacity(0.1),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CREATED',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    letterSpacing: 1.2,
                                    color: AppColor.kPrimaryContainer
                                        .withOpacity(0.7),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'October 24, 2023 at 14:30',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 14,
                                    color: AppColor.kOnSurface,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'LAST MODIFIED',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    letterSpacing: 1.2,
                                    color: AppColor.kPrimaryContainer
                                        .withOpacity(0.7),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Today at 09:15',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 14,
                                    color: AppColor.kOnSurface,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Related notes
                      Text(
                        'RELATED NOTES',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 12,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w600,
                          color: AppColor.kOnSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Divider(color: AppColor.kSurfaceVariant, thickness: 1),
                      const SizedBox(height: 16),

                      Row(
                        children: const [
                          Expanded(
                            child: _RelatedCard(
                              category: 'AESTHETICS',
                              title: 'The Glassmorphism Paradigm',
                              excerpt:
                                  'Exploring transparency and depth in modern interface design as a tool for cognitive focus.',
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _RelatedCard(
                              category: 'PRODUCTIVITY',
                              title: 'Digital Minimalism',
                              excerpt:
                                  'Strategies for reclaiming attention in an economy designed to harvest it.',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DropCapParagraph extends StatelessWidget {
  final String dropCap;
  final String rest;
  const _DropCapParagraph({required this.dropCap, required this.rest});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 18,
          color: AppColor.kOnSurfaceVariant,
          height: 1.6,
        ),
        children: [
          TextSpan(
            text: dropCap,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 60,
              color: AppColor.kPrimaryContainer,
              fontWeight: FontWeight.w700,
              height: 0.8,
            ),
          ),
          TextSpan(text: rest),
        ],
      ),
    );
  }
}

class _BodyText extends StatelessWidget {
  final String text;
  const _BodyText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Manrope',
        fontSize: 18,
        color: AppColor.kOnSurfaceVariant,
        height: 1.6,
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String title;
  final String body;
  const _BulletItem({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.diamond_outlined,
            color: AppColor.kPrimaryContainer,
            size: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 16,
                  color: AppColor.kOnSurfaceVariant,
                  height: 1.6,
                ),
                children: [
                  TextSpan(
                    text: '$title ',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColor.kOnSurface,
                    ),
                  ),
                  TextSpan(text: body),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RelatedCard extends StatelessWidget {
  final String category;
  final String title;
  final String excerpt;
  const _RelatedCard({
    required this.category,
    required this.title,
    required this.excerpt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColor.kSurfaceContainerLow.withOpacity(0.6),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 10,
                  letterSpacing: 1.2,
                  color: AppColor.kOutline,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.arrow_outward,
                size: 14,
                color: AppColor.kSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColor.kOnSurface,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            excerpt,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13,
              color: AppColor.kOnSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
