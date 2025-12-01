import 'package:crave/colorss.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';


class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String selectedFilter = 'All';
  final List<String> filters = ['All', 'Likes', 'Comments', 'Follows', 'Offers'];

  // ------------------------------------------------------------------
  // Dummy data – swap with your API / stream / bloc
  // ------------------------------------------------------------------
  final List<Map<String, dynamic>> notifs = [
    {
      'type': 'like',
      'title': 'Rahul liked your post',
      'subtitle': '2 min ago',
      'avatar': 'assets/images/avatar1.jpg',
      'unread': true,
    },
    {
      'type': 'comment',
      'title': 'Sarah commented: “That pasta looks insane!”',
      'subtitle': '15 min ago',
      'avatar': 'assets/images/avatar2.jpg',
      'unread': true,
    },
    {
      'type': 'follow',
      'title': 'Deepika started following you',
      'subtitle': '1 hour ago',
      'avatar': 'assets/images/avatar3.jpg',
      'unread': false,
    },
    {
      'type': 'offer',
      'title': '₹50 off on your next order',
      'subtitle': 'Tap to redeem • 3 hours ago',
      'avatar': null,
      'unread': true,
    },
    {
      'type': 'like',
      'title': 'Aditya and 3 others liked your collection',
      'subtitle': 'Yesterday',
      'avatar': 'assets/images/avatar4.jpg',
      'unread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = selectedFilter == 'All'
        ? notifs
        : notifs
            .where((n) => n['type'] == selectedFilter.toLowerCase())
            .toList();

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.textPrimary),
          onPressed: Navigator.of(context).pop,
        ),
        title: Text(
          'Notifications',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: GoogleFonts.poppins().fontFamily,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (var n in notifs) n['unread'] = false;
            }),
            child: Text(
              'Mark all read',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryOrange,
                fontFamily: GoogleFonts.poppins().fontFamily,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ----------------------------------------------------------
          // Horizontal filter chips (same style as CollectionsTab)
          // ----------------------------------------------------------
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final filter = filters[index];
                final isSelected = selectedFilter == filter;
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) => setState(() => selectedFilter = filter),
                    backgroundColor: AppColors.bgSecondary,
                    selectedColor: AppColors.primaryOrange.withOpacity(0.15),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.primaryOrange
                          : AppColors.textTertiary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 14,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryOrange
                          : AppColors.borderLight,
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                );
              },
            ),
          ),

          // ----------------------------------------------------------
          // List or empty state
          // ----------------------------------------------------------
          Expanded(
            child: filtered.isEmpty
                ? _empty()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        Divider(height: 1, color: AppColors.borderLight),
                    itemBuilder: (context, index) =>
                        _notificationTile(filtered[index]),
                  ),
          ),
        ],
      ),
    );
  }

  /* ------------------------------------------------------------------ */
  /* UI helpers                                                           */
  /* ------------------------------------------------------------------ */

  Widget _notificationTile(Map<String, dynamic> n) {
    final bool unread = n['unread'] ?? false;
    return Container(
      color: unread ? AppColors.bgOrangeLight.withOpacity(0.4) : null,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
        leading: _leading(n),
        title: Text(
          n['title'],
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 15,
            fontWeight: unread ? FontWeight.w600 : FontWeight.w500,
            color: AppColors.textPrimary,
            fontFamily: GoogleFonts.poppins().fontFamily,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            n['subtitle'],
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textTertiary,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ),
        trailing: unread
            ? Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryOrange,
                ),
              )
            : null,
        onTap: () => setState(() => n['unread'] = false),
      ),
    );
  }

  Widget _leading(Map<String, dynamic> n) {
    final avatar = n['avatar'];
    if (avatar != null) {
      return CircleAvatar(radius: 22, backgroundImage: AssetImage(avatar));
    }
    // type-based icon when no avatar
    IconData icon = LucideIcons.gift;
    switch (n['type']) {
      case 'like':
        icon = LucideIcons.heart;
        break;
      case 'comment':
        icon = LucideIcons.messageCircle;
        break;
      case 'follow':
        icon = LucideIcons.userPlus;
        break;
      case 'offer':
        icon = LucideIcons.tag;
        break;
    }
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryOrange.withOpacity(0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: AppColors.primaryOrange),
    );
  }

  Widget _empty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.bellOff, size: 56, color: AppColors.iconLight),
          const SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textTertiary,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}