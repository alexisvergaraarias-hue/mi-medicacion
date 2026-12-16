package com.alex.mimedicacion;
import android.app.*;import android.appwidget.*;import android.content.*;import android.net.Uri;import android.os.Build;import android.widget.RemoteViews;import org.json.*;import java.util.*;import java.io.*;
public class Nat {
  public static synchronized void addPend(Context c,String m,long dt){
    try{SharedPreferences sp=c.getSharedPreferences("al",0);JSONArray a=new JSONArray(sp.getString("pend","[]"));
      for(int i=0;i<a.length();i++){JSONObject o=a.getJSONObject(i);if(m.equals(o.optString("m"))&&o.optLong("dt")==dt)return;}
      JSONObject o=new JSONObject();o.put("m",m);o.put("dt",dt);o.put("ts",System.currentTimeMillis());a.put(o);sp.edit().putString("pend",a.toString()).apply();
    }catch(Throwable e){}
  }
  public static synchronized String takePend(Context c){SharedPreferences sp=c.getSharedPreferences("al",0);String s=sp.getString("pend","[]");sp.edit().putString("pend","[]").apply();return s;}
  static boolean pended(Context c,String m,long dt){try{JSONArray a=new JSONArray(c.getSharedPreferences("al",0).getString("pend","[]"));for(int i=0;i<a.length();i++){JSONObject o=a.getJSONObject(i);if(m.equals(o.optString("m"))&&o.optLong("dt")==dt)return true;}}catch(Throwable e){}return false;}
  static String hm(long t){Calendar k=Calendar.getInstance();k.setTimeInMillis(t);return String.format(Locale.US,"%02d:%02d",k.get(Calendar.HOUR_OF_DAY),k.get(Calendar.MINUTE));}
  static JSONObject nextDose(Context c){try{JSONArray a=new JSONArray(c.getSharedPreferences("al",0).getString("j","[]"));long now=System.currentTimeMillis();JSONObject nx=null;
      for(int i=0;i<a.length();i++){JSONObject o=a.getJSONObject(i);if(!"toma".equals(o.optString("k","toma")))continue;long t=o.optLong("t");if(t<now-3*3600000L)continue;if(pended(c,o.optString("m"),t))continue;if(nx==null||t<nx.optLong("t"))nx=o;}
      return nx;}catch(Throwable e){return null;}}
  static PendingIntent openPi(Context c,String q,int rc){Intent open=new Intent(c,MainActivity.class);open.setAction(q==null?Intent.ACTION_MAIN:"com.alex.mimedicacion.Q."+q);if(q!=null)open.putExtra("q",q);open.setFlags(0x10000000|0x20000000|0x04000000);return PendingIntent.getActivity(c,rc,open,0xC000000);}
  public static void updateWidgets(Context c){
    try{AppWidgetManager wm=AppWidgetManager.getInstance(c);int[] ids=wm.getAppWidgetIds(new ComponentName(c,Wid.class));
      if(ids!=null&&ids.length>0){String pkg=c.getPackageName();RemoteViews v=new RemoteViews(pkg,c.getResources().getIdentifier("wid","layout",pkg));
        int idT=id(c,"w_time"),idN=id(c,"w_name"),idW=id(c,"w_who"),idB=id(c,"w_btn"),idR=id(c,"w_root"),idL=id(c,"w_lab"),idO=id(c,"w_open");
        Intent tap=new Intent(c,ActRx.class);tap.setAction("com.alex.mimedicacion.WTAP");PendingIntent pTap=PendingIntent.getBroadcast(c,13,tap,0xC000000);
        v.setOnClickPendingIntent(idR,pTap);v.setOnClickPendingIntent(idB,pTap);v.setOnClickPendingIntent(idO,openPi(c,null,4));
        JSONObject nx=nextDose(c);long now=System.currentTimeMillis();
        if(nx==null){v.setTextViewText(idL,"Mi medicación");v.setTextViewText(idT,"✓");v.setTextViewText(idN,"Sin tomas pendientes");v.setTextViewText(idW,"Al día");v.setTextViewText(idB,"Nada que marcar");}
        else{long t=nx.optLong("t");String ti=nx.optString("title");String nm=ti.startsWith("Hora de ")?ti.substring(8):ti;
          v.setTextViewText(idL,t<=now?"¡Toca ahora!":"Próxima toma");v.setTextViewText(idT,hm(t));v.setTextViewText(idN,nm);v.setTextViewText(idW,nx.optString("text"));
          v.setTextViewText(idB,t<=now?"✓ Marcar como tomada":"Se podrá marcar a las "+hm(t));
          Intent r=new Intent(c,Wid.class);r.setAction("com.alex.mimedicacion.WREFRESH");PendingIntent pr=PendingIntent.getBroadcast(c,14,r,0xC000000);
          long when=t>now?t+1000:now+15*60000L;try{((AlarmManager)c.getSystemService("alarm")).set(1,when,pr);}catch(Throwable e){}}
        wm.updateAppWidget(ids,v);}
    }catch(Throwable e){c.getSharedPreferences("al",0).edit().putString("werr",String.valueOf(e)).apply();}
    try{AppWidgetManager wm=AppWidgetManager.getInstance(c);int[] ids=wm.getAppWidgetIds(new ComponentName(c,Wid2.class));
      if(ids!=null&&ids.length>0){String pkg=c.getPackageName();RemoteViews v=new RemoteViews(pkg,c.getResources().getIdentifier("wid2","layout",pkg));
        String[] q={"fev","ox","sym","give","voice"};for(int i=0;i<q.length;i++)v.setOnClickPendingIntent(id(c,"q_"+q[i]),openPi(c,q[i],20+i));
        v.setOnClickPendingIntent(id(c,"q_head"),openPi(c,"menu",30));wm.updateAppWidget(ids,v);}
    }catch(Throwable e){c.getSharedPreferences("al",0).edit().putString("werr2",String.valueOf(e)).apply();}
  }
  static void js(final MainActivity a,final String code){a.runOnUiThread(new Runnable(){public void run(){try{a.web.evaluateJavascript(code,null);}catch(Throwable e){}}});}
  public static void update(final MainActivity a,final String url){
    if(url==null||!url.startsWith("https://raw.githubusercontent.com/alexisvergaraarias-hue/mi-medicacion/")){js(a,"window.__upd&&window.__upd('fail')");return;}
    if(android.os.Build.VERSION.SDK_INT>=26&&!a.getPackageManager().canRequestPackageInstalls()){
      try{Intent i=new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES",android.net.Uri.parse("package:"+a.getPackageName()));a.startActivity(i);}catch(Throwable e){}
      js(a,"window.__upd&&window.__upd('perm')");return;}
    new Thread(new Runnable(){public void run(){try{
      android.app.DownloadManager dm=(android.app.DownloadManager)a.getSystemService("download");
      java.io.File old=new java.io.File(a.getExternalFilesDir(android.os.Environment.DIRECTORY_DOWNLOADS),"actualizacion.apk");try{old.delete();}catch(Throwable e){}
      android.app.DownloadManager.Request r=new android.app.DownloadManager.Request(android.net.Uri.parse(url));
      r.setTitle("Mi medicación: actualización");r.setMimeType("application/vnd.android.package-archive");
      r.setDestinationInExternalFilesDir(a,android.os.Environment.DIRECTORY_DOWNLOADS,"actualizacion.apk");r.setNotificationVisibility(0);
      long id=dm.enqueue(r);int last=-1;
      for(int k=0;k<1800;k++){Thread.sleep(600);android.database.Cursor c=dm.query(new android.app.DownloadManager.Query().setFilterById(id));if(c==null)break;
        if(!c.moveToFirst()){c.close();break;}
        int st=c.getInt(c.getColumnIndex("status"));long d=c.getLong(c.getColumnIndex("bytes_so_far")),t=c.getLong(c.getColumnIndex("total_size"));c.close();
        if(st==8){android.net.Uri u=dm.getUriForDownloadedFile(id);Intent i=new Intent(Intent.ACTION_VIEW);i.setDataAndType(u,"application/vnd.android.package-archive");i.addFlags(1|0x10000000);a.startActivity(i);js(a,"window.__upd&&window.__upd('ok',100)");return;}
        if(st==16){js(a,"window.__upd&&window.__upd('fail')");return;}
        int pc=t>0?(int)(d*100/t):0;if(pc!=last){last=pc;js(a,"window.__upd&&window.__upd('dl',"+pc+")");}}
      js(a,"window.__upd&&window.__upd('fail')");
    }catch(Throwable e){js(a,"window.__upd&&window.__upd('fail')");}}}).start();
  }
  public static String http(String u){
    try{if(!u.startsWith("https://cima.aemps.es/"))return null;java.net.HttpURLConnection h=(java.net.HttpURLConnection)new java.net.URL(u).openConnection();h.setConnectTimeout(7000);h.setReadTimeout(8000);h.setRequestProperty("Accept","application/json");
      if(h.getResponseCode()!=200)return null;java.io.InputStream in=h.getInputStream();ByteArrayOutputStream bo=new ByteArrayOutputStream();byte[] b=new byte[8192];int n;while((n=in.read(b))>0)bo.write(b,0,n);in.close();return bo.toString("UTF-8");
    }catch(Throwable e){return null;}
  }
  static int id(Context c,String n){return c.getResources().getIdentifier(n,"id",c.getPackageName());}
  public static boolean autoSave(Context c,String name,String data){
    try{byte[] b=data.getBytes("UTF-8");
      if(Build.VERSION.SDK_INT>=29){ContentResolver cr=c.getContentResolver();Uri col=android.provider.MediaStore.Downloads.EXTERNAL_CONTENT_URI;String rel="Download/Mi medicacion/";
        try{cr.delete(col,"_display_name=? AND relative_path=?",new String[]{name,rel});}catch(Throwable e){}
        ContentValues cv=new ContentValues();cv.put("_display_name",name);cv.put("mime_type","application/json");cv.put("relative_path",rel);
        Uri u=cr.insert(col,cv);OutputStream os=cr.openOutputStream(u);os.write(b);os.close();return true;}
      File d=new File(c.getExternalFilesDir(null),"copias");d.mkdirs();FileOutputStream f=new FileOutputStream(new File(d,name));f.write(b);f.close();return true;
    }catch(Throwable e){return false;}
  }
}
