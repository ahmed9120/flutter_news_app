import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/constants/app_assets.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/modules/home/view_model/home_view_model.dart';
import 'package:news_app/modules/home/widgets/category_data_item.dart';
import 'package:provider/provider.dart';
import 'category_details_view.dart';
import 'custom_drawer_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var theme= Theme.of(context);
    return ChangeNotifierProvider(
      create: (context){return HomeViewModel();},
      child: Consumer<HomeViewModel>(
        builder: (context, provider,_){
          return Scaffold(
            appBar: AppBar(
              title: Text(provider.selectedCategory==null?"Home":provider.selectedCategory!.title,style: theme.textTheme.bodyLarge,),
              centerTitle: true,
              actions: [Bounceable(onTap:(){Navigator.pushNamed(context, PageRoutesName.searchArticle);},child: Image.asset(AppAssets.search_icn, width: 25)), SizedBox(width: 16,)],
            ),
            drawer: CustomDrawerView(onTap: (){
              provider.onClickedOnCategory();
              Navigator.pop(context);
            },),
            body: provider.selectedCategory==null?Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Good Morning\nHere is Some News For You", style: theme.textTheme.headlineSmall,),
                    SizedBox(height: 16,),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index){
                          return CategoryDataItem(categoryData: provider.categoryList[index], index:index, onTap: provider.onClickedOnCategory,);
                        },
                        separatorBuilder: (_,_){
                          return SizedBox(height: 16,);
                        },
                        itemCount: provider.categoryList.length
                    )
                  ],
                ),
              ),
            ):CategoryDetailsView(),
          );
        },
      ),
    );
  }
}
