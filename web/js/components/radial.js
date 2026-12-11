window.UIComponents = window.UIComponents || {};
const radials=new Map();
window.UIComponents.registerRadial=data=>radials.set(data.id,data);
window.UIComponents.showRadial=data=>{
 const def=radials.get(data.id);if(!def)return;
 const root=document.getElementById('radial');root.classList.remove('hidden');
 root.innerHTML='<div class="radial-center"><strong>'+escapeHTML(def.title||'Ações')+'</strong></div>';
 const center=root.firstChild;
 (def.options||[]).forEach((opt,i)=>{
  const el=document.createElement('div');el.className='radial-item';el.textContent=opt.title||'Opção';
  el.onclick=()=>{ImagicNUI.post('select',{module:'radial',id:def.id,index:i+1});root.classList.add('hidden');};center.append(el);
 });
 root.onclick=e=>{if(e.target===root)root.classList.add('hidden');};
};
window.UIComponents.hideRadial=()=>document.getElementById('radial').classList.add('hidden');
