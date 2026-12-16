package com.alex.mimedicacion;
import android.app.*;import android.content.*;import org.json.*;
public class Alarms {
  public static PendingIntent pi(Context c,int i,JSONObject o){
    Intent it=new Intent(c,AlarmRx.class);it.setAction("com.alex.mimedicacion.TOMA");
    if(o!=null){it.putExtra("ti",o.optString("title"));it.putExtra("tx",o.optString("text"));it.putExtra("k",o.optString("k","toma"));it.putExtra("m",o.optString("m",""));it.putExtra("dt",o.optLong("t",0));}
    return PendingIntent.getBroadcast(c,1000+i,it,0xC000000);
  }
  public static void set(Context c,AlarmManager am,long t,PendingIntent p){
    try{Intent it=new Intent(c,MainActivity.class);PendingIntent show=PendingIntent.getActivity(c,1,it,0x4000000);am.setAlarmClock(new AlarmManager.AlarmClockInfo(t,show),p);}
    catch(Throwable e){try{am.setAndAllowWhileIdle(0,t,p);}catch(Throwable e2){}}
  }
  public static void schedule(Context c,String json){
    try{SharedPreferences sp=c.getSharedPreferences("al",0);AlarmManager am=(AlarmManager)c.getSystemService("alarm");
      int n=sp.getInt("n",0);for(int i=0;i<n;i++)am.cancel(pi(c,i,null));
      JSONArray a=new JSONArray(json);long now=System.currentTimeMillis();int k=0;
      for(int i=0;i<a.length()&&k<60;i++){JSONObject o=a.getJSONObject(i);long t=o.getLong("t");if(t<=now)continue;set(c,am,t,pi(c,k,o));k++;}
      sp.edit().putString("j",json).putInt("n",k).apply();
    }catch(Throwable e){}
    Nat.updateWidgets(c);
  }
}
