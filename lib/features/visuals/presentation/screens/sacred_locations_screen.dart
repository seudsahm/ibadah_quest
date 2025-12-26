import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/visuals/logic/sacred_location_service.dart';

class SacredLocationsScreen extends ConsumerWidget {
  const SacredLocationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationsAsync = ref.watch(sacredLocationServiceProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Sacred Locations", style: AppStyles.h2),
        centerTitle: true,
      ),
      body: locationsAsync.when(
        data: (locations) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: locations.length,
          itemBuilder: (context, index) {
            final location = locations[index];
            return _buildLocationCard(context, location);
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }

  Widget _buildLocationCard(BuildContext context, SacredLocation location) {
    return GestureDetector(
      onTap: () => _showLocationDetails(context, location),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: location.gradientColors,
          ),
          boxShadow: [
            BoxShadow(
              color: location.primaryColor.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background Elements
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(
                _getLocationIcon(location.id),
                size: 150,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location.arabicName,
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 24,
                      color: location.accentColor.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location.name,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: location.accentColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    location.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: location.secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: location.accentColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Explore Theme",
                          style: TextStyle(
                            color: location.accentColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.arrow_forward, color: location.accentColor),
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

  void _showLocationDetails(BuildContext context, SacredLocation location) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: location.gradientColors,
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      _getLocationIcon(location.id),
                      size: 100,
                      color: location.accentColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      location.arabicName,
                      style: TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 32,
                        color: location.accentColor,
                      ),
                    ),
                    Text(
                      location.name,
                      style: TextStyle(
                        fontSize: 24,
                        color: location.secondaryColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      location.description,
                      style: TextStyle(
                          color: location.secondaryColor, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    _buildInfoSection(
                      "Theme Colors",
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildColorCircle(location.primaryColor),
                          _buildColorCircle(location.secondaryColor),
                          _buildColorCircle(location.accentColor),
                        ],
                      ),
                      location,
                    ),
                    const SizedBox(height: 24),
                    _buildInfoSection(
                      "Visual Elements",
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: location.backgroundElements
                            .map((e) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color:
                                        location.accentColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    e.replaceAll('_', ' ').toUpperCase(),
                                    style: TextStyle(
                                        color: location.accentColor,
                                        fontSize: 10),
                                  ),
                                ))
                            .toList(),
                      ),
                      location,
                    ),
                    const SizedBox(height: 24),
                    _buildInfoSection(
                      "Available During",
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: location.associatedSeasons
                            .map((s) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.white10,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    s.replaceAll('_', ' ').toUpperCase(),
                                    style: TextStyle(
                                        color: location.secondaryColor,
                                        fontSize: 10),
                                  ),
                                ))
                            .toList(),
                      ),
                      location,
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content:
                                    Text("${location.name} theme applied!")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: location.accentColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          "Apply This Theme",
                          style: TextStyle(
                            color: location.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
      String title, Widget content, SacredLocation location) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(color: location.secondaryColor, fontSize: 12),
        ),
        const SizedBox(height: 8),
        content,
      ],
    );
  }

  Widget _buildColorCircle(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24, width: 2),
      ),
    );
  }

  IconData _getLocationIcon(String id) {
    switch (id) {
      case 'mecca':
        return Icons.brightness_7; // Represents Kaaba
      case 'medina':
        return Icons.mosque;
      case 'alaqsa':
        return Icons.domain;
      case 'arafah':
        return Icons.landscape;
      case 'mina':
        return Icons.house;
      default:
        return Icons.place;
    }
  }
}
