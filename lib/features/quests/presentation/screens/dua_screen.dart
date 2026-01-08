import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';
import 'package:ibadah_quest/features/quests/data/dua_database.dart';

class DuaLibraryScreen extends ConsumerStatefulWidget {
  const DuaLibraryScreen({super.key});

  @override
  ConsumerState<DuaLibraryScreen> createState() => _DuaLibraryScreenState();
}

class _DuaLibraryScreenState extends ConsumerState<DuaLibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    final categories = DuaDatabase.getCategories();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = DuaDatabase.getCategories();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          // Stunning App Bar
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Du\'ā\' Library',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      NoorPalette.emeraldInk,
                      const Color(0xFF059669),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -50,
                      top: -50,
                      child: Icon(
                        Icons.auto_stories,
                        size: 200,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          Icon(
                            Icons.menu_book_rounded,
                            size: 60,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Authentic Supplications',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              tabs: categories
                  .map((cat) => Tab(
                        child: Text(
                          cat,
                          style:
                              GoogleFonts.outfit(fontWeight: FontWeight.w600),
                        ),
                      ))
                  .toList(),
            ),
          ),

          // Tab Content
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: categories.map((category) {
                final duas = DuaDatabase.getDuasByCategory(category);
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: duas.length,
                  itemBuilder: (context, index) {
                    final dua = duas[index];
                    final isFavorite = _favorites.contains(dua['id']);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: NoorPalette.emeraldInk.withOpacity(0.1),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Header with title and favorite
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  NoorPalette.emeraldInk.withOpacity(0.1),
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    dua['title'],
                                    style: GoogleFonts.outfit(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: NoorPalette.emeraldInk,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color:
                                        isFavorite ? Colors.red : Colors.grey,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (isFavorite) {
                                        _favorites.remove(dua['id']);
                                      } else {
                                        _favorites.add(dua['id']);
                                      }
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),

                          // Arabic Text
                          Container(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              dua['arabic'],
                              style: GoogleFonts.amiri(
                                fontSize: 28,
                                height: 2.0,
                                color: const Color(0xFF1E293B),
                              ),
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                            ),
                          ),

                          // Transliteration
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              dua['transliteration'],
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey.shade600,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          const Divider(height: 32),

                          // Translation
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              dua['translation'],
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                color: const Color(0xFF475569),
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Reference and Benefits
                          Container(
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: NoorPalette.divineGold.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.book,
                                        size: 16,
                                        color: NoorPalette.emeraldInk),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Reference: ${dua['reference']}',
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        color: NoorPalette.emeraldInk,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        size: 16,
                                        color: NoorPalette.divineGold),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Benefits: ${dua['benefits']}',
                                        style: GoogleFonts.outfit(
                                          fontSize: 12,
                                          color: Colors.grey.shade700,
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
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
