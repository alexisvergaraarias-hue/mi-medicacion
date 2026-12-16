package com.alex.mimedicacion;
import android.app.*;import android.content.*;import org.json.*;
public class ActRx extends BroadcastReceiver {
  public static PendingIntent pi(Context c,String act,String m,long dt,String ti,String tx,int rc){
    Intent it=new Intent(c,ActRx.class);it.setAction("com.alex.mimedicacion."+act);it.putExtra("m",m);it.putExtra("dt",dt);it.putExtra("ti",ti);it.putExtra("tx",tx);
    return PendingIntent.getBroadcast(c,rc,it,0xC000000);
  }
  public void onReceive(Context c,Intent in){
    try{String a=in.getAction();String m=in.getStringExtra("m");long dt=in.getLongExtra("dt",0);
      if(a.endsWith("WTAP")){JSONObject nx=Nat.nextDose(c);long now=System.currentTimeMillis();
        if(nx==null){android.widget.Toast.makeText(c,"No hay tomas pendientes",0).show();Nat.updateWidgets(c);return;}
        long t=nx.optLong("t");String ti=nx.optString("title");String nm=ti.startsWith("Hora de ")?ti.substring(8):ti;
        if(t>now+60000){android.widget.Toast.makeText(c,"Aún no es la hora: "+nm+" se podrá marcar a las "+Nat.hm(t),1).show();return;}
        Nat.addPend(c,nx.optString("m"),t);((NotificationManager)c.getSystemService("notification")).cancel(7);
        android.widget.Toast.makeText(c,"Toma marcada: "+nm,0).show();Nat.updateWidgets(c);return;}
      NotificationManager nm=(NotificationManager)c.getSystemService("notification");nm.cancel(7);
      if(a.endsWith("TAKE")){if(dt<=System.currentTimeMillis()+60000)Nat.addPend(c,m,dt);Nat.updateWidgets(c);}
      else if(a.endsWith("SNOOZE")){
        Intent it=new Intent(c,AlarmRx.class);it.setAction("com.alex.mimedicacion.TOMA");it.putExtra("ti",in.getStringExtra("ti"));it.putExtra("tx",in.getStringExtra("tx"));it.putExtra("k","toma");it.putExtra("m",m);it.putExtra("dt",dt);
        PendingIntent p=PendingIntent.getBroadcast(c,9999,it,0xC000000);
        Alarms.set(c,(AlarmManager)c.getSystemService("alarm"),System.currentTimeMillis()+600000L,p);
      }
    }catch(Throwable e){}
  }
}
