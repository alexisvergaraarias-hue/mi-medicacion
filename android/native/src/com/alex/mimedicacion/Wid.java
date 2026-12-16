package com.alex.mimedicacion;
import android.appwidget.*;import android.content.*;
public class Wid extends AppWidgetProvider {
  public void onUpdate(Context c,AppWidgetManager m,int[] ids){Nat.updateWidgets(c);}
  public void onReceive(Context c,Intent in){super.onReceive(c,in);if("com.alex.mimedicacion.WREFRESH".equals(in.getAction()))Nat.updateWidgets(c);}
}
