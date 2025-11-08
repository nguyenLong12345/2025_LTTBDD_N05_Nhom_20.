import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../providers/app_provider.dart';
import '../widgets/common_widgets.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  final TextEditingController _postController = TextEditingController();

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
      ),
      body: _buildFeedTab(),
    );
  }

  Widget _buildFeedTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCreatePostCard(),
          const SizedBox(height: 16),
          _buildPostsList(),
        ],
      ),
    );
  }

  Widget _buildCreatePostCard() {
    return CustomCard(
      child: Column(
        children: [
          Row(
            children: [
              CustomAvatar(
                initials: 'Bạn',
                radius: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomInput(
                  controller: _postController,
                  hintText: 'Bạn đang nghĩ gì?',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              CustomButton(
                text: 'Ảnh',
                type: ButtonType.ghost,
                size: ButtonSize.small,
                icon: LucideIcons.image,
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              CustomButton(
                text: 'Cảm xúc',
                type: ButtonType.ghost,
                size: ButtonSize.small,
                icon: LucideIcons.smile,
                onPressed: () {},
              ),
              const Spacer(),
              CustomButton(
                text: 'Đăng bài',
                size: ButtonSize.small,
                onPressed: () {
                  if (_postController.text.isNotEmpty) {
                    // Add post logic here
                    _postController.clear();
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPostsList() {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        if (appProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        
        if (appProvider.posts.isEmpty) {
          return const Center(
            child: Text('Chưa có bài đăng nào'),
          );
        }
        
        return Column(
          children: appProvider.posts.map((post) => _buildPostCard(post)).toList(),
        );
      },
    );
  }

  Widget _buildPostCard(dynamic post) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomAvatar(
                initials: post.avatar,
                radius: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.author,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${post.major} • ${post.time}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            post.content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Consumer<AppProvider>(
                builder: (context, appProvider, child) {
                  return GestureDetector(
                    onTap: () => appProvider.togglePostLike(post.id),
                    child: Row(
                      children: [
                        Icon(
                          post.liked ? LucideIcons.heart : LucideIcons.heart,
                          size: 20,
                          color: post.liked ? Colors.red : Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${post.likes}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  );
                },
              ),
              Row(
                children: [
                  const Icon(
                    LucideIcons.messageSquare,
                    size: 20,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${post.comments}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(
                    LucideIcons.share2,
                    size: 20,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${post.shares}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

}
