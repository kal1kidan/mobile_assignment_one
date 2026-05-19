import 'package:flutter/material.dart';
import '../../../shared/models/perfume_model.dart';
import '../../../core/theme/app_theme.dart';

class ProductDetailScreen extends StatelessWidget {
  final PerfumeModel perfume;
  const ProductDetailScreen({super.key, required this.perfume});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 450,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: perfume.id,
                child: Image.asset(perfume.imageAsset, fit: BoxFit.cover),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(perfume.brand, style: Theme.of(context).textTheme.labelMedium),
                  const SizedBox(height: 8),
                  Text(perfume.name, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text(perfume.scentFamily.toUpperCase(), style: const TextStyle(color: AppTheme.primaryGold, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 16),
                  Text(perfume.description, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  
                  // Olfactory Pyramid Display
                  const Text('OLFACTORY PYRAMID', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  const SizedBox(height: 12),
                  _buildPyramidLayer('TOP NOTES', perfume.topNotes, Colors.amber),
                  _buildPyramidLayer('HEART NOTES', perfume.middleNotes, AppTheme.primaryGold),
                  _buildPyramidLayer('BASE NOTES', perfume.baseNotes, Colors.brown),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPyramidLayer(String title, List<String> notes, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardGray,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(notes.join(' • '), style: const TextStyle(fontSize: 13, color: Colors.white)),
        ],
      ),
    );
  }
}
