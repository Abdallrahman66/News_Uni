import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_uni/core/utils/app_colors.dart';
import 'package:news_uni/feature/details/details_screen.dart';
import '../../view_model/news_cubit.dart';
import '../../view_model/news_state.dart';
import '../widgets/news_articles_list.dart';
import '../widgets/news_app_bar.dart';

class AllNewsScreen extends StatefulWidget {
  const AllNewsScreen({super.key});

  @override
  State<AllNewsScreen> createState() => _AllNewsScreenState();
}

class _AllNewsScreenState extends State<AllNewsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().loadAllNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const NewsAppBar(sectionTitle: 'All News'),
            Expanded(
              child: BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  return NewsArticlesList(
                    section: state.allNews,
                    onRetry: () => context.read<NewsCubit>().loadAllNews(),
                    onArticleTap: (article) {
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(article: article),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeSScreen extends StatefulWidget {
  const HomeSScreen({super.key});

  @override
  State<HomeSScreen> createState() => _HomeSScreenState();
}

class _HomeSScreenState extends State<HomeSScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}


