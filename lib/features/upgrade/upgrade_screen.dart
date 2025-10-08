import 'package:flutter/material.dart';
import '../../shared/theme/app_theme.dart';

class UpgradeScreen extends StatefulWidget {
  const UpgradeScreen({super.key});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  int _selectedPlan = 1; // 0: Weekly, 1: Monthly, 2: Yearly

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.light,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.dark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Restore',
          style: TextStyle(
            color: AppTheme.dark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Restore purchase
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Restoring purchases...')),
              );
            },
            child: const Text(
              'Restore',
              style: TextStyle(
                color: AppTheme.primary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Crown Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.workspace_premium,
                size: 40,
                color: AppTheme.gold,
              ),
            ),

            const SizedBox(height: 20),

            // Title
            const Text(
              'What You Get',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppTheme.dark,
              ),
            ),

            const SizedBox(height: 5),

            // Subtitle
            const Text(
              'Unlimited Access To All Features',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.gray,
              ),
            ),

            const SizedBox(height: 20),

            // Features List
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: AppTheme.grayLight,
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  _buildFeatureItem('100% Ads Free'),
                  _buildFeatureItem('HD Video Quality'),
                  _buildFeatureItem('Save in Photo Library'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Pricing Cards
            Row(
              children: [
                Expanded(
                  child: _buildPricingCard(
                    index: 0,
                    title: 'Weekly',
                    price: '₺79.99',
                    period: '/ Week',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildPricingCard(
                    index: 1,
                    title: 'Monthly',
                    price: '₺149.99',
                    period: '/ Month',
                    savings: '₺37.50 per week',
                    isPopular: true,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildPricingCard(
                    index: 2,
                    title: 'Yearly',
                    price: '₺599.99',
                    period: '/ Year',
                    savings: '₺11.51 per week',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Subscribe Button
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Subscribe
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Processing subscription...'),
                      backgroundColor: AppTheme.primary,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Subscribe Now',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Legal Links
            Container(
              padding: const EdgeInsets.only(top: 15),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppTheme.grayLight,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      // TODO: Open privacy policy
                    },
                    child: const Text(
                      'Privacy policy',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.gray,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: () {
                      // TODO: Open terms of use
                    },
                    child: const Text(
                      'Terms of use',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.gray,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: AppTheme.secondary,
            size: 18,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.dark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard({
    required int index,
    required String title,
    required String price,
    required String period,
    String? savings,
    bool isPopular = false,
  }) {
    final isSelected = _selectedPlan == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPlan = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppTheme.primary
                : isPopular
                ? AppTheme.gold
                : AppTheme.grayLight,
            width: 2,
          ),
          boxShadow: isPopular
              ? [
            BoxShadow(
              color: AppTheme.gold.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ]
              : null,
        ),
        child: Column(
          children: [
            if (isPopular)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                decoration: BoxDecoration(
                  gradient: AppTheme.premiumGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'POPULAR',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darker,
                  ),
                ),
              ),
            if (isPopular) const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppTheme.dark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              price,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.dark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              period,
              style: const TextStyle(
                fontSize: 11,
                color: AppTheme.gray,
              ),
            ),
            if (savings != null) ...[
              const SizedBox(height: 5),
              Text(
                savings,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.secondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}