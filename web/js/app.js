function escapeHTML(value){return String(value??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
window.addEventListener('message',({data})=>{
 if(!data||data.resource!=='imagic_ui')return;
 const c=window.UIComponents||{};
 switch(data.action){
  case 'notify':c.notify(data.data);break;
  case 'progress':c.progress(data.data);break;
  case 'progressCancel':document.getElementById('progress').classList.add('hidden');break;
  case 'alert':c.alert(data.data);break;
  case 'input':c.input(data.data);break;
  case 'registerContext':c.registerContext(data.data);break;
  case 'showContext':c.showContext(data.data);break;
  case 'hideContext':c.hideContext();break;
  case 'registerMenu':c.registerContext(data.data);break;
  case 'showMenu':c.showContext(data.data);break;
  case 'registerRadial':c.registerRadial(data.data);break;
  case 'showRadial':c.showRadial(data.data);break;
  case 'hideRadial':c.hideRadial();break;
  case 'textui':{
   const el=document.getElementById('textui');
   if(data.data.visible){el.innerHTML='<kbd>'+escapeHTML(data.data.options?.key||'E')+'</kbd>'+escapeHTML(data.data.text||'');el.classList.remove('hidden');}
   else el.classList.add('hidden');break;
  }
  case 'skillcheck':{
   const ok=window.confirm('Teste de habilidade: pressione OK para concluir.');
   ImagicNUI.resolve(data.data.id,ok);break;
  }
  case 'dialog':{
   const ok=window.confirm(data.data.message||data.data.title||'Continuar?');
   ImagicNUI.resolve(data.data.id,ok);break;
  }
 }
});
window.addEventListener('DOMContentLoaded',()=>{document.body.style.display='block';});
