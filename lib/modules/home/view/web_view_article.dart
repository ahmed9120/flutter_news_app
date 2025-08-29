import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../models/article_data_model.dart';


class WebViewArticle extends StatelessWidget {
  const WebViewArticle({super.key});
  @override
  Widget build(BuildContext context) {
    ArticleDetailsModel article = ModalRoute.of(context)!.settings.arguments as ArticleDetailsModel;
    var controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      )
      ..loadRequest(Uri.parse(article.url!));
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:Text(article.articleSourceName!),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
