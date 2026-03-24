import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class CommunityDetailScreen extends StatelessWidget {
  final String communityId;
  const CommunityDetailScreen({super.key, required this.communityId});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text('r/$communityId', style: const TextStyle(color: Colors.white)),
                  background: Container(
                    color: AppTheme.primaryBlue,
                    child: const Icon(Icons.group, size: 80, color: Colors.white24),
                  ),
                ),
                actions: [
                  IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('1,234 members', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('234 posts', style: TextStyle(color: Colors.grey.shade600)),
                            ],
                          ),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade200,
                                  foregroundColor: Colors.black,
                                  minimumSize: const Size(100, 40),
                                ),
                                child: const Text('Joined'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () => Navigator.pushNamed(context, '/create-post'),
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(80, 40),
                                ),
                                child: const Text('Post'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Community for web developers to discuss frameworks, best practices and career advice.',
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      const Wrap(
                        spacing: 8,
                        children: [
                          Text('#javascript', style: TextStyle(color: AppTheme.primaryBlue)),
                          Text('#react', style: TextStyle(color: AppTheme.primaryBlue)),
                          Text('#nodejs', style: TextStyle(color: AppTheme.primaryBlue)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  const TabBar(
                    labelColor: AppTheme.primaryBlue,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppTheme.primaryBlue,
                    tabs: [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Members'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: const TabBarView(
            children: [
              PostsTab(),
              AboutTab(),
              MembersTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}

class PostsTab extends StatelessWidget {
  const PostsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 10,
      itemBuilder: (context, index) {
        // Reuse PostCard from FeedScreen if exported, otherwise redefine
        return const ListTile(title: Text('Post Title Here'), subtitle: Text('Post content snippet...'));
      },
    );
  }
}

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Full community description with all details...'),
          SizedBox(height: 24),
          Text('Community Rules', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('1. Be respectful\n2. No spam\n3. Use appropriate flairs'),
        ],
      ),
    );
  }
}

class MembersTab extends StatelessWidget {
  const MembersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: const Text('username'),
          subtitle: const Text('Developer'),
          trailing: TextButton(onPressed: () {}, child: const Text('Message')),
        );
      },
    );
  }
}
