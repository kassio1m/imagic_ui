window.UIComponents = window.UIComponents || {};
window.UIComponents.alert = function(data) {
  const overlay=document.getElementById('overlay'), panel=document.getElementById('panel');
  overlay.classList.remove('hidden');
  panel.innerHTML=`<h2>${escapeHTML(data.title)}</h2><p>${escapeHTML(data.description)}</p><div class="actions"><button class="btn" id="no">${escapeHTML(data.labels?.cancel||'Cancelar')}</button><button class="btn primary" id="yes">${escapeHTML(data.labels?.confirm||'Confirmar')}</button></div>`;
  const finish=value=>{overlay.classList.add('hidden');ImagicNUI.resolve(data.id,value);};
  panel.querySelector('#no').onclick=()=>finish(false);
  panel.querySelector('#yes').onclick=()=>finish(true);
};
window.UIComponents.input = function(data) {
  const overlay=document.getElementById('overlay'), panel=document.getElementById('panel');
  overlay.classList.remove('hidden');
  panel.innerHTML=`<h2>${escapeHTML(data.title)}</h2><form id="inputForm"></form>`;
  const form=panel.querySelector('form');
  (data.fields||[]).forEach((f,i)=>{
    const wrap=document.createElement('label');wrap.className='field';wrap.textContent=f.label||f.name||`Campo ${i+1}`;
    const input=document.createElement(f.type==='select'?'select':'input');
    if(f.type==='select'){(f.options||[]).forEach(o=>{const op=document.createElement('option');op.value=o.value;op.textContent=o.label;input.append(op);});}
    else {input.type=['number','text','password'].includes(f.type)?f.type:'text';}
    input.name=f.name||`field${i+1}`;input.required=!!f.required;input.maxLength=data.maxLength||256;
    if(f.default!==undefined)input.value=f.default;
    wrap.append(input);form.append(wrap);
  });
  const actions=document.createElement('div');actions.className='actions';actions.innerHTML='<button type="button" class="btn" id="cancel">Cancelar</button><button class="btn primary">Enviar</button>';form.append(actions);
  form.querySelector('#cancel').onclick=()=>{overlay.classList.add('hidden');ImagicNUI.resolve(data.id,null);};
  form.onsubmit=e=>{e.preventDefault();const out={};new FormData(form).forEach((v,k)=>out[k]=v);overlay.classList.add('hidden');ImagicNUI.resolve(data.id,out);};
};
