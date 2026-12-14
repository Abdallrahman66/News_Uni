import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_uni/core/utils/app_colors.dart';
import 'package:news_uni/feature/details/details_screen.dart';
import '../../view_model/news_cubit.dart';
import '../../view_model/news_state.dart';
import '../widgets/news_articles_list.dart';
import '../widgets/news_app_bar.dart';


class BitcoinScreen extends StatefulWidget {
  const BitcoinScreen({super.key});

  @override
  State<BitcoinScreen> createState() => _BitcoinScreenState();
}

class _BitcoinScreenState extends State<BitcoinScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().loadBitcoinNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const NewsAppBar(sectionTitle: 'Bitcoin News'),
            Expanded(
              child: BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  return NewsArticlesList(
                    section: state.bitcoin,
                    onRetry: () => context.read<NewsCubit>().loadBitcoinNews(),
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
