import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  int _currentStep = 1;
  final List<String> _selectedIdentities = [];
  final List<String> _selectedProfessions = [];
  final List<String> _selectedInterests = [];
  final List<String> _selectedGoals = [];

  final List<String> _identities = [
    'Student', 'Freelancer', 'Parent', 'Working Professional', 'Entrepreneur', 'Recent Graduate'
  ];

  final List<String> _professions = [
    'Developer', 'Designer', 'Marketer', 'Teacher', 'Writer', 'Engineer', 'Healthcare', 'Sales', 'Other'
  ];

  final List<String> _interests = [
    'Photography', 'Coding', 'Fitness', 'Reading', 'Music', 'Gaming', 'Travel', 'Cooking', 'Art', 'Sports', 'Technology', 'Movies'
  ];

  final List<String> _goals = [
    'Learn Python', 'Get Fit', 'Build Startup', 'Learn Guitar', 'Read More', 'Network', 'Career Change', 'Skill Development'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Set Up Your Profile'),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(child: Text('Step $_currentStep of 2')),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: _currentStep == 1 ? _buildStep1() : _buildStep2(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: (_currentStep == 1 && (_selectedIdentities.isNotEmpty || _selectedProfessions.isNotEmpty)) ||
                         (_currentStep == 2 && _selectedInterests.isNotEmpty)
                  ? () {
                      if (_currentStep == 1) {
                        setState(() => _currentStep = 2);
                      } else {
                        // TODO: Complete Setup in Firestore
                        Navigator.pushReplacementNamed(context, '/home');
                      }
                    }
                  : null,
              child: Text(_currentStep == 1 ? 'Next' : 'Complete Setup'),
            ),
            const SizedBox(height: 16),
            if (_currentStep == 1)
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                child: const Text('Skip for now', style: TextStyle(color: Colors.grey)),
              )
            else
              TextButton(
                onPressed: () => setState(() => _currentStep = 1),
                child: const Text('← Back'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Tell us about yourself', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Select your dimensions to find relevant communities', style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        _buildSection('Identity (Select multiple)', _identities, _selectedIdentities),
        const SizedBox(height: 24),
        _buildSection('Profession (Select multiple)', _professions, _selectedProfessions),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () {
            // TODO: Show custom dialog
          },
          child: const Text('+ Add Custom'),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('What are you interested in?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        _buildSection('Interests (Select multiple)', _interests, _selectedInterests),
        const SizedBox(height: 24),
        _buildSection('Goals (Select multiple)', _goals, _selectedGoals),
      ],
    );
  }

  Widget _buildSection(String title, List<String> options, List<String> selectedList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selectedList.contains(option);
            return FilterChip(
              label: Text(option),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    if (selectedList.length < 10) selectedList.add(option);
                  } else {
                    selectedList.remove(option);
                  }
                });
              },
              selectedColor: AppTheme.primaryContainer,
              checkmarkColor: AppTheme.primaryBlue,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryBlue : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
