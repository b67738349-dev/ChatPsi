package com.my.ai;
import android.webkit.*;
public class MainActivity extends android.app.Activity {
  protected void onCreate(android.os.Bundle b) {
    super.onCreate(b);
    WebView w = new WebView(this);
    w.getSettings().setJavaScriptEnabled(true);
    w.getSettings().setDomStorageEnabled(true);
    w.setWebViewClient(new WebViewClient());
    setContentView(w);
    w.loadUrl("http://127.0.0.1:8080");
  }
}
