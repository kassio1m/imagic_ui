window.UIComponents = window.UIComponents || {};
window.UIComponents.notify = function(data) {
  const root=document.getElementById('notifications');
  root.className='notifications '+(data.position||'top-right');
  const el=document.createElement('div'); el.className='notify '+(data.type||'inform');
  const title=document.createElement('div'); title.className='notify-title'; title.textContent=data.title||'';
  const desc=document.createElement('div'); desc.className='notify-desc'; desc.textContent=data.description||'';
  el.append(title,desc); root.appendChild(el);
  setTimeout(()=>el.remove(),Math.max(500,data.duration||5000));
};
