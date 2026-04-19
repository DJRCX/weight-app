import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/animal_record.dart';
import '../providers/animal_record_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const WeightCalculatorPage(),
    const SavedRecordsPage(),
    const InformationPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.surface,
      body: Stack(
        children: List.generate(_pages.length, (index) {
          final isActive = _currentIndex == index;
          return IgnorePointer(
            ignoring: !isActive,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutCubic,
              opacity: isActive ? 1.0 : 0.0,
              child: _pages[index],
            ),
          );
        }),
      ),
      bottomNavigationBar: Container(
        height: 100,
        padding: const EdgeInsets.only(
          top: 12,
          bottom: 24,
          left: 16,
          right: 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceBlurred,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: const [
            BoxShadow(
              color: AppColors.outlineFaint,
              blurRadius: 32,
              offset: Offset(0, -8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: _buildNavItem(
                    0,
                    Icons.calculate_outlined,
                    Icons.calculate,
                    'ক্যালকুলেটর',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    1,
                    Icons.analytics_outlined,
                    Icons.analytics,
                    'সংরক্ষিত',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    2,
                    Icons.info_outline,
                    Icons.info,
                    'তথ্য',
                  ),
                ),
              ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryFixed : Colors.transparent,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? AppColors.primary : AppColors.outline,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.outline,
                fontFamily: 'Hind Siliguri',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeightCalculatorPage extends ConsumerStatefulWidget {
  const WeightCalculatorPage({super.key});

  @override
  ConsumerState<WeightCalculatorPage> createState() =>
      _WeightCalculatorPageState();
}

class _WeightCalculatorPageState extends ConsumerState<WeightCalculatorPage> {
  AnimalType _selectedType = AnimalType.cow;
  final _lengthController = TextEditingController();
  final _chestController = TextEditingController();
  double? _calculatedWeight;

  void _calculate() {
    final length = double.tryParse(_lengthController.text);
    final chest = double.tryParse(_chestController.text);
    if (length != null && chest != null) {
      setState(() {
        _calculatedWeight = (length * (chest * chest)) / 660;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 128),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'সঠিক ওজন নির্ধারক',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 10),
          Text(
            'তথ্যের মাধ্যমে কৃষির উন্নয়ন',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 10), // Reduced from 24
          Text(
            'গবাদি পশুর ধরণ নির্বাচন করুন',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 10), // Reduced from 12
          _buildAnimalGrid(),
          const SizedBox(height: 3), // Reduced from 8
          Text(
            'আপনার তথ্য দিন',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 10), // Reduced from 12
          _buildInputSection(),
          const SizedBox(height: 6), // Reduced from 16
          if (_calculatedWeight != null) _buildResultCard(),
        ],
      ),
    );
  }

  Widget _buildAnimalGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.8,
      children: AnimalType.values.map((type) {
        final isSelected = _selectedType == type;
        return GestureDetector(
          onTap: () => setState(() => _selectedType = type),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryFixed
                  : AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(type.icon, style: const TextStyle(fontSize: 28)),
                const SizedBox(height: 8),
                Text(
                  type.displayName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                    fontFamily: 'Hind Siliguri',
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  final _ageController = TextEditingController();
  final _teethController = TextEditingController();
  final _sellerController = TextEditingController();
  bool _showAdvanced = false;

  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 16,
      ), // Reduced vertical padding from 24
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          _buildInput(
            label: 'দৈর্ঘ্য (ইঞ্চি)',
            controller: _lengthController,
            icon: Icons.straighten,
          ),
          const SizedBox(height: 24),
          _buildInput(
            label: 'বুকের বেড় (ইঞ্চি)',
            controller: _chestController,
            icon: Icons.architecture,
          ),

          // Advanced Fields Toggle
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => setState(() => _showAdvanced = !_showAdvanced),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outlineSubtle),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    size: 20,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'অতিরিক্ত তথ্য (ঐচ্ছিক)',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const Spacer(),
                  Icon(
                    _showAdvanced ? Icons.expand_less : Icons.expand_more,
                    size: 20,
                    color: AppColors.outline,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildInput(
                          label: 'বয়স',
                          controller: _ageController,
                          icon: Icons.cake_outlined,
                          hint: '০',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInput(
                          label: 'দাঁত',
                          controller: _teethController,
                          icon: Icons.tag,
                          hint: '০',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildInput(
                    label: 'বিক্রেতার নাম',
                    controller: _sellerController,
                    icon: Icons.person_outline,
                    hint: 'নাম লিখুন',
                    isNumber: false,
                  ),
                ],
              ),
            ),
            crossFadeState: _showAdvanced ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 400),
            sizeCurve: Curves.easeInOutCubic,
            firstCurve: Curves.easeOut,
            secondCurve: Curves.easeIn,
          ),

          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              FocusScope.of(context).unfocus();
              _calculate();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('ওজন হিসাব করুন'),
                SizedBox(width: 8),
                Icon(Icons.analytics_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    String hint = '০.০০',
    bool isNumber = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: Icon(icon, color: AppColors.outline),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard() {
    return FadeInUp(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Column(
          children: [
            Text('আনুমানিক ওজন', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  _calculatedWeight!.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Text('কেজি', style: Theme.of(context).textTheme.headlineSmall),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  final record = AnimalRecord.calculate(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    type: _selectedType,
                    length: double.parse(_lengthController.text),
                    chest: double.parse(_chestController.text),
                    age: _ageController.text,
                    teeth: _teethController.text,
                    seller: _sellerController.text,
                  );
                  ref.read(animalRecordProvider.notifier).addRecord(record);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'রেকর্ড সংরক্ষণ করা হয়েছে',
                        style: TextStyle(fontFamily: 'Hind Siliguri'),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save_outlined),
                    SizedBox(width: 8),
                    Text('রেকর্ড সংরক্ষণ করুন'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 16,
                  color: AppColors.outline,
                ),
                const SizedBox(width: 4),
                Text(
                  'এই পরিমাপটি একটি আনুমানিক ওজন মাত্র।',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FadeInUp extends StatefulWidget {
  final Widget child;
  const FadeInUp({super.key, required this.child});

  @override
  State<FadeInUp> createState() => _FadeInUpState();
}

class _FadeInUpState extends State<FadeInUp> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _opacity = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutQuad));
    _offset = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _offset, child: widget.child),
    );
  }
}

class SavedRecordsPage extends ConsumerWidget {
  const SavedRecordsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(animalRecordProvider);

    if (records.isEmpty) {
      return Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 64, 24, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'সংরক্ষিত রেকর্ড',
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'আপনার খামারের সকল তথ্য',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 32),
              const EmptyStateWidget(),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 120),
        itemCount: records.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'সংরক্ষিত রেকর্ড',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'আপনার খামারের সকল তথ্য',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 32),
              ],
            );
          }
          return RecordCard(record: records[index - 1]);
        },
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 80),
          Icon(
            Icons.inventory_2_outlined,
            size: 64,
            color: AppColors.outlineMedium,
          ),
          const SizedBox(height: 24),
          Text(
            'কোন রেকর্ড পাওয়া যায়নি',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class RecordCard extends ConsumerWidget {
  final AnimalRecord record;

  const RecordCard({super.key, required this.record});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryFixed,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.pets, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.type.displayName,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  'ওজন: ${record.calculatedWeight.toStringAsFixed(1)} কেজি',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: AppColors.primary,
                  ),
                ),
                if (record.age.isNotEmpty || record.teethCount.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      '${record.age.isNotEmpty ? "বয়স: ${record.age}" : ""}${record.age.isNotEmpty && record.teethCount.isNotEmpty ? " • " : ""}${record.teethCount.isNotEmpty ? "দাঁত: ${record.teethCount}" : ""}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () =>
                ref.read(animalRecordProvider.notifier).deleteRecord(record.id),
          ),
        ],
      ),
    );
  }
}

class InformationPage extends StatelessWidget {
  const InformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'তথ্য ও নির্দেশিকা',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'কিভাবে ওজন পরিমাপ করবেন',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 32),
            const FormulaCard(),
            const SizedBox(height: 24),
            const StepCard(
              title: '১. পশুর দৈর্ঘ্য মাপুন',
              description: 'কাঁধের জয়েন্ট থেকে লেজের গোড়া পর্যন্ত ফিটা দিয়ে মেপে নিন।',
            ),
            const SizedBox(height: 16),
            const StepCard(
              title: '২. বুকের বেড় মাপুন',
              description: 'পশুর সামনের পায়ের ঠিক পিছন দিয়ে বুকের চারপাশে গোল করে মেপে নিন।',
            ),
            const SizedBox(height: 32),
            Text('সতর্কতা', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.secondaryFixedDim,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.onSecondaryFixed,
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'এই ওজনটি একটি গাণিতিক হিসাব। প্রকৃত ওজন এবং এর মধ্যে সামান্য কম-বেশি হতে পারে।',
                      style: TextStyle(
                        color: AppColors.onSecondaryFixed,
                        fontWeight: FontWeight.w500,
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
}

class FormulaCard extends StatelessWidget {
  const FormulaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(32),
      ),
      child: const Column(
        children: [
          Text(
            'শেফার ফর্মুলা (Schaeffer Formula)',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'ওজন (কেজি) = (দৈর্ঘ্য × বুকের বেড়²) ÷ ৬৬০',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class StepCard extends StatelessWidget {
  final String title;
  final String description;

  const StepCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
