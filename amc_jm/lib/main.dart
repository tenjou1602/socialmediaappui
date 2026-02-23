import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.light),
        useMaterial3: true,
      ),
      home: SocialFeedUI(),
    );
  }
}

/// Your asset images — add more under assets/ and list here (e.g. assets/photo1.jpg).
const List<String> _myAssets = [
  'assets/bg.jpg','gala.jpg','morning.webp'
  // Add more: 'assets/photo1.jpg', 'assets/photo2.png',
];

/// Simple Facebook-style feed UI only — walang function, UI lang.
class SocialFeedUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'News',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(icon: Icon(Icons.search, color: Colors.black87), onPressed: () {}),
          IconButton(icon: Icon(Icons.message_rounded, color: Colors.black87), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildCreatePostStrip(context),
            Divider(height: 8, thickness: 8, color: Colors.grey[300]),
            _buildFeedPost(
              context,
              name: 'Juan Dela Cruz',
              avatarLetter: 'J',
              time: '2h',
              text: 'Good morning! Magandang umaga sa lahat. ☀️',
              hasImage: true,
              avatarAsset: _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageAsset: _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageColor: Colors.blue[100],
              likes: '24',
              comments: '3',
              shares: '1',
            ),
            _buildFeedPost(
              context,
              name: 'Maria Santos',
              avatarLetter: 'M',
              time: '5h',
              text: 'Lunch with the team today. Salamat sa lahat! 🙏',
              hasImage: true,
              avatarAsset: _myAssets.length > 1 ? _myAssets[1] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageAsset: _myAssets.length > 1 ? _myAssets[1] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              likes: '12',
              comments: '5',
            ),
            _buildFeedPost(
              context,
              name: 'Pedro Reyes',
              avatarLetter: 'P',
              time: '1d',
              text: 'Weekend vibes. Tara gala tayo! 🏖️',
              hasImage: true,
              avatarAsset: _myAssets.length > 2 ? _myAssets[2] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageAsset: _myAssets.length > 2 ? _myAssets[2] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageColor: Colors.amber[100],
              likes: '89',
              comments: '12',
              shares: '4',
            ),
            _buildFeedPost(
              context,
              name: 'Ana Garcia',
              avatarLetter: 'A',
              time: '2d',
              text: 'New project done. Happy Monday everyone!',
              hasImage: true,
              avatarAsset: _myAssets.length > 3 ? _myAssets[3] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              imageAsset: _myAssets.length > 3 ? _myAssets[3] : _myAssets.isNotEmpty ? _myAssets[0] : null,
              likes: '45',
              comments: '8',
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Color(0xFF1877F2),
        unselectedItemColor: Colors.grey[600],
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.ondemand_video), label: 'Watch'),
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Groups'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildCreatePostStrip(BuildContext context) {
    final avatarAsset = _myAssets.isNotEmpty ? _myAssets[0] : null;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.grey[300],
            backgroundImage: avatarAsset != null ? AssetImage(avatarAsset) : null,
            child: avatarAsset == null ? Text('Y', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)) : null,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                "What's on your mind?",
                style: TextStyle(color: Colors.grey[700], fontSize: 17),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedPost(
    BuildContext context, {
    required String name,
    required String avatarLetter,
    required String time,
    required String text,
    required bool hasImage,
    Color? imageColor,
    String? avatarAsset,
    String? imageAsset,
    required String likes,
    required String comments,
    String? shares,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            leading: CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFF1877F2),
              backgroundImage: avatarAsset != null ? AssetImage(avatarAsset) : null,
              child: avatarAsset == null
                  ? Text(avatarLetter, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))
                  : null,
            ),
            title: Text(name, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            subtitle: Text(time, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            trailing: Icon(Icons.more_horiz, color: Colors.grey[600]),
          ),
          // Caption
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Text(text, style: TextStyle(fontSize: 15, height: 1.3)),
          ),
          if (hasImage)
            Container(
              margin: EdgeInsets.only(top: 12),
              height: 280,
              width: double.infinity,
              color: imageColor ?? Colors.grey[300],
              child: imageAsset != null
                  ? Image.asset(
                      imageAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Icon(Icons.image_outlined, size: 64, color: Colors.grey[400]),
                      ),
                    )
                  : Center(
                      child: Icon(Icons.image_outlined, size: 64, color: Colors.grey[400]),
                    ),
            ),
          // Like, Comment, Share
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.thumb_up_outlined, size: 18, color: Colors.grey[600]),
                SizedBox(width: 4),
                Text(likes, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                Spacer(),
                Text('$comments comments', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                if (shares != null) ...[
                  SizedBox(width: 12),
                  Text('$shares shares', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                ],
              ],
            ),
          ),
          Divider(height: 1),
          // Action row: Like, Comment, Share
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionButton(context, Icons.thumb_up_outlined, 'Like'),
              _actionButton(context, Icons.chat_bubble_outline, 'Comment'),
              _actionButton(context, Icons.share_outlined, 'Share'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton(BuildContext context, IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 22, color: Colors.grey[700]),
      label: Text(label, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w500)),
    );
  }
}
