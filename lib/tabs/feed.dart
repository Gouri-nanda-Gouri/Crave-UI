import 'package:crave/tabs/createpost.dart';
import 'package:flutter/material.dart';
import 'package:crave/colorss.dart';
import 'package:google_fonts/google_fonts.dart';

class FeedTab extends StatefulWidget {
  const FeedTab({Key? key}) : super(key: key);

  @override
  State<FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends State<FeedTab> {
  // Mock data - replace with your Firebase data later
  final List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Sarah Johnson',
      'userImage': 'https://i.pravatar.cc/150?img=1',
      'dishName': 'Truffle Pasta',
      'restaurant': 'La Cucina',
      'price': '₹850',
      'tags': ['#DateNight', '#Italian'],
      'image': 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=800',
      'yums': 234,
      'time': '2h ago',
    },
    {
      'userName': 'Mike Chen',
      'userImage': 'https://i.pravatar.cc/150?img=2',
      'dishName': 'Spicy Ramen',
      'restaurant': 'Ramen House',
      'price': '₹450',
      'tags': ['#QuickBite', '#Comfort'],
      'image': 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=800',
      'yums': 189,
      'time': '5h ago',
    },
    {
      'userName': 'Emma Wilson',
      'userImage': 'https://i.pravatar.cc/150?img=3',
      'dishName': 'Avocado Toast',
      'restaurant': 'Cafe Bliss',
      'price': '₹320',
      'tags': ['#Breakfast', '#Healthy'],
      'image': 'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?w=800',
      'yums': 412,
      'time': '1d ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  // Logo
                  

                  // App Name
                  Text(
                    'Crave',
                    style: GoogleFonts.poppins(
                      fontSize: 26,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const Spacer(),

                  // Create Post Button
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreatePostScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.add,
                      size: 18,
                      color: Colors.white,
                    ),
                    label: Text(
                      'Create',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Notifications Icon
                  IconButton(
                    onPressed: () {
                      // TODO: Navigate to notifications
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Notifications coming soon'),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.notifications_outlined,
                      color: AppColors.textPrimary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            // Filter Chips
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('All', true),
                    _buildFilterChip('Italian', false),
                    _buildFilterChip('Chinese', false),
                    _buildFilterChip('Desserts', false),
                    _buildFilterChip('Healthy', false),
                    _buildFilterChip('Fast Food', false),
                  ],
                ),
              ),
            ),

            // Posts List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _posts.length,
                itemBuilder: (context, index) {
                  return _buildPostCard(_posts[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isActive,
        onSelected: (selected) {
          setState(() {});
        },
        backgroundColor: Colors.white,
        selectedColor: AppColors.primaryBlack,
        labelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isActive ? Colors.white : AppColors.textTertiary,
          letterSpacing: 0.5,
        ),
        side: BorderSide(
          color: isActive ? AppColors.primaryBlack : AppColors.borderLight,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(post['userImage']),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post['userName'],
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        post['time'],
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.more_horiz,
                    color: AppColors.iconMedium,
                  ),
                  onPressed: () {
                    _showPostOptions(context);
                  },
                ),
              ],
            ),
          ),

          // Dish Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(0),
              topRight: Radius.circular(0),
            ),
            child: Image.network(
              post['image'],
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Post Info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dish Name and Price
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        post['dishName'],
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      post['price'],
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Restaurant
                Text(
                  post['restaurant'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),

                // Tags
                Wrap(
                  spacing: 8,
                  children: (post['tags'] as List<String>)
                      .map((tag) => Text(
                            tag,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: AppColors.primaryOrange,
                              fontWeight: FontWeight.w600,
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 16),

                // Actions
                Row(
                  children: [
                    _buildActionButton(
                      Icons.favorite_border,
                      '${post['yums']} Yums',
                      () {},
                    ),
                    const SizedBox(width: 24),
                    _buildActionButton(
                      Icons.chat_bubble_outline,
                      'Comment',
                      () {},
                    ),
                    const Spacer(),
                    _buildActionButton(
                      Icons.bookmark_border,
                      '',
                      () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 22, color: AppColors.textPrimary),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.bookmark_border, color: AppColors.textPrimary),
              title: Text(
                'Save Post',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Post saved')),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.share_outlined, color: AppColors.textPrimary),
              title: Text(
                'Share Post',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement share
              },
            ),
            ListTile(
              leading: Icon(Icons.link, color: AppColors.textPrimary),
              title: Text(
                'Copy Link',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link copied')),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.report_outlined, color: AppColors.primaryRed),
              title: Text(
                'Report Post',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryRed,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement report
              },
            ),
          ],
        ),
      ),
    );
  }
}