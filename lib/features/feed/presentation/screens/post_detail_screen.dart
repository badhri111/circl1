import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class PostDetailScreen extends StatelessWidget {
  final String postId;
  const PostDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post'),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(child: Icon(Icons.person)),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('username', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('2h ago', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('Question', style: TextStyle(fontSize: 10, color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'How to optimize React renders?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'I\'m working on a large React app and noticed performance issues. I\'ve tried using useMemo and useCallback but it\'s still not enough. Any suggestions?',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 8,
                    children: [
                      Text('#react', style: TextStyle(color: AppTheme.primaryBlue)),
                      Text('#performance', style: TextStyle(color: AppTheme.primaryBlue)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.arrow_upward, size: 20, color: Colors.grey),
                      const SizedBox(width: 4),
                      const Text('42'),
                      const SizedBox(width: 16),
                      const Icon(Icons.arrow_downward, size: 20, color: Colors.grey),
                      const SizedBox(width: 24),
                      const Icon(Icons.chat_bubble_outline, size: 20, color: Colors.grey),
                      const SizedBox(width: 4),
                      const Text('12'),
                      const Spacer(),
                      IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.bookmark_outline), onPressed: () {}),
                    ],
                  ),
                  const Divider(height: 32),
                  const Text('Comments (12)', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return const CommentCard();
                    },
                  ),
                ],
              ),
            ),
          ),
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Add a comment...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                maxLines: 3,
                minLines: 1,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send, color: AppTheme.primaryBlue),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class CommentCard extends StatelessWidget {
  const CommentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 20)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('comment_user', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(width: 8),
                  Text('5m ago', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
              const SizedBox(height: 4),
              const Text('Have you tried using React DevTools to profile your components? That usually helps identify bottlenecks.'),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.arrow_upward, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  const Text('5', style: TextStyle(fontSize: 12)),
                  const SizedBox(width: 12),
                  const Icon(Icons.arrow_downward, size: 16, color: Colors.grey),
                  const SizedBox(width: 16),
                  const Text('Reply', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
