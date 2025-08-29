import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:provider/provider.dart';

import '../../home/widgets/article_bottom_sheet_view.dart';
import '../../home/widgets/new_card_view.dart';
import '../view_model/search_view_model.dart';

class SearchArticleView extends StatelessWidget {
  const SearchArticleView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController _controller= TextEditingController();
    var theme= Theme.of(context);
    return Container(
      color: Colors.white,
      child: ChangeNotifierProvider(
        create: (context){return SearchViewModel();},
        child: SafeArea(
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Consumer<SearchViewModel>(
                builder: (context, provider,_){
                  return Column(
                    children: [
                      SizedBox(height: 16,),
                      Container(
                        height: 62,
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          border: Border.all(width: 2, color:theme.primaryColor ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _controller,
                                onFieldSubmitted: provider.onFiledSubmit(_controller.text),
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.search, size: 30,),
                                  hintText: "Search",
                                  hintStyle: theme.textTheme.bodyLarge,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                              ),
                            ),
                            Bounceable(onTap:(){Navigator.pop(context);},child: Icon(Icons.close, size: 30,))
                          ],
                        ),

                      ),
                      Expanded(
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
                      )
                    ],
                  );
                },
              ),
            ),
          ),
        ),
    ),
    );

  }


}

