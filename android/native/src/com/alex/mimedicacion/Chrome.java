package com.alex.mimedicacion;
import android.content.*;import android.net.Uri;import android.os.Build;import android.webkit.*;import android.provider.MediaStore;
public class Chrome extends WebChromeClient {
  MainActivity act;public Chrome(MainActivity a){act=a;}
  public void onPermissionRequest(final PermissionRequest r){
    act.runOnUiThread(new Runnable(){public void run(){
      boolean vid=false;for(String x:r.getResources())if(PermissionRequest.RESOURCE_VIDEO_CAPTURE.equals(x))vid=true;
      if(!vid){r.deny();return;}
      if(Build.VERSION.SDK_INT<23||act.checkSelfPermission("android.permission.CAMERA")==0){r.grant(new String[]{PermissionRequest.RESOURCE_VIDEO_CAPTURE});return;}
      act.permReq=r;act.requestPermissions(new String[]{"android.permission.CAMERA"},7);}});
  }
  public boolean onShowFileChooser(final WebView w,final ValueCallback<Uri[]> cb,final FileChooserParams p){
    String[] at0=p.getAcceptTypes();boolean img0=at0!=null&&at0.length>0&&at0[0]!=null&&at0[0].contains("image");
    if(img0&&Build.VERSION.SDK_INT>=23&&act.checkSelfPermission("android.permission.CAMERA")!=0&&!act.askedCam){act.askedCam=true;
      if(act.cb!=null)act.cb.onReceiveValue(null);act.cb=cb;
      act.chooserGo=new Runnable(){public void run(){ValueCallback keep=act.cb;act.cb=null;show(w,keep,p);}};
      act.requestPermissions(new String[]{"android.permission.CAMERA"},8);return true;}
    return show(w,cb,p);
  }
  boolean show(WebView w,ValueCallback cb,FileChooserParams p){
    if(act.cb!=null)act.cb.onReceiveValue(null);act.cb=cb;
    String[] at=p.getAcceptTypes();String acc=at!=null&&at.length>0&&at[0]!=null?at[0]:"";boolean img=acc.contains("image");
    Intent pick=new Intent(Intent.ACTION_GET_CONTENT);pick.addCategory(Intent.CATEGORY_OPENABLE);pick.setType(img?"image/*":(acc.length()>0&&!acc.contains(",")?acc:"*/*"));
    if(p.getMode()==FileChooserParams.MODE_OPEN_MULTIPLE)pick.putExtra(Intent.EXTRA_ALLOW_MULTIPLE,true);
    Intent go=pick;
    if(img&&(Build.VERSION.SDK_INT<23||act.checkSelfPermission("android.permission.CAMERA")==0)){Intent cam=null;try{act.dropCam();
        ContentValues cv=new ContentValues();cv.put("_display_name","mimed-"+System.currentTimeMillis()+".jpg");cv.put("mime_type","image/jpeg");
        if(Build.VERSION.SDK_INT>=29)cv.put("relative_path","Pictures/Mi medicacion");
        if(Build.VERSION.SDK_INT>=29){act.camUri=act.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,cv);}
        if(act.camUri!=null){cam=new Intent(MediaStore.ACTION_IMAGE_CAPTURE);cam.putExtra(MediaStore.EXTRA_OUTPUT,act.camUri);cam.addFlags(3);cam.setClipData(ClipData.newRawUri("",act.camUri));}
      }catch(Throwable e){act.camUri=null;}
      if(cam!=null){go=Intent.createChooser(pick,"Elige una foto o hazla con la cámara");go.putExtra(Intent.EXTRA_INITIAL_INTENTS,new Intent[]{cam});}}
    try{act.startActivityForResult(go,1);return true;}catch(Throwable e){act.cb=null;act.dropCam();return false;}
  }
}
