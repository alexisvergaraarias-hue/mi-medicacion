package com.alex.mimedicacion;
import android.app.*;import android.content.*;import android.media.*;import android.net.Uri;import android.os.Build;
public class AlarmRx extends BroadcastReceiver {
  public void onReceive(Context c,Intent in){
    try{
      String a=in.getAction();
      if(!"com.alex.mimedicacion.TOMA".equals(a)){Alarms.schedule(c,c.getSharedPreferences("al",0).getString("j","[]"));return;}
      String ti=in.getStringExtra("ti");if(ti==null||ti.length()==0)ti="Hora de la medicina";
      String tx=in.getStringExtra("tx");if(tx==null)tx="";
      String k=in.getStringExtra("k");if(k==null)k="toma";
      String m=in.getStringExtra("m");long dt=in.getLongExtra("dt",0);
      NotificationManager nm=(NotificationManager)c.getSystemService("notification");
      int icon=c.getResources().getIdentifier("ic_lock_idle_alarm","drawable","android");if(icon==0)icon=c.getApplicationInfo().icon;
      Intent open=new Intent(c,MainActivity.class);open.setFlags(0x30000000);
      if(!"toma".equals(k)){
        Notification.Builder b;
        if(Build.VERSION.SDK_INT>=26){NotificationChannel ch=new NotificationChannel("avisos","Citas y vacunas",3);nm.createNotificationChannel(ch);b=new Notification.Builder(c,"avisos");}
        else{b=new Notification.Builder(c);b.setDefaults(-1);}
        int ic2=c.getResources().getIdentifier("ic_menu_my_calendar","drawable","android");if(ic2==0)ic2=icon;
        b.setSmallIcon(ic2).setContentTitle(ti).setContentText(tx).setStyle(new Notification.BigTextStyle().bigText(tx)).setAutoCancel(true)
         .setContentIntent(PendingIntent.getActivity(c,3,open,0xC000000));
        nm.notify(200+(int)((dt/60000)%100000)+Math.abs(ti.hashCode()%1000),b.build());return;
      }
      Uri snd=RingtoneManager.getDefaultUri(4);
      Notification.Builder b;
      if(Build.VERSION.SDK_INT>=26){NotificationChannel ch=new NotificationChannel("tomas","Tomas de medicación",4);
        ch.setSound(snd,new AudioAttributes.Builder().setUsage(4).setContentType(4).build());ch.enableVibration(true);ch.setLockscreenVisibility(1);nm.createNotificationChannel(ch);b=new Notification.Builder(c,"tomas");}
      else{b=new Notification.Builder(c);b.setSound(snd,4);b.setDefaults(2);}
      PendingIntent pOpen=PendingIntent.getActivity(c,2,open,0xC000000);
      b.setSmallIcon(icon).setContentTitle(ti).setContentText(tx).setCategory("alarm").setPriority(2).setAutoCancel(true).setVisibility(1)
       .setContentIntent(pOpen).setFullScreenIntent(pOpen,true);
      if(m!=null&&m.length()>0){
        b.addAction(new Notification.Action.Builder(0,"Tomada",ActRx.pi(c,"TAKE",m,dt,ti,tx,11)).build());
        b.addAction(new Notification.Action.Builder(0,"Posponer 10 min",ActRx.pi(c,"SNOOZE",m,dt,ti,tx,12)).build());
      }
      Notification n=b.build();n.flags|=4;nm.notify(7,n);
      Nat.updateWidgets(c);
    }catch(Throwable e){}
  }
}
