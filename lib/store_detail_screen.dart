// ── store_detail_screen.dart ──────────────────────────────────────────────────
// The main screen that composes all widgets.
// Uses LayoutBuilder to detect screen width and switch between
// mobile / tablet / web layouts — Responsive Design principle.

import 'package:flutter/material.dart';
import 'models.dart';
import 'widgets.dart';

class StoreDetailScreen extends StatefulWidget {
  const StoreDetailScreen({super.key});

  @override
  State<StoreDetailScreen> createState() => _StoreDetailScreenState();
}

class _StoreDetailScreenState extends State<StoreDetailScreen> {
  int _navIndex = 0;

  // ── Breakpoints (from P'tao's Responsive Design topic) ──────────────────
  static const double _tabletBreakpoint = 600;
  static const double _webBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ── AppBar ────────────────────────────────────────────────────────────
      // Uses the Scaffold's built-in AppBar widget.
      // Leading: back arrow  |  Title: top banner image  |  Actions: more menu
      appBar: _buildAppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width >= _webBreakpoint) {
            return _WebLayout(navIndex: _navIndex);
          } else if (width >= _tabletBreakpoint) {
            return _TabletLayout(navIndex: _navIndex);
          } else {
            return _MobileLayout(navIndex: _navIndex);
          }
        },
      ),
      // ── Bottom Navigation Bar ─────────────────────────────────────────────
      // Hidden on web (web uses a side nav pattern instead)
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= _webBreakpoint) return const SizedBox();
          return GrabBottomNavBar(
            currentIndex: _navIndex,
            onTap: (i) => setState(() => _navIndex = i),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {},
      ),
      
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_horiz, color: Colors.black),
          onPressed: () {},
          
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MOBILE LAYOUT  (width < 600)
// Single-column, vertical scroll, full-width content
// ─────────────────────────────────────────────────────────────────────────────
class _MobileLayout extends StatelessWidget {
  final int navIndex;
  const _MobileLayout({required this.navIndex});

  @override
  Widget build(BuildContext context) {
    return _StoreBody(
      padding: const EdgeInsets.all(16),
      categoryColumns: 4,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TABLET LAYOUT  (600 ≤ width < 1024)
// Still single-column but with more padding and wider cards
// ─────────────────────────────────────────────────────────────────────────────
class _TabletLayout extends StatelessWidget {
  final int navIndex;
  const _TabletLayout({required this.navIndex});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        // Constrain content to a readable width on tablet
        constraints: const BoxConstraints(maxWidth: 700),
        child: _StoreBody(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
          categoryColumns: 6, // More columns on wider screen
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// WEB LAYOUT  (width ≥ 1024)
// Two-column layout: left sidebar for categories, main content on right
// ─────────────────────────────────────────────────────────────────────────────
class _WebLayout extends StatelessWidget {
  final int navIndex;
  const _WebLayout({required this.navIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Left Sidebar ─────────────────────────────────────────────────
        Container(
          width: 220,
          color: Colors.grey.shade50,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Shop Section ─────────────────────────────────────────────
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Shop',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                ListTile(
                  dense: true,
                  leading: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B0000),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'MUJI',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 7,
                      ),
                    ),
                  ),
                  title: const Text('Home', style: TextStyle(fontSize: 13)),
                  onTap: () {},
                ),
                const Divider(height: 1),
                // ── Categories Section ───────────────────────────────────────
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Categories',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                ...kCategories.map(
                  (c) => ListTile(
                    dense: true,
                    leading: Text(c.emoji, style: const TextStyle(fontSize: 20)),
                    title: Text(
                      c.name.replaceAll('\n', ' '),
                      style: const TextStyle(fontSize: 13),
                    ),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
        const VerticalDivider(width: 1),
        // ── Main Content ─────────────────────────────────────────────────
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: _StoreBody(
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 24),
                categoryColumns: 6,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _StoreBody — shared scrollable content used by all three layouts
// Accepts [padding] and [categoryColumns] so each layout can customise it.
// ─────────────────────────────────────────────────────────────────────────────
class _StoreBody extends StatelessWidget {
  final EdgeInsets padding;
  final int categoryColumns;

  const _StoreBody({
    required this.padding,
    required this.categoryColumns,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search bar
          const GrabSearchBar(),
          const SizedBox(height: 16),

          // 2. Store header (logo + name + location + delivery fee)
          const StoreHeaderInfo(),
          const SizedBox(height: 16),

          // 3. Offer chips (horizontal scroll)
          _OffersRow(),
          const SizedBox(height: 20),

          // 4. Category grid (show only home categories)
          CategoryGrid(
            categories: kHomeCategories,
            crossAxisCount: categoryColumns,
          ),
          const SizedBox(height: 24),

          // 5. "What people say" section header
          SectionHeader(
            title: 'What people say',
            onSeeAll: () {},
          ),
          const SizedBox(height: 12),

          // 6. Reviews horizontal scroll
          _ReviewsRow(),
          const SizedBox(height: 24),

          // 7. Product grid (items below review)
          ProductGrid(
            products: kProducts,
            crossAxisCount: 2,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Private helper widgets (used only inside this file)
// ─────────────────────────────────────────────────────────────────────────────

class _OffersRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kOffers.length,
        itemBuilder: (_, i) => OfferChip(offer: kOffers[i]),
      ),
    );
  }
}

class _ReviewsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kReviews.length,
        itemBuilder: (_, i) => ReviewCard(review: kReviews[i]),
      ),
    );
  }
}