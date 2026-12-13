package app.sobra.gastos;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.webkit.JavascriptInterface;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;

/** Abre o app "Sobra" (HTML embutido em assets/www) numa tela cheia, de ponta a ponta. */
public class MainActivity extends Activity {
    private static final int INK = 0xFF06222E;
    private WebView web;
    private FrameLayout root;
    // margens seguras (barra de status, barra de navegação, recorte da câmera) em px de CSS
    private float sat, sab, sal, sar;
    private boolean navClara = false;

    @Override
    protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        Window w = getWindow();
        // Desenha por trás das barras do sistema: o topo escuro do app vai até o alto da tela
        w.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
        w.setStatusBarColor(Color.TRANSPARENT);
        w.setNavigationBarColor(Color.TRANSPARENT);
        if (Build.VERSION.SDK_INT >= 29) { w.setStatusBarContrastEnforced(false); w.setNavigationBarContrastEnforced(false); }
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams lp = w.getAttributes();
            lp.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            w.setAttributes(lp);
        }

        root = new FrameLayout(this);
        root.setBackgroundColor(INK);
        web = new WebView(this);
        web.setBackgroundColor(INK);
        root.addView(web, new FrameLayout.LayoutParams(-1, -1));
        setContentView(root);
        aplicarBarras();

        // A página recebe as margens seguras como variáveis CSS; o WebView só encolhe para o teclado
        root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View v, WindowInsets in) {
                int l, t, r, b, ime;
                if (Build.VERSION.SDK_INT >= 30) {
                    android.graphics.Insets s = in.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                    android.graphics.Insets k = in.getInsets(WindowInsets.Type.ime());
                    l = s.left; t = s.top; r = s.right; b = s.bottom; ime = k.bottom;
                } else {
                    l = in.getSystemWindowInsetLeft(); t = in.getSystemWindowInsetTop();
                    r = in.getSystemWindowInsetRight(); b = in.getSystemWindowInsetBottom();
                    ime = b > dp(120) ? b : 0;
                    if (ime > 0) b = 0;
                }
                v.setPadding(0, 0, 0, ime);
                float d = getResources().getDisplayMetrics().density;
                sat = t / d; sal = l / d; sar = r / d; sab = ime > 0 ? 0 : b / d;
                enviarMargens();
                return in;
            }
        });

        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(true);
        s.setTextZoom(100);
        s.setMediaPlaybackRequiresUserGesture(true);
        web.addJavascriptInterface(new Ponte(), "SobraNativo");

        web.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest req) {
                Uri u = req.getUrl();
                if ("file".equals(u.getScheme())) return false;
                try { startActivity(new Intent(Intent.ACTION_VIEW, u)); } catch (Exception ignored) { }
                return true;
            }
            @Override
            public void onPageFinished(WebView view, String url) { enviarMargens(); }
        });

        if (saved != null) web.restoreState(saved);
        else web.loadUrl("file:///android_asset/www/index.html");
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }

    private void enviarMargens() {
        if (web == null) return;
        String js = "(function(s){s.setProperty('--sat','" + sat + "px');s.setProperty('--sab','" + sab + "px');"
                  + "s.setProperty('--sal','" + sal + "px');s.setProperty('--sar','" + sar + "px')})(document.documentElement.style)";
        web.evaluateJavascript(js, null);
    }

    /** Ícones claros na barra de status (o topo é sempre escuro); na de navegação, conforme o tema. */
    @SuppressWarnings("deprecation")
    private void aplicarBarras() {
        int f = View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION;
        if (navClara && Build.VERSION.SDK_INT >= 26) f |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        root.setSystemUiVisibility(f);
    }

    /** Chamado pela página quando o tema muda. */
    private class Ponte {
        @JavascriptInterface
        public void tema(final boolean claro) {
            runOnUiThread(new Runnable() {
                @Override public void run() { navClara = claro; aplicarBarras(); }
            });
        }
    }

    @Override
    public void onBackPressed() {
        // Voltar fecha a janela aberta ou volta para o Início; já no Início, sai do app
        web.evaluateJavascript(
            "(function(){if(window.__sobraBack)return window.__sobraBack()?'x':'';var d=document.querySelector('dialog[open]');if(d){d.close();return 'x'}return ''})()",
            new android.webkit.ValueCallback<String>() {
                @Override public void onReceiveValue(String v) {
                    if (v == null || !v.contains("x")) MainActivity.super.onBackPressed();
                }
            });
    }

    @Override protected void onSaveInstanceState(Bundle out) { super.onSaveInstanceState(out); web.saveState(out); }
    @Override protected void onPause() { super.onPause(); web.onPause(); }
    @Override protected void onResume() { super.onResume(); web.onResume(); }
}
