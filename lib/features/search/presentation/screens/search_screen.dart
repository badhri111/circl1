import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search communities, posts, users...',
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty 
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                )
              : null,
          ),
          onChanged: (val) => setState(() {}),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryBlue,
          indicatorColor: AppTheme.primaryBlue,
          tabs: const [
            Tab(text: 'Communities'),
            Tab(text: 'Posts'),
            Tab(text: 'Users'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCommunitiesResults(),
          _buildPostsResults(),
          _buildUsersResults(),
        ],
      ),
    );
  }

  Widget _buildCommunitiesResults() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.group, color: AppTheme.primaryBlue),
        ),
        title: const Text('r/WebDevelopment'),
        subtitle: const Text('1.2k members • #javascript #react'),
        onTap: () => Navigator.pushNamed(context, '/community/WebDevelopment'),
      ),
    );
  }

  Widget _buildPostsResults() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => ListTile(
        leading: const Icon(Icons.question_answer_outlined, color: AppTheme.primaryBlue),
        title: const Text('How to optimize React?'),
        subtitle: const Text('in r/WebDevelopment by @username • 2h ago'),
        onTap: () => Navigator.pushNamed(context, '/post/1'),
      ),
    );
  }

  Widget _buildUsersResults() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: const Text('username'),
        subtitle: const Text('Python Dev, Student • Rep: 450'),
        onTap: () {},
      ),
    );
  }
}
