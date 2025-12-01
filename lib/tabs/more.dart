import 'package:crave/colorss.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class More extends StatefulWidget {
  const More({super.key});

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'More',
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.w300,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Explore more features',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Discover Section
              _buildSectionHeader('Discover'),
              Container(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.people_outline,
                      title: 'Find Users',
                      subtitle: 'Discover food lovers near you',
                      iconColor: AppColors.primaryOrange,
                      onTap: () {
                        // TODO: Navigate to find users page
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Find Users coming soon')),
                        );
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.explore_outlined,
                      title: 'Explore Places',
                      subtitle: 'Browse restaurants and cafes',
                      iconColor: AppColors.primaryRed,
                      onTap: () {
                        // TODO: Navigate to explore places
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Explore Places coming soon')),
                        );
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.local_fire_department_outlined,
                      title: 'Trending Now',
                      subtitle: 'See what\'s popular in your area',
                      iconColor: Colors.orange.shade700,
                      onTap: () {
                        // TODO: Navigate to trending
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Trending coming soon')),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Activity Section
              _buildSectionHeader('Activity'),
              Container(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.history,
                      title: 'Your Activity',
                      subtitle: 'View your posts and interactions',
                      iconColor: Colors.blue.shade600,
                      onTap: () {
                        // TODO: Navigate to activity
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Activity coming soon')),
                        );
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.bookmark_outline,
                      title: 'Saved Posts',
                      subtitle: 'Your bookmarked dishes',
                      iconColor: Colors.purple.shade600,
                      onTap: () {
                        // TODO: Navigate to saved posts
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Saved Posts coming soon')),
                        );
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.favorite_outline,
                      title: 'Liked Posts',
                      subtitle: 'Dishes you\'ve yummed',
                      iconColor: Colors.red.shade600,
                      onTap: () {
                        // TODO: Navigate to liked posts
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Liked Posts coming soon')),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Support Section
              _buildSectionHeader('Support'),
              Container(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.help_outline,
                      title: 'Help Center',
                      subtitle: 'Get answers to your questions',
                      iconColor: Colors.teal.shade600,
                      onTap: () {
                        _showHelpCenter();
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.contact_support_outlined,
                      title: 'Contact Us',
                      subtitle: 'Reach out to our support team',
                      iconColor: Colors.indigo.shade600,
                      onTap: () {
                        _showContactOptions();
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.bug_report_outlined,
                      title: 'Report a Problem',
                      subtitle: 'Help us improve Crave',
                      iconColor: Colors.amber.shade700,
                      onTap: () {
                        _showReportDialog();
                      },
                    ),
                    _buildDivider(),
                    _buildMenuItem(
                      icon: Icons.star_outline,
                      title: 'Rate Crave',
                      subtitle: 'Share your feedback',
                      iconColor: Colors.yellow.shade700,
                      onTap: () {
                        // TODO: Open app store rating
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Opening app store...')),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Settings Section
              _buildSectionHeader('Settings'),
              Container(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'Manage your account and preferences',
                      iconColor: AppColors.textPrimary,
                      onTap: () {
                       
                      },
                      trailing: Icons.chevron_right,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
    IconData? trailing,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 24,
          color: iconColor,
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Icon(
        trailing ?? Icons.chevron_right,
        color: AppColors.iconMedium,
        size: 20,
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.borderLight,
      indent: 88,
    );
  }

  void _showHelpCenter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Help Center',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    _buildHelpItem(
                      'How do I create a post?',
                      'Tap the + button in the navigation bar, add a photo, fill in the details, and tap POST.',
                    ),
                    _buildHelpItem(
                      'How do I find dishes near me?',
                      'The feed automatically shows posts from users near your location. You can adjust the radius in Settings.',
                    ),
                    _buildHelpItem(
                      'How do I follow other users?',
                      'Visit their profile and tap the Follow button. You\'ll see their posts in your Following feed.',
                    ),
                    _buildHelpItem(
                      'What are Yums?',
                      'Yums are like likes - tap the heart icon to yum a dish you love!',
                    ),
                    _buildHelpItem(
                      'How do I save a post?',
                      'Tap the bookmark icon on any post to save it for later. View saved posts in More > Saved Posts.',
                    ),
                    _buildHelpItem(
                      'Can I change my location?',
                      'Yes! Tap the location icon in the top bar to change your search area.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHelpItem(String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            answer,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textTertiary,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  void _showContactOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Contact Us',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 24),
            _buildContactOption(
              icon: Icons.email_outlined,
              title: 'Email',
              subtitle: 'support@craveapp.com',
              onTap: () {
                // TODO: Open email
              },
            ),
            const SizedBox(height: 12),
            _buildContactOption(
              icon: Icons.chat_bubble_outline,
              title: 'Live Chat',
              subtitle: 'Chat with our support team',
              onTap: () {
                // TODO: Open chat
              },
            ),
            const SizedBox(height: 12),
            _buildContactOption(
              icon: Icons.phone_outlined,
              title: 'Phone',
              subtitle: '+91 80 1234 5678',
              onTap: () {
                // TODO: Open phone dialer
              },
            ),
            const SizedBox(height: 12),
            _buildContactOption(
              icon: Icons.language,
              title: 'Website',
              subtitle: 'www.craveapp.com',
              onTap: () {
                // TODO: Open website
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.bgSecondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: AppColors.primaryOrange,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.iconMedium,
            ),
          ],
        ),
      ),
    );
  }

  void _showReportDialog() {
    final TextEditingController reportController = TextEditingController();
    String selectedIssue = 'Bug';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Report a Problem',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Issue Type',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedIssue,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                items: ['Bug', 'Feature Request', 'Content Issue', 'Other']
                    .map((issue) => DropdownMenuItem(
                          value: issue,
                          child: Text(
                            issue,
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ))
                    .toList(),
                onChanged: (value) {
                  selectedIssue = value!;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Description',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: reportController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Describe the issue in detail...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Submit report to backend
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Report submitted. Thank you!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Submit',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}