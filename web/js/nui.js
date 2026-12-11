window.ImagicNUI = {
  post(name, data={}) {
    return fetch(`https://${GetParentResourceName()}/${name}`, {
      method:'POST', headers:{'Content-Type':'application/json; charset=UTF-8'},
      body:JSON.stringify(data)
    }).then(r=>r.json()).catch(()=>({ok:false}));
  },
  resolve(id,result) { return this.post('resolve',{id,result}); },
  close(id,result=false) { return this.post('close',{id,result}); }
};
