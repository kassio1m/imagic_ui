window.UIComponents = window.UIComponents || {};
let progressTimer=null;
window.UIComponents.progress = function(data) {
  const root=document.getElementById('progress'); root.classList.remove('hidden');
  root.innerHTML=`<div>${escapeHTML(data.label||'Aguarde...')}</div><div class="progress-track"><div class="progress-fill"></div></div>`;
  const fill=root.querySelector('.progress-fill'), start=Date.now(), duration=data.duration||1000;
  if(progressTimer) clearInterval(progressTimer);
  progressTimer=setInterval(()=>{
    const pct=Math.min(100,(Date.now()-start)/duration*100); fill.style.width=pct+'%';
    if(pct>=100){clearInterval(progressTimer);root.classList.add('hidden');ImagicNUI.resolve(data.id,true);}
  },16);
  if(data.canCancel) {
    const cancel=()=>{clearInterval(progressTimer);root.classList.add('hidden');ImagicNUI.resolve(data.id,false);};
    window.addEventListener('keydown',function handler(e){if(e.key==='Escape'){window.removeEventListener('keydown',handler);cancel();}});
  }
};
