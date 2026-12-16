package com.alex.mimedicacion;
import android.app.*;import android.content.*;import android.net.Uri;import android.os.*;import android.webkit.*;
public class MainActivity extends Activity {
  public WebView web;public ValueCallback cb;public byte[] pend;public Uri camUri;public PermissionRequest permReq;public Runnable chooserGo;public boolean askedCam;
  static String qOf(Intent in){if(in==null)return null;String q=in.getStringExtra("q");if(q==null)return null;return q.replaceAll("[^a-z]","");}
  protected void onCreate(Bundle b){super.onCreate(b);
    if(Build.VERSION.SDK_INT>=33&&checkSelfPermission("android.permission.POST_NOTIFICATIONS")!=0)requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"},3);
    web=new WebView(this);WebSettings s=web.getSettings();s.setJavaScriptEnabled(true);s.setDomStorageEnabled(true);s.setDatabaseEnabled(true);s.setAllowFileAccess(true);s.setAllowContentAccess(true);s.setMediaPlaybackRequiresUserGesture(false);s.setTextZoom(100);
    web.setWebViewClient(new Client(this));web.setWebChromeClient(new Chrome(this));web.addJavascriptInterface(new Bridge(this),"Android");setContentView(web);
    String q=qOf(getIntent());web.loadUrl("https://appassets.androidplatform.net/www/index.html"+(q!=null?"#q="+q:""));
  }
  protected void onNewIntent(Intent in){super.onNewIntent(in);setIntent(in);String q=qOf(in);if(q!=null&&web!=null)web.evaluateJavascript("window.__quick&&window.__quick('"+q+"')",null);}
  public void onBackPressed(){web.evaluateJavascript("(window.__back&&window.__back())?1:0",new BackCb(this));}
  protected void onActivityResult(int rc,int res,Intent d){
    if(rc==5){boolean ok=false;if(res==-1&&d!=null&&d.getData()!=null){try{java.io.OutputStream o=getContentResolver().openOutputStream(d.getData());o.write(pend);o.close();pend=null;ok=true;}catch(Throwable e){}}
      web.evaluateJavascript("window.__saved&&window.__saved("+ok+")",null);return;}
    if(rc==9){String t=null;try{if(res==-1&&d!=null){java.util.ArrayList<String> l=d.getStringArrayListExtra("android.speech.extra.RESULTS");if(l!=null&&l.size()>0)t=l.get(0);}}catch(Throwable e){}
      if(t!=null)web.evaluateJavascript("window.__voice&&window.__voice("+org.json.JSONObject.quote(t)+")",null);return;}
    if(rc==1){Uri[] r=null;
      if(res==-1){Uri g=d!=null?d.getData():null;if(g==null&&d!=null&&d.getClipData()!=null){int n=d.getClipData().getItemCount();r=new Uri[n];for(int i=0;i<n;i++)r[i]=d.getClipData().getItemAt(i).getUri();}
        else if(g!=null)r=new Uri[]{g};else if(camUri!=null)r=new Uri[]{camUri};}
      if(r==null||(camUri!=null&&(r.length==0||!camUri.equals(r[0]))))dropCam();
      if(cb!=null){cb.onReceiveValue(r);cb=null;}}
  }
  public void onRequestPermissionsResult(int rc,String[] p,int[] g){boolean ok=g!=null&&g.length>0&&g[0]==0;
    if(rc==7&&permReq!=null){if(ok)permReq.grant(new String[]{PermissionRequest.RESOURCE_VIDEO_CAPTURE});else permReq.deny();permReq=null;}
    if(rc==8&&chooserGo!=null){Runnable r=chooserGo;chooserGo=null;r.run();}
  }
  public void listen(){runOnUiThread(new Runnable(){public void run(){try{Intent i=new Intent("android.speech.action.RECOGNIZE_SPEECH");i.putExtra("android.speech.extra.LANGUAGE_MODEL","free_form");i.putExtra("android.speech.extra.LANGUAGE","es-ES");i.putExtra("android.speech.extra.PROMPT","Di qué quieres apuntar");startActivityForResult(i,9);}catch(Throwable e){web.evaluateJavascript("window.__voice&&window.__voice(null)",null);}}});}
  void dropCam(){if(camUri!=null){try{getContentResolver().delete(camUri,null,null);}catch(Throwable e){}camUri=null;}}
  protected void onResume(){super.onResume();try{((NotificationManager)getSystemService("notification")).cancel(7);}catch(Throwable e){}}
}
