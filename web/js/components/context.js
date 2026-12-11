window.UIComponents = window.UIComponents || {};
const contexts=new Map();
window.UIComponents.registerContext=data=>contexts.set(data.id,data);
window.UIComponents.showContext=data=>{
 const def=contexts.get(data.id);if(!def)return;
 const overlay=document.getElementById('overlay'),panel=document.getElementById('panel');overlay.classList.remove('hidden');
 panel.innerHTML=`<h2>${escapeHTML(def.title||'Menu')}</h2>`;
 (def.options||[]).forEach((opt,i)=>{
  const el=document.createElement('div');el.className='option';el.innerHTML=`<strong>${escapeHTML(opt.title||'Opção')}</strong>${opt.description?`<small>${escapeHTML(opt.description)}</small>`:''}`;
  el.onclick=()=>{ImagicNUI.post('select',{module:'context',id:def.id,index:i+1});overlay.classList.add('hidden');};panel.append(el);
 });
};
window.UIComponents.hideContext=()=>document.getElementById('overlay').classList.add('hidden');
