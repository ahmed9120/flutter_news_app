import 'package:flutter/material.dart';
import 'package:news_app/core/theme_manager/color_pallete.dart';
import 'package:news_app/modules/home/view/article_list_view.dart';
import 'package:news_app/modules/home/view_model/home_view_model.dart';
import 'package:news_app/modules/home/widgets/tab_bar_item_widget.dart';
import 'package:news_app/network/api_requests.dart';
import 'package:provider/provider.dart';

import '../models/source_data_model.dart';

class CategoryDetailsView extends StatefulWidget {
  const CategoryDetailsView({super.key,});


  @override
  State<CategoryDetailsView> createState() => _CategoryDetailsViewState();
}

class _CategoryDetailsViewState extends State<CategoryDetailsView> {
@override
  void initState() {
    Provider.of<HomeViewModel>(context, listen: false).getSources();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    var theme= Theme.of(context);
    return Consumer<HomeViewModel>(
        builder:(context, provider,_){
          return Column(
            children: [
              DefaultTabController(length: provider.sourcesList.length
                , child: TabBar(
                  onTap: provider.changeTabIndex,
                  isScrollable: true,
                  indicator: BoxDecoration(),
                  indicatorColor: Colors.transparent,
                  indicatorWeight: 0,
                  labelPadding: EdgeInsets.symmetric(horizontal: 16),
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  tabs: provider.sourcesList.map((e){
                    return TabBarItemWidget(isSelected: provider.currentTabIndex== provider.sourcesList.indexOf(e),sourceDetailsModel: e);
                  }).toList(),

                ),
              ),
              SizedBox(height: 16,),
              if(provider.sourcesList.isNotEmpty) ArticleListView(sourceDetailsModel: provider.sourcesList[provider.currentTabIndex],)
            ],
          );
        }
    );
  }
}
