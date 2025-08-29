import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/article_data_model.dart';

class NewCardView extends StatefulWidget {
  const NewCardView({super.key, required this.article});
  final ArticleDetailsModel article;

  @override
  State<NewCardView> createState() => _NewCardViewState();
}

class _NewCardViewState extends State<NewCardView> {
  String calculateTimeAgo(String publishedAt){
    Duration diff= DateTime.now().difference(DateTime.parse(publishedAt));
    if(diff.inDays>=365){
      int years=(diff.inDays/365).floor();
      return "$years Year${years>1?"s":""} ago";
    }else if(diff.inDays>=30){
      int months=(diff.inDays/30).floor();
      return "$months Month${months>1?"s":""} ago";
    }else if(diff.inDays>=1){
      int days=diff.inDays;
      return "$days Day${days>1?"s":""} ago";
    }else if(diff.inHours>=1){
      int hours=diff.inHours;
      return "$hours Hours${hours>1?"s":""} ago";
    }else if(diff.inMinutes>=365){
      int minutes=diff.inMinutes;
      return "$minutes Minutes${minutes>1?"s":""} ago";
    }else{
      return "Now";
    }
  }
  String timeAgo="";
  @override
  void initState() {
    super.initState();
    timeAgo= calculateTimeAgo(widget.article.publishedAt!);
  }
  @override
  Widget build(BuildContext context) {
    var theme=Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(width: 1,color:theme.primaryColor ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          CachedNetworkImage(
            imageUrl: widget.article.urlToImage??"",
            imageBuilder: (context, imageProvider) => Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover
                ),
              ),
            ),
            placeholder: (context, url) => Container(color:Colors.black12,height: 220,child: Center(child: CircularProgressIndicator()),),
            errorWidget: (context, url, error) => Container(color:Colors.black12,height: 220,child: Center(child: Icon(Icons.error,size: 50,)),),
          ),
          Text(widget.article.title??"", style: theme.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w700),),
          Row(
            children: [
              Expanded(child: Text("By: ${widget.article.author!.isNotEmpty ? widget.article.author: widget.article.articleSourceName}", style: theme.textTheme.bodySmall,)),
              Spacer(),
              Text(timeAgo, style: theme.textTheme.bodySmall,),
            ],
          )
        ],
      ),
    );
  }
}
