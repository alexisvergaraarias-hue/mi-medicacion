"""Copy the web app into the APK assets and add the Android-only glue (native save, back button, bar colours, native alarms)."""
import shutil, os, re
SRC = '/home/claude/medicacion'
DST = '/home/claude/apk/app/assets/www'
shutil.rmtree(DST, ignore_errors=True)
os.makedirs(DST)
for d in ['cima', 'embarazo', 'sonidos', 'fuentes', 'iconos', 'lib']:
    shutil.copytree(f'{SRC}/{d}', f'{DST}/{d}')
shutil.copy(f'{SRC}/oms.json', DST)
s = open(f'{SRC}/index.html').read()

def rep(a, b):
    global s
    assert a in s, a[:60]
    s = s.replace(a, b, 1)

rep('async function saveFile(name,text,type){', "async function saveFile(name,text,type){if(window.Android&&Android.saveAs){try{const bl=text instanceof Blob?text:new Blob([String(text)],{type:type||'text/plain'});const b64=await new Promise((ok,ko)=>{const f=new FileReader();f.onload=()=>ok(String(f.result).split(',')[1]||'');f.onerror=ko;f.readAsDataURL(bl)});window.__saved=ok=>toast(ok?'Guardado: '+name:'No se ha guardado');Android.saveAs(name,b64,type||'application/octet-stream');return 'android'}catch(e){}}")
# avisos activos por defecto dentro de la app Android (el sonido no necesita un toque previo)
rep('armed=false,', 'armed=!!window.Android,')
import re as _re
_y=open('/home/claude/apk/app/apktool.yml').read()
_vc=_re.search(r'versionCode: (\d+)',_y).group(1);_vn=_re.search(r'versionName: ([\d.]+)',_y).group(1)
rep('<script>', '<script>window.__APPV={code:'+_vc+',name:"'+_vn+'"};</script><script>')
extra = r'''
window.__back=function(){const ov=document.getElementById('ov');if(ov&&ov.classList.contains('on')){const x=ov.querySelector('[data-act=close]');if(x)x.click();else ov.classList.remove('on');return true}const pb=document.querySelector('[data-act=pback]');if(pb){pb.click();return true}const sb=document.querySelector('[data-act=sback]');if(sb){sb.click();return true}const cur=document.querySelector('[data-tab][aria-selected=true]');if(cur&&cur.dataset.tab!=='hoy'){document.querySelector('[data-tab=hoy]').click();return true}return false};
function nativeBars(){if(!(window.Android&&Android.bar))return;try{const k=document.documentElement.dataset.skin;const d=SKINS.find(x=>x[0]===k)||SKINS[0];const hex=c=>{const m=c.match(/\d+(\.\d+)?/g);return m?'#'+m.slice(0,3).map(v=>(+v|0).toString(16).padStart(2,'0')).join(''):'#ffffff'};const lum=h=>{const n=parseInt(h.slice(1),16);return((n>>16)*299+((n>>8)&255)*587+(n&255)*114)/1000};const top=d[5];let bot=hex(getComputedStyle(document.getElementById('tabs')).backgroundColor);const nb=getComputedStyle(document.getElementById('tabs'));if(nb.position==='fixed'&&parseFloat(nb.bottom)>2)bot=d[4];Android.bar(top,bot,(lum(top)>150?0x2000:0)|(lum(bot)>150?0x10:0))}catch(e){}}
let _ns='';function nativeSched(){if(!(window.Android&&Android.schedule)||demo)return;try{const now=Date.now(),L=[];meds().filter(m=>!m.off&&md(m)!=='prn').forEach(m=>doses(m,now-3*36e5,now+3*864e5).forEach(t=>{if(!doneAt(m.id,t)&&t>now-3*36e5)L.push({t,k:'toma',m:m.id,title:'Hora de '+sn(m),text:pn(m.p)+(m.d?' · '+m.d:'')})}));
  const R=[];const at=(ds,h)=>{const d=new Date(ds+'T00:00');d.setHours(h,0,0,0);return d.getTime()};
  citas().filter(c=>!c.done).forEach(c=>{const t0=parseLocal(c.t);if(!(t0>now))return;const ds=String(c.t).slice(0,10),pre=at(dkey(new Date(new Date(ds+'T00:00').getTime()-864e5)),20),who=pn(c.p),w=c.w||'Cita';if(pre>now&&t0-now<40*864e5)R.push({t:pre,k:'cita',title:'Mañana: '+w,text:who+' · a las '+String(c.t).slice(11,16)+(c.l?' · '+c.l:'')});const two=t0-2*36e5;if(two>now&&t0-now<40*864e5)R.push({t:two,k:'cita',title:'En 2 horas: '+w,text:who+' · a las '+String(c.t).slice(11,16)+(c.l?' · '+c.l:'')})});
  people().forEach(p=>{try{vacSched(p).forEach(v=>{const d=vacDoc(p.id,v.k);if(d&&d.d)return;if(!v.due)return;const t=at(dkey(new Date(new Date(v.due+'T00:00').getTime()-864e5)),19);if(t>now&&t-now<40*864e5)R.push({t,k:'cita',title:'Mañana le toca una vacuna',text:p.n+': '+v.n+'. Pide cita si aún no la tienes.'})})}catch(e){}});
  L.sort((a,b)=>a.t-b.t);R.sort((a,b)=>a.t-b.t);const all=L.slice(0,45).concat(R.slice(0,15)).sort((a,b)=>a.t-b.t);const j=JSON.stringify(all);if(j!==_ns){_ns=j;Android.schedule(j)}}catch(e){}}
function nativePend(){try{if(!(window.Android&&Android.pending)||demo)return;const a=JSON.parse(Android.pending()||'[]');let n=0;for(const x of a){if(x&&x.m&&docs[x.m]&&!takenAt(x.m,x.dt)){logSet(x.m,x.dt,x.ts||Date.now());n++}}if(n){render();toast(n===1?'Toma marcada desde el aviso':n+' tomas marcadas desde el aviso')}}catch(e){}}
document.addEventListener('visibilitychange',()=>{if(!document.hidden){nativePend();setTimeout(()=>autoBackup(),3000)}});setTimeout(()=>{nativePend();autoBackup()},2500);

'''
rep('function applySkin(k){', extra + 'function applySkin(k){setTimeout(nativeBars,40);')
rep('function afterRender(){', 'function afterRender(){nativeSched();')
open(f'{DST}/index.html', 'w').write(s)
js = re.findall(r'<script>([\s\S]*?)</script>', s)[-1]
open('/tmp/b.js', 'w').write(js)
print('ok')
