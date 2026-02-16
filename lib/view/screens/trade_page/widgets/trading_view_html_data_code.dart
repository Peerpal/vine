class TradingViewHtmlDataCode {
  static String cryptoNameAndSource(String name, {required int height, required bool themeDark}) {
    return """
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$name</title>

  <!-- Other head elements go here -->

</head>
<body>
 <!-- TradingView Widget BEGIN -->


  <script type="text/javascript" src="https://s3.tradingview.com/tv.js"></script>
  <script type="text/javascript">
  new TradingView.widget(
  {
  "width": "100%",
  "height": $height,
  "symbol": "$name",
  "interval": "D",
  "timezone": "Etc/UTC",
  "theme": "${themeDark == true ? 'dark' : 'light'}",
  "style": "1",
  "locale": "en",
  "enable_publishing": false,
  "allow_symbol_change": true,
  "container_id": "tradingview_92622"
}
  );
  </script>

<!-- TradingView Widget END -->

</body>
</html>

""";
  }

  static String binaryTradeChart(String name, {required int height, required bool themeDark}) {
    return """
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$name</title>

  <!-- Other head elements go here -->

</head>
<body>
 <!-- TradingView Widget BEGIN -->
<div class="tradingview-widget-container" style="height:100%;width:100%">
  <div class="tradingview-widget-container__widget" style="height:calc(100% - 32px);width:100%"></div>
  <script type="text/javascript" src="https://s3.tradingview.com/external-embedding/embed-widget-advanced-chart.js" async>
  {  
  "width": "100%",
    "height": "350",
  "symbol": "$name",
  "interval": "1",
  "timezone": "Etc/UTC",
  "theme": "${themeDark == true ? 'dark' : 'light'}",
  "style": "3",
  "locale": "en",
  "backgroundColor": "rgba(0, 0, 0, 1)",
  "hide_top_toolbar": true,
  "hide_legend": true,
  "allow_symbol_change": false,
  "save_image": false,
  "calendar": false,
  "hide_volume": true,
  "support_host": "https://www.tradingview.com"
}
  </script>
</div>
<!-- TradingView Widget END -->

</body>
</html>

""";
  }
}
