import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/dio_client.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../bloc/post_bloc.dart';
import 'post_detail_page.dart';
import 'post_form_page.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  static const routeName = '/posts';

  Widget _buildListImageWidget(
    DioClient dioClient,
    String imageUrl, {
    Duration downloadDelay = Duration.zero,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: double.infinity,
      height: 200,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        height: 200,
        color: Colors.grey[200],
        child: const Center(child: CircularProgressIndicator()),
      ), // Container
      errorWidget: (context, url, error) {
        return Container(
          height: 200,
          color: Colors.grey[300],
          child: const Icon(Icons.broken_image, size: 64, color: Colors.grey),
        ); // Container
      },
      // ); // CachedNetworkImage
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laravel Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                context.read<PostBloc>().add(const PostRefreshed()),
          ), // IconButton
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(const AuthLogoutRequested());
            },
          ), // IconButton
        ],
      ), // AppBar
      body: BlocConsumer<PostBloc, PostState>(
        listener: (context, state) {
          if (state.status == PostStatus.success && state.message.isNotEmpty) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final dioClient = context.read<DioClient>();
          switch (state.status) {
            case PostStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case PostStatus.failure:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.message.isNotEmpty ? state.message : 'Error',
                        textAlign: TextAlign.center,
                      ), // Text
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<PostBloc>().add(const PostRefreshed()),
                        child: const Text('Coba Lagi'),
                      ), // ElevatedButton
                    ],
                  ), // Column
                ), // Padding
              ); // Center
            case PostStatus.success:
              if (state.posts.isEmpty) {
                return const Center(child: Text('Data kosong'));
              }
              return RefreshIndicator(
                onRefresh: () async =>
                    context.read<PostBloc>().add(const PostRefreshed()),
                child: ListView.builder(
                  itemCount: state.posts.length,
                  itemBuilder: (context, index) {
                    final post = state.posts[index];
                    // Stagger image downloads: delay each by index * 1 second
                    // This prevents concurrent requests from overwhelming server
                    final downloadDelay = Duration(seconds: index);

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ), // EdgeInsets.symmetric
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<PostBloc>(),
                              child: PostDetailPage(post: post),
                            ), // BlocProvider.value
                          ), // MaterialPageRoute
                        ), // InkWell
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (post.imageUrl != null)
                              ClipRRect(
                                borderRadius:
                                    const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ), // BorderRadius.vertical
                                child: _buildListImageWidget(
                                    dioClient,
                                    post.imageUrl!,
                                    downloadDelay: downloadDelay,
                                ), // ClipRRect
                              ), // // CachedNetworkImage

                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    post.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ), // Text
                                  const SizedBox(height: 8),
                                  Text(
                                    'Oleh ${post.author}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall,
                                  ), // Text
                                  const SizedBox(height: 8),
                                  Text(
                                    post.article,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ), // Text
                                ],
                              ), // Column
                            ), // Padding
                          ],
                        ), // Column
                      ), // InkWell
                    ); // Card
                  },
                ), // ListView.builder
              ); // RefreshIndicator
            case PostStatus.initial:
              return const SizedBox.shrink();
          }
        },
      ), // BlocConsumer
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<PostBloc>(),
              child: const PostFormPage(),
            ), // BlocProvider.value
          ), // MaterialPageRoute
        ), // onPressed
        child: const Icon(Icons.add),
      ), // FloatingActionButton
    ); // Scaffold
  }
}