import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:news_app/modules/home/models/source_data_model.dart';
import 'package:news_app/modules/home/view_model/home_view_model.dart';
import 'package:news_app/modules/home/widgets/new_card_view.dart';
import 'package:provider/provider.dart';
import '../widgets/article_bottom_sheet_view.dart';

class ArticleListView extends StatefulWidget {
  const ArticleListView({super.key,required this.sourceDetailsModel});
  final SourceDetailsModel sourceDetailsModel;

  @override
  State<ArticleListView> createState() => _ArticleListViewState();
}

class _ArticleListViewState extends State<ArticleListView> {
  @override
  void initState() {
    Provider.of<HomeViewModel>(context, listen: false).getArticles(widget.sourceDetailsModel.id);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, provider,_){
        return Expanded(
          child: ListView.separated(
              itemBuilder: (context, index){
                return Bounceable(
                    onTap:(){
                      showMaterialModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (context) => ArticleBottomSheetView(article: provider.articlesList[index]),
                      );
                    },
                    child: NewCardView(article: provider.articlesList[index]));
              },
              separatorBuilder: (_,_){
                return SizedBox(height: 16,);
              }, itemCount: provider.articlesList.length
          ),
        );
      }
    );

  }
}
