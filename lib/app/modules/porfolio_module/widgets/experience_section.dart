import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_colors.dart'; // Assuming AppColors is in this path

class ExperienceSection extends StatelessWidget {
  final Key? sectionKey;
  const ExperienceSection({super.key, this.sectionKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          Text(
            'Building Solutions that Matter',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 36,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Professional journey in mobile app development',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              color: AppColors.bodyText,
            ),
          ),
          const SizedBox(height: 60),
          const Column(
            children: [
              ExperienceCard(
                title: 'Senior Flutter Developer',
                company: 'TechCorp Solutions',
                period: '2022 - Present',
                description: 'Leading mobile app development team, architecting scalable Flutter applications, and mentoring junior developers. Delivered 5+ production apps with 100k+ downloads.',
                achievements: [
                  'Reduced app loading time by 40%',
                  'Implemented CI/CD pipeline',
                  'Led team of 4 developers',
                ],
              ),
              SizedBox(height: 32),
              ExperienceCard(
                title: 'Flutter Developer',
                company: 'StartupHub Inc.',
                period: '2020 - 2022',
                description: 'Developed cross-platform mobile applications for various clients, focusing on e-commerce and social media platforms. Collaborated with design teams to create pixel-perfect UIs.',
                achievements: [
                  'Built 8+ client applications',
                  'Achieved 4.8+ app store ratings',
                  'Integrated 15+ third-party APIs',
                ],
              ),
              SizedBox(height: 32),
              ExperienceCard(
                title: 'Mobile App Developer',
                company: 'Digital Agency Pro',
                period: '2019 - 2020',
                description: 'Started career in mobile development, working on native Android and iOS apps before transitioning to Flutter. Gained expertise in mobile UI/UX principles.',
                achievements: [
                  'Transitioned from native to Flutter',
                  'Completed 12+ mobile projects',
                  'Learned modern development practices',
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ExperienceCard extends StatelessWidget {
  final String title;
  final String company;
  final String period;
  final String description;
  final List<String> achievements;

  const ExperienceCard({
    super.key,
    required this.title,
    required this.company,
    required this.period,
    required this.description,
    required this.achievements,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.tertiary.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.tertiary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$company • $period',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.tertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                    color: AppColors.bodyText,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Key Achievements:',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                ...achievements.map((achievement) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 16,
                          color: AppColors.tertiary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            achievement,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.bodyText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
