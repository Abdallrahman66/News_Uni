import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_uni/core/utils/app_colors.dart';
import '../../../../details/details_screen.dart';
import '../../view_model/news_cubit.dart';
import '../../view_model/news_state.dart';
import '../widgets/news_articles_list.dart';
import '../widgets/news_app_bar.dart';

class BusinessScreen extends StatefulWidget {
  const BusinessScreen({super.key});

  @override
  State<BusinessScreen> createState() => _BusinessScreenState();
}

class _BusinessScreenState extends State<BusinessScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().loadBusinessNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const NewsAppBar(sectionTitle: 'Business News'),
            Expanded(
              child: BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  return NewsArticlesList(
                    section: state.business,
                    onRetry: () => context.read<NewsCubit>().loadBusinessNews(),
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
