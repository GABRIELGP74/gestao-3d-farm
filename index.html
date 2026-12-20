<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<title>Gestão 3D</title>
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<style>
:root{--bg:#0e0e12;--card:#1a1a22;--line:#2a2a36;--tx:#f2f2f7;--mu:#9a9aae;--pu:#8b5cf6;--pu2:#6d3fe0;--ok:#22c55e;--wa:#eab308;--er:#ef4444;color-scheme:dark;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*{box-sizing:border-box}html{scroll-padding-top:env(safe-area-inset-top,0px)}
body{margin:0;background:var(--bg);color:var(--tx);font:15px/1.45 system-ui,-apple-system,"Segoe UI",Roboto,sans-serif}
nav{display:flex;gap:6px;overflow-x:auto;padding:10px 12px;background:#14141a;border-bottom:1px solid var(--line);position:sticky;top:env(safe-area-inset-top,0px);z-index:5}
nav b{color:var(--pu);padding:8px 6px;white-space:nowrap}
nav button{background:none;border:0;color:var(--mu);padding:8px 12px;border-radius:8px;cursor:pointer;white-space:nowrap;font:inherit}
nav button.on{background:var(--pu);color:#fff}
main{max-width:1100px;margin:0 auto;padding:14px}
h2{margin:0 0 10px;font-size:18px}h3{margin:16px 0 8px;font-size:14px;color:var(--mu);text-transform:uppercase;letter-spacing:.04em}
.bar{display:flex;gap:8px;align-items:center;justify-content:space-between;margin-bottom:12px;flex-wrap:wrap}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px}
.card{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:12px}
.k{color:var(--mu);font-size:12px}.v{font-size:22px;font-weight:650}
.row{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:10px 12px;margin-bottom:8px;display:flex;gap:10px;justify-content:space-between;align-items:center;cursor:pointer}
.row small{color:var(--mu)}
.btn{background:var(--pu);color:#fff;border:0;border-radius:8px;padding:9px 14px;cursor:pointer;font:inherit}
.btn.g{background:#2a2a36}.btn.r{background:#7f1d1d}
.tag{font-size:12px;padding:2px 8px;border-radius:99px;background:#2a2a36;white-space:nowrap}
.t-novo,.t-aguardando{background:#3b2a73}.t-producao,.t-acabamento{background:#6b5410}.t-pronto,.t-entregue{background:#14532d}.t-cancelado,.t-atraso{background:#7f1d1d}
.ok{color:var(--ok)}.wa{color:var(--wa)}.er{color:var(--er)}
.meter{height:8px;border-radius:9px;background:#2a2a36;overflow:hidden;margin-top:6px}.meter i{display:block;height:100%}
#modal{position:fixed;inset:0;background:#000b;display:none;align-items:flex-start;justify-content:center;overflow:auto;z-index:20;padding:20px 10px}
#modal .box{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:16px;width:100%;max-width:640px}
label{display:block;font-size:12px;color:var(--mu);margin:10px 0 3px}
input,select,textarea{width:100%;background:#101016;border:1px solid var(--line);color:var(--tx);border-radius:8px;padding:9px;font:inherit}
.two{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.item{border:1px solid var(--line);border-radius:10px;padding:8px;margin-top:8px}
.empty{color:var(--mu);padding:14px;text-align:center}
@media(max-width:520px){.two{grid-template-columns:1fr}}
</style>
</head>
<body>
<nav id="nav"></nav>
<main id="main"><div class="empty">Carregando...</div></main>
<div id="modal"><div class="box" id="box"></div></div>
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.min.js"></script>
<script>
/* PREENCHA com os dados do seu projeto Supabase (Project Settings > API). Use só a chave pública anon. */
const SUPA_URL='COLE_AQUI_A_URL_DO_PROJETO',SUPA_KEY='COLE_AQUI_A_ANON_KEY';
let sb=null;
const ST=[['novo','Novo pedido'],['aguardando','Aguardando produção'],['producao','Em produção'],['acabamento','Aguardando acabamento'],['pronto','Pronto para entrega'],['entregue','Entregue'],['cancelado','Cancelado']];
const SL=Object.fromEntries(ST);
const VIEWS=[['dash','Painel'],['orders','Pedidos'],['fin','Gestão financeira'],['products','Produtos'],['printers','Impressoras']];
const S={view:'dash',printers:[],clients:[],products:[],orders:[],expenses:[]};
let db=null,me={id:null,name:'Usuário'},usr=null,D=null,modalSave=null,names={},AS=null;
const $=s=>document.querySelector(s);
const e=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const n=v=>parseFloat(String(v).replace(',','.'))||0;
const brl=v=>n(v).toLocaleString('pt-BR',{style:'currency',currency:'BRL'});
const dt=d=>d?d.split('-').reverse().join('/'):'-';
const ymd=d=>`${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`;
const today=()=>ymd(new Date());
const find=(c,id)=>S[c].find(x=>x.id===id);
const opts=(arr,sel)=>arr.map(([v,l])=>`<option value="${e(v)}"${v===sel?' selected':''}>${e(l)}</option>`).join('');

function orderTotal(o){return (o.items||[]).reduce((s,i)=>s+n(i.qtd)*n(i.preco),0)}
function orderHours(o){return (o.items||[]).reduce((s,i)=>s+n(i.qtd)*n(i.horas),0)}
function orderCost(o){return (o.items||[]).reduce((s,i)=>s+n(i.qtd)*n(i.custo),0)}
function sumPags(o){return (o.pags||[]).reduce((s,p)=>s+n(p.valor),0)}
function received(o){return n(o.entrada)+sumPags(o)}
function late(o){return o.entrega&&o.entrega<today()&&!['entregue','cancelado'].includes(o.status)}
function prodCost(p,v){const g=v?v.g:p.g,h=v?v.h:p.h;return n(g)*n(p.custoG)+n(p.outros)}

async function save(c,id,data){
  data.atualizadoPor=me.id||null;data.atualizadoEm=Date.now();data=JSON.parse(JSON.stringify(data));
  if(id)return db.collection(c).doc(id).update(data);
  data.criadoPor=me.id;data.criadoEm=Date.now();
  return db.collection(c).add(data);
}
async function loadNames(){
  if(!usr)return;
  const ids=[...new Set(S.orders.flatMap(o=>[o.criadoPor,o.atualizadoPor]).filter(Boolean))];
  if(!ids.length)return;
  try{const p=await usr.profiles(ids);ids.forEach(i=>names[i]=p[i]&&p[i].name||'Usuário')}catch(x){}
}

/* ---------- navegação ---------- */
function nav(){
  $('#nav').innerHTML='<b>Gestão 3D</b>'+VIEWS.map(([k,l])=>`<button data-a="go" data-id="${k}" class="${S.view===k?'on':''}">${l}</button>`).join('')+'<button data-a="logout" style="margin-left:auto">Sair</button>';
}
function render(){
  nav();
  const f={dash:vDash,orders:vOrders,fin:vFin,clients:vClients,products:vProducts,printers:vPrinters}[S.view];
  $('#main').innerHTML=f();
}

/* ---------- painel ---------- */
function orderRow(o){
  const c=find('clients',o.cliente)||{};
  const its=o.items||[];
  const th=its.filter(i=>i.foto).slice(0,3).map(i=>`<img src="${e(blobUrl(i.foto))}" style="width:56px;height:56px;object-fit:cover;border-radius:8px">`).join('');
  const it=its.map(i=>`${e(i.qtd)}x <b>${e(i.nome||'Produto')}</b>${i.cor?' ('+e(i.cor)+')':''}`).join('<br>');
  return `<div class="row" data-a="editOrder" data-id="${o.id}"><div style="display:flex;gap:10px;align-items:center">${th}<div><b>#${o.num} ${e(c.nome||'Sem cliente')}</b><br><small>${it||'Sem itens'}<br>Entrega ${dt(o.entrega)}</small></div></div><div style="text-align:right"><span class="tag t-${o.status}">${SL[o.status]}</span> ${payTag(o)}<br><small>${brl(orderTotal(o))}</small>${late(o)?'<br><span class="tag t-atraso">Atrasado</span>':''}</div></div>`;
}
function list(title,arr){return `<h3>${title} (${arr.length})</h3>`+(arr.map(orderRow).join('')||'<div class="empty">Nenhum pedido</div>')}
function vDash(){
  const O=S.orders,act=O.filter(o=>o.status!=='cancelado');
  const by=s=>O.filter(o=>o.status===s);
  const fat=act.reduce((s,o)=>s+orderTotal(o),0),rec=act.reduce((s,o)=>s+received(o),0);
  const cap=S.printers.filter(p=>p.status==='ativa').reduce((s,p)=>s+n(p.horas)*n(p.dias),0);
  const pend=O.filter(o=>['novo','aguardando','producao'].includes(o.status)).reduce((s,o)=>s+orderHours(o),0);
  const pc=cap?pend/cap*100:0,cl=pc>100?'er':pc>=80?'wa':'ok',col=pc>100?'var(--er)':pc>=80?'var(--wa)':'var(--ok)';
  const urg=O.filter(o=>['novo','aguardando','producao','acabamento'].includes(o.status)).sort((a,b)=>(a.entrega||'9')>(b.entrega||'9')?1:-1).slice(0,6);
  const card=(k,v,c='')=>`<div class="card"><div class="k">${k}</div><div class="v ${c}">${v}</div></div>`;
  return `<div class="grid">${card('Total de pedidos',O.length)}${card('Aguardando produção',by('novo').length+by('aguardando').length)}${card('Em produção',by('producao').length)}${card('Prontos',by('pronto').length)}${card('Entregues',by('entregue').length)}${card('Atrasados',O.filter(late).length,O.some(late)?'er':'')}${card('Faturamento',brl(fat))}${card('Recebido',brl(rec))}${card('A receber',brl(fat-rec))}</div>
  <div class="card" style="margin-top:10px"><div class="k">Carga de produção vs capacidade semanal</div><div class="v ${cl}">${pc.toFixed(0)}%</div><small class="k">${pend.toFixed(1)} h pendentes de ${cap.toFixed(1)} h por semana (impressoras ativas)</small><div class="meter"><i style="width:${Math.min(pc,100)}%;background:${col}"></i></div></div>
  ${list('Pedidos para produzir logo',urg)}${list('Em produção',by('producao'))}${list('Prontos',by('pronto'))}${list('Entregues',by('entregue').slice(-8))}`;
}

/* ---------- pedidos ---------- */
function vOrders(){
  const q=(S.q||'').toLowerCase(),st=S.fs||'';
  let arr=[...S.orders].sort((a,b)=>b.num-a.num).filter(o=>(!st||o.status===st)&&(!q||JSON.stringify([o.num,(find('clients',o.cliente)||{}).nome,(find('clients',o.cliente)||{}).cidade,o.items]).toLowerCase().includes(q)));
  return `<div class="bar"><h2>Pedidos</h2><div style="display:flex;gap:8px"><button class="btn g" data-a="clientsList">Clientes</button><button class="btn" data-a="newOrder">Novo pedido</button></div></div>
  <div class="two"><input id="q" placeholder="Buscar por número, cliente, cidade, produto" value="${e(S.q||'')}" data-i="q"><select data-i="fs"><option value="">Todos os status</option>${opts(ST,st)}</select></div><div style="height:10px"></div>`+(arr.map(orderRow).join('')||'<div class="empty">Nenhum pedido encontrado</div>');
}
function photoBlock(it,i){return `<div style="display:flex;gap:10px;align-items:center">${it.foto?`<img src="${e(blobUrl(it.foto))}" style="width:72px;height:72px;object-fit:cover;border-radius:8px">`:'<div class="tag" style="width:72px;height:72px;display:flex;align-items:center;justify-content:center">Sem foto</div>'}${AS?`<div style="flex:1"><label>Foto do produto</label><input type="file" accept="image/*" data-f="${i}"></div>`:''}</div>`}
function itemHTML(it,i){
  const pr=S.products.map(p=>[p.id,p.nome]),p=find('products',it.pid),vs=(p&&p.vars)||[];
  return `<div class="item">${photoBlock(it,i)}<label>Nome do produto</label><input value="${e(it.nome)}" data-o="nome" data-ix="${i}" placeholder="O que o cliente pediu"><div class="two"><div><label>Produto do catálogo (opcional)</label><select data-o="pid" data-ix="${i}"><option value="">Selecione</option>${opts(pr,it.pid)}</select></div><div><label>Variação</label><select data-o="vi" data-ix="${i}"><option value="">Padrão</option>${opts(vs.map((v,k)=>[String(k),v.nome]),it.vi)}</select></div></div>
  <div class="two"><div><label>Quantidade</label><input type="number" min="1" value="${e(it.qtd)}" data-o="qtd" data-ix="${i}"></div><div><label>Cor</label><input value="${e(it.cor)}" data-o="cor" data-ix="${i}"></div></div>
  <div class="two"><div><label>Material</label><input value="${e(it.material)}" data-o="material" data-ix="${i}" placeholder="PLA, PETG..."></div><div><label>Preço unitário (R$)</label><input type="number" step="0.01" value="${e(it.preco)}" data-o="preco" data-ix="${i}"></div></div>
  <div class="two"><div><label>Filamento usado por unidade (g)</label><input type="number" step="0.1" value="${e(it.g)}" data-o="g" data-ix="${i}"></div><div><label>Custo de fabricação por unidade (R$)</label><input type="number" step="0.01" value="${e(it.custo)}" data-o="custo" data-ix="${i}"></div></div><small class="k" id="ip${i}"></small>
  <div class="two"><div><label>Horas de impressão por unidade</label><input type="number" step="0.1" value="${e(it.horas)}" data-o="horas" data-ix="${i}"></div><div style="display:flex;align-items:end"><button class="btn r" data-a="rmItem" data-id="${i}">Remover item</button></div></div></div>`;
}
function totals(){
  if(!D)return;const t=orderTotal(D),en=received(D),cu=orderCost(D);D.items.forEach((it,i)=>{const x=document.getElementById('ip'+i);if(x)x.textContent='Lucro por unidade '+brl(n(it.preco)-n(it.custo))+' · lucro do item '+brl(n(it.qtd)*(n(it.preco)-n(it.custo)))});
  const el=$('#tot');if(el)el.innerHTML=`Total <b>${brl(t)}</b> · Custo ${brl(cu)} · Lucro estimado <b class="${t-cu>=0?'ok':'er'}">${brl(t-cu)}</b><br>Recebido ${brl(en)} · Restante <b>${brl(t-en)}</b> · ${payTag(D)}<br>${orderHours(D).toFixed(1)} h de impressão`;
}
function openOrder(o){
  D=JSON.parse(JSON.stringify(o));if(!D.items)D.items=[];
  const cl=S.clients.map(c=>[c.id,c.nome+(c.cidade?' ('+c.cidade+')':'')]);
  const who=D.id?`<small class="k">Criado por ${e(names[D.criadoPor]||'-')} · alterado por ${e(names[D.atualizadoPor]||'-')}</small>`:'';
  modal(D.id?`Pedido #${D.num}`:'Novo pedido',`
  <label>Cliente</label><select data-d="cliente"><option value="">Selecione um cliente já cadastrado</option>${opts(cl,D.cliente)}</select>
  <label>Ou cadastre um novo cliente agora (nome, telefone, cidade)</label><div class="two"><input placeholder="Nome completo" value="${e(D.cNome)}" data-d="cNome"><input placeholder="Telefone ou WhatsApp" value="${e(D.cTel)}" data-d="cTel"></div><input placeholder="Cidade" value="${e(D.cCidade)}" data-d="cCidade" style="margin-top:8px">
  <div class="two"><div><label>Status</label><select data-d="status">${opts(ST,D.status)}</select></div><div><label>Data do pedido</label><input type="date" value="${e(D.data)}" data-d="data"></div></div>
  <div class="two"><div><label>Entrega solicitada</label><input type="date" value="${e(D.entrega)}" data-d="entrega"></div><div><label>Forma de pagamento</label><input value="${e(D.pagto)}" data-d="pagto" placeholder="Pix, dinheiro, cartão"></div></div>
  <div class="two"><div><label>Entrada / sinal (R$)</label><input type="number" step="0.01" value="${e(D.entrada)}" data-d="entrada"></div><div></div></div>
  <h3>Itens</h3><div id="items">${D.items.map(itemHTML).join('')}</div><button class="btn g" data-a="addItem" style="margin-top:8px">Adicionar item</button>
  <label>Observações</label><textarea rows="2" data-d="obs">${e(D.obs)}</textarea>
  <div class="card" id="tot" style="margin-top:10px"></div>${payHist(D)}${who}
  ${D.id?`<div class="bar" style="margin:12px 0 0"><button class="btn g" data-a="pay" data-id="${D.id}">Registrar pagamento</button><button class="btn g" data-a="quit">Marcar quitado</button><button class="btn r" data-a="delOrder">Excluir</button></div>`:''}`,saveOrder);
  totals();
}
async function saveOrder(){
  if(!D.cliente&&D.cNome){const r=await save('clients',null,{nome:D.cNome,tel:D.cTel||'',cidade:D.cCidade||''});D.cliente=r.id}
  if(!D.cliente){alert('Escolha um cliente ou preencha o nome do novo cliente.');return false}
  if(!D.items.length){alert('Adicione ao menos um item.');return false}
  const d={cliente:D.cliente,status:D.status,data:D.data,entrega:D.entrega,pagto:D.pagto||'',entrada:n(D.entrada),obs:D.obs||'',items:D.items.map(i=>({...i,qtd:n(i.qtd),preco:n(i.preco),horas:n(i.horas),g:n(i.g),custo:n(i.custo)}))};
  if(D.id)await save('orders',D.id,d);
  else{d.num=S.orders.reduce((m,o)=>Math.max(m,o.num||0),0)+1;await save('orders',null,d)}
}
function onOrderInput(t){
  if(t.dataset.d){D[t.dataset.d]=t.value;if(t.dataset.d==='entrada')totals();return}
  const i=+t.dataset.ix,it=D.items[i],k=t.dataset.o;it[k]=t.value;
  if(k==='g'){const pp=find('products',it.pid);if(pp){it.custo=(n(it.g)*n(pp.custoG)+n(pp.outros)).toFixed(2);const ci=document.querySelector('[data-o="custo"][data-ix="'+i+'"]');if(ci)ci.value=it.custo}}
  if(k==='pid'||k==='vi'){
    if(k==='pid')it.vi='';
    const p=find('products',it.pid);
    if(p){const v=it.vi!==''&&p.vars?p.vars[+it.vi]:null;it.nome=p.nome+(v?' - '+v.nome:'');it.preco=v&&v.preco!=null&&v.preco!==''?v.preco:p.preco;it.horas=v&&v.h!==''?v.h:p.h;it.g=v&&v.g!==''?v.g:p.g;it.custo=(n(it.g)*n(p.custoG)+n(p.outros)).toFixed(2);if(!it.foto&&p.foto)it.foto=p.foto}
    $('#items').innerHTML=D.items.map(itemHTML).join('');
  }
  totals();
}

/* ---------- clientes ---------- */
function vClients(){
  return `<div class="bar"><h2>Clientes</h2><button class="btn" data-a="newClient">Novo cliente</button></div>`+
  (S.clients.sort((a,b)=>a.nome>b.nome?1:-1).map(c=>{const k=S.orders.filter(o=>o.cliente===c.id);return `<div class="row" data-a="editClient" data-id="${c.id}"><div><b>${e(c.nome)}</b><br><small>${e(c.tel)} ${c.cidade?'· '+e(c.cidade):''}</small></div><span class="tag">${k.length} pedido(s)</span></div>`}).join('')||'<div class="empty">Nenhum cliente cadastrado</div>');
}
function clientForm(c){
  const k=c.id?S.orders.filter(o=>o.cliente===c.id).sort((a,b)=>b.num-a.num):[];
  modal(c.id?'Cliente':'Novo cliente',fields([['nome','Nome completo',c.nome],['tel','Telefone ou WhatsApp',c.tel],['cidade','Cidade',c.cidade],['end','Endereço (opcional)',c.end],['obs','Observações',c.obs,'area']])+
  (k.length?'<h3>Histórico</h3>'+k.map(o=>`<div class="row" data-a="editOrder" data-id="${o.id}"><span>#${o.num} · ${dt(o.entrega)}</span><span>${brl(orderTotal(o))} <span class="tag t-${o.status}">${SL[o.status]}</span></span></div>`).join(''):'')+
  (c.id?'<button class="btn r" data-a="del" data-id="clients/'+c.id+'" style="margin-top:12px">Excluir cliente</button>':''),()=>{const v=read();if(!v.nome)return alert('Informe o nome.')||false;return save('clients',c.id,v)});
}

/* ---------- produtos ---------- */
function vProducts(){
  return `<div class="bar"><h2>Produtos</h2><button class="btn" data-a="newProduct">Novo produto</button></div>`+
  (S.products.map(p=>{const c=prodCost(p),l=n(p.preco)-c,m=n(p.preco)?l/n(p.preco)*100:0;return `<div class="row" data-a="editProduct" data-id="${p.id}"><div>${p.foto?`<img src="${e(blobUrl(p.foto))}" style="float:left;width:52px;height:52px;object-fit:cover;border-radius:8px;margin-right:10px">`:''}<b>${e(p.nome)}</b><br><small>${e(p.cat)} · ${n(p.h)} h · custo ${brl(c)} · ${(p.vars||[]).length} variação(ões)</small></div><div style="text-align:right">${brl(p.preco)}<br><small class="${m<30?'wa':'ok'}">lucro ${brl(l)} (${m.toFixed(0)}%)</small></div></div>`}).join('')||'<div class="empty">Nenhum produto cadastrado</div>');
}
function productForm(p){
  const vs=(p.vars||[]).map(v=>[v.nome,v.h,v.g,v.preco].join(';')).join('\n');
  modal(p.id?'Produto':'Novo produto',fields([['nome','Nome',p.nome],['cat','Categoria',p.cat],['desc','Descrição',p.desc,'area'],['h','Tempo de impressão (horas)',p.h,'num'],['g','Filamento usado (gramas)',p.g,'num'],['custoG','Custo do material por grama (R$)',p.custoG??0.1,'num'],['outros','Outros custos, energia incluída (R$)',p.outros,'num'],['preco','Preço de venda (R$)',p.preco,'num']])+
  `${prodExtra(p)}<label>Variações (uma por linha: nome;horas;gramas;preço)</label><textarea name="vars" rows="4" placeholder="Sagrada Família branca;8;120;69.90">${e(vs)}</textarea>
  <div class="card" id="calc" style="margin-top:10px"></div>`+(p.id?'<button class="btn r" data-a="del" data-id="products/'+p.id+'" style="margin-top:12px">Excluir produto</button>':''),()=>{
    const v=read();if(!v.nome)return alert('Informe o nome.')||false;
    v.vars=(v.vars||'').split('\n').map(l=>l.split(';').map(s=>s.trim())).filter(a=>a[0]).map(a=>({nome:a[0],h:a[1]||'',g:a[2]||'',preco:a[3]||''}));
    ['h','g','custoG','outros','preco'].forEach(k=>v[k]=n(v[k]));return save('products',p.id,v)});
  calc();
}
function calc(){
  const el=$('#calc');if(!el)return;const v=read(),c=n(v.g)*n(v.custoG)+n(v.outros),l=n(v.preco)-c;
  el.innerHTML=`Custo <b>${brl(c)}</b> · Lucro por unidade <b>${brl(l)}</b> · Margem <b>${n(v.preco)?(l/n(v.preco)*100).toFixed(0):0}%</b>`;
}

/* ---------- impressoras ---------- */
function vPrinters(){
  const act=S.printers.filter(p=>p.status==='ativa'),cap=act.reduce((s,p)=>s+n(p.horas)*n(p.dias),0);
  return `<div class="bar"><h2>Impressoras</h2><button class="btn" data-a="newPrinter">Nova impressora</button></div><div class="card" style="margin-bottom:10px"><div class="k">Capacidade semanal da fábrica (ativas)</div><div class="v">${cap.toFixed(1)} h</div></div>`+
  (S.printers.map(p=>`<div class="row" data-a="editPrinter" data-id="${p.id}"><div><b>${e(p.nome)}</b><br><small>${e(p.modelo)} · ${n(p.horas)} h/dia · ${n(p.dias)} dias/semana</small></div><span class="tag" style="color:${p.status==='ativa'?'var(--ok)':p.status==='manutencao'?'var(--wa)':'var(--er)'}">${{ativa:'Ativa',parada:'Parada',manutencao:'Em manutenção'}[p.status]||'Ativa'}</span></div>`).join('')||'<div class="empty">Nenhuma impressora cadastrada</div>');
}
function printerForm(p){
  modal(p.id?'Impressora':'Nova impressora',fields([['nome','Nome ou identificação',p.nome],['modelo','Modelo',p.modelo],['horas','Horas disponíveis por dia',p.horas??20,'num'],['dias','Dias de funcionamento por semana',p.dias??7,'num']])+
  `<label>Situação</label><select name="status">${opts([['ativa','Ativa'],['parada','Parada'],['manutencao','Em manutenção']],p.status||'ativa')}</select>`+(p.id?'<button class="btn r" data-a="del" data-id="printers/'+p.id+'" style="margin-top:12px">Excluir impressora</button>':''),()=>{const v=read();if(!v.nome)return alert('Informe o nome.')||false;v.horas=n(v.horas);v.dias=n(v.dias);return save('printers',p.id,v)});
}

/* ---------- modal e formulários ---------- */
function fields(a){return a.map(([k,l,v,t])=>`<label>${l}</label>`+(t==='area'?`<textarea name="${k}" rows="2">${e(v)}</textarea>`:`<input name="${k}" ${t==='num'?'type="number" step="0.01"':''} value="${e(v)}">`)).join('')}
function read(){const o={};document.querySelectorAll('#box [name]').forEach(x=>o[x.name]=x.value);return o}
function modal(title,html,onSave){
  modalSave=onSave;
  $('#box').innerHTML=`<div class="bar"><h2>${e(title)}</h2><button class="btn g" data-a="close">Fechar</button></div>${html}<button class="btn" data-a="msave" style="width:100%;margin-top:14px">Salvar</button>`;
  $('#modal').style.display='flex';
}
function closeModal(){$('#modal').style.display='none';modalSave=null;D=null}

const A={
  go:id=>{S.view=id;render();scrollTo(0,0)},
  close:closeModal,
  msave:async()=>{if(!modalSave)return;try{const r=await modalSave();if(r!==false)closeModal()}catch(x){console.error(x);alert('Não foi possível salvar: '+((x&&x.message)||x)+'. Se falar de permissão, o dono do link precisa liberar acesso de edição para você.')}},
  newOrder:()=>openOrder({status:'novo',data:today(),items:[]}),
  editOrder:id=>{closeModal();openOrder(find('orders',id))},
  addItem:()=>{D.items.push({qtd:1,preco:'',horas:'',cor:'',material:'PLA',pid:'',vi:'',nome:''});$('#items').innerHTML=D.items.map(itemHTML).join('')},
  rmItem:i=>{D.items.splice(+i,1);$('#items').innerHTML=D.items.map(itemHTML).join('');totals()},
  quit:()=>{D.entrada=Math.max(0,orderTotal(D)-sumPags(D));const el=$('[data-d="entrada"]');if(el)el.value=D.entrada;totals()},
  delOrder:async()=>{if(confirm('Excluir este pedido?')){await db.collection('orders').doc(D.id).delete();closeModal()}},
  logout:async()=>{await sb.auth.signOut();location.reload()},
  ftab:id=>{S.ft=id;render()},ff:id=>{S.ff=id;render()},pay:id=>{closeModal();payForm(find('orders',id))},newExp:()=>expForm({}),editExp:id=>expForm(find('expenses',id)),paid:async id=>{await save('expenses',id,{status:'paga',pagoEm:today()})},
  clientsList:()=>modal('Clientes',`<button class="btn g" data-a="newClient">Novo cliente</button><div style="height:10px"></div>`+(S.clients.map(c=>`<div class="row" data-a="editClient" data-id="${c.id}"><div><b>${e(c.nome)}</b><br><small>${e(c.tel)} ${c.cidade?'· '+e(c.cidade):''}</small></div><span class="tag">${S.orders.filter(o=>o.cliente===c.id).length} pedido(s)</span></div>`).join('')||'<div class="empty">Nenhum cliente</div>'),()=>{}),
  newClient:()=>clientForm({}),editClient:id=>{closeModal();clientForm(find('clients',id))},
  newProduct:()=>productForm({}),editProduct:id=>productForm(find('products',id)),
  newPrinter:()=>printerForm({}),editPrinter:id=>printerForm(find('printers',id)),
  del:async id=>{if(confirm('Excluir este registro?')){const[c,i]=id.split('/');await db.collection(c).doc(i).delete();closeModal()}}
};
document.addEventListener('click',ev=>{const t=ev.target.closest('[data-a]');if(t&&A[t.dataset.a])A[t.dataset.a](t.dataset.id,t)});
document.addEventListener('input',ev=>{
  const t=ev.target;
  if(t.dataset.i){S[t.dataset.i]=t.value;const p=t.selectionStart;render();const x=$('#q');if(x&&t.dataset.i==='q'){x.focus();x.setSelectionRange(p,p)}return}
  if(t.closest('#box')&&(t.dataset.d||t.dataset.o))onOrderInput(t);
  else if(t.closest('#box'))calc();
});
document.addEventListener('change',ev=>{const t=ev.target;if(t.dataset.i){S[t.dataset.i]=t.value;render()}if(t.closest('#box')&&(t.dataset.d||t.dataset.o)&&t.tagName==='SELECT')onOrderInput(t)});

/* ---------- financeiro ---------- */
function payTag(o){const t=orderTotal(o),r=received(o);const x=t>0&&r>=t-0.004?['Pago','t-entregue']:r>0?['Parcialmente pago','t-producao']:['Pagamento pendente','t-aguardando'];return `<span class="tag ${x[1]}">${x[0]}</span>`}
function payHist(o){const a=[];if(n(o.entrada))a.push([o.data,o.entrada,'Entrada']);(o.pags||[]).forEach(p=>a.push([p.data,p.valor,'Pagamento']));return a.length?'<h3>Recebimentos</h3>'+a.map(x=>`<div class="row" style="cursor:default"><span>${dt(x[0])} · ${x[2]}</span><b>${brl(x[1])}</b></div>`).join(''):''}
function rng(){const f=S.ff||'mes',t=today(),d=new Date();
 if(f==='hoje')return[t,t];
 if(f==='semana'){const a=new Date(d);a.setDate(d.getDate()-((d.getDay()+6)%7));const b=new Date(a);b.setDate(a.getDate()+6);return[ymd(a),ymd(b)]}
 if(f==='mes')return[ymd(new Date(d.getFullYear(),d.getMonth(),1)),ymd(new Date(d.getFullYear(),d.getMonth()+1,0))];
 if(f==='custom')return[S.fa||'0000-00-00',S.fb||'9999-99-99'];
 return['0000-00-00','9999-99-99']}
const inR=(d,r)=>!!d&&d>=r[0]&&d<=r[1];
function fin(r){
 const ok=S.orders.filter(o=>o.status!=='cancelado'&&inR(o.data,r));
 const fat=ok.reduce((s,o)=>s+orderTotal(o),0),cus=ok.reduce((s,o)=>s+orderCost(o),0);
 let rec=0;S.orders.forEach(o=>{if(inR(o.data,r))rec+=n(o.entrada);(o.pags||[]).forEach(p=>{if(inR(p.data,r))rec+=n(p.valor)})});
 const ex=S.expenses.filter(x=>inR(x.data,r)),sm=a=>a.reduce((s,x)=>s+n(x.valor),0);
 const ger=sm(ex.filter(x=>x.incl!=='sim')),inc=sm(ex.filter(x=>x.incl==='sim')),pg=sm(ex.filter(x=>x.status==='paga'));
 return{fat,cus,rec,ger,inc,bruto:fat-cus,liq:fat-cus-ger,caixa:rec-pg}}
function vFin(){
 const ft=S.ft||'painel',f=S.ff||'mes';
 const tabs=[['painel','Painel de lucros'],['receber','Contas a receber'],['pagar','Contas a pagar']];
 const hd=`<div class="bar"><h2>Gestão financeira</h2></div><div style="display:flex;gap:6px;overflow-x:auto;margin-bottom:10px">${tabs.map(([k,l])=>`<button class="btn ${ft===k?'':'g'}" data-a="ftab" data-id="${k}">${l}</button>`).join('')}</div>`;
 if(ft==='receber')return hd+vRec();
 if(ft==='pagar')return hd+vPag();
 const r=rng(),m=fin(r);
 const rec=S.orders.filter(o=>o.status!=='cancelado').reduce((s,o)=>s+Math.max(0,orderTotal(o)-received(o)),0);
 const pag=S.expenses.filter(x=>x.status!=='paga').reduce((s,x)=>s+n(x.valor),0);
 const fl=[['hoje','Hoje'],['semana','Semana'],['mes','Mês'],['custom','Período'],['geral','Geral']];
 const card=(k,v,c='')=>`<div class="card"><div class="k">${k}</div><div class="v ${c}">${brl(v)}</div></div>`;
 const it=[['Faturamento',m.fat,'var(--pu)'],['Recebido',m.rec,'var(--ok)'],['Custo de fabricação',m.cus,'var(--wa)'],['Despesas gerais',m.ger,'var(--er)'],['Lucro líquido',m.liq,m.liq<0?'var(--er)':'#c4b5fd']];
 const mm=Math.max(1,...it.map(x=>Math.abs(x[1])));
 const ms=[];for(let i=5;i>=0;i--){const d=new Date();d.setDate(1);d.setMonth(d.getMonth()-i);ms.push([d.toLocaleDateString('pt-BR',{month:'short'}),fin([ymd(new Date(d.getFullYear(),d.getMonth(),1)),ymd(new Date(d.getFullYear(),d.getMonth()+1,0))])])}
 const mx=Math.max(1,...ms.flatMap(([,x])=>[x.fat,x.rec,Math.abs(x.liq)]));
 return hd+`<div style="display:flex;gap:6px;overflow-x:auto;margin-bottom:10px">${fl.map(([k,l])=>`<button class="btn ${f===k?'':'g'}" data-a="ff" data-id="${k}">${l}</button>`).join('')}</div>`+
 (f==='custom'?`<div class="two" style="margin-bottom:10px"><div><label>De</label><input type="date" value="${e(S.fa)}" data-i="fa"></div><div><label>Até</label><input type="date" value="${e(S.fb)}" data-i="fb"></div></div>`:'')+
 `<div class="grid">${card('Faturamento',m.fat)}${card('Dinheiro recebido',m.rec,'ok')}${card('Custos de fabricação',m.cus,'wa')}${card('Despesas gerais',m.ger,'er')}${card('Lucro bruto',m.bruto)}${card('Lucro líquido',m.liq,m.liq<0?'er':'ok')}${card('Contas a receber',rec,'wa')}${card('Contas a pagar',pag,'er')}${card('Saldo de caixa',m.caixa,m.caixa<0?'er':'ok')}</div>
 <div class="card" style="margin-top:10px"><h3 style="margin-top:0">Faturou, recebeu, gastou e lucrou</h3>${it.map(([l,v,c])=>`<div style="margin:8px 0"><div style="display:flex;justify-content:space-between"><span>${l}</span><b>${brl(v)}</b></div><div class="meter"><i style="width:${Math.abs(v)/mm*100}%;background:${c}"></i></div></div>`).join('')}
 <small class="k">Pedido pendente não conta como recebido. Faturamento, custos e lucro usam a data do pedido; recebido usa a data de cada pagamento; despesas usam a data da despesa. Contas a receber e a pagar mostram o saldo em aberto de todos os períodos.${m.inc?` Despesas marcadas como já incluídas nos custos dos pedidos (${brl(m.inc)}) não são descontadas de novo no lucro.`:''}</small></div>
 <div class="card" style="margin-top:10px"><h3 style="margin-top:0">Últimos 6 meses</h3><div style="display:flex;gap:4px">${ms.map(([l,x])=>`<div style="flex:1;text-align:center"><div style="display:flex;gap:3px;align-items:flex-end;height:110px;justify-content:center">${[[x.fat,'var(--pu)'],[x.rec,'var(--ok)'],[x.liq,x.liq<0?'var(--er)':'#c4b5fd']].map(([v,c])=>`<i style="display:block;width:10px;height:${Math.max(2,Math.abs(v)/mx*100)}%;background:${c};border-radius:3px 3px 0 0"></i>`).join('')}</div><small class="k">${l}</small></div>`).join('')}</div><small class="k">Roxo: faturamento · Verde: recebido · Lilás: lucro líquido</small></div>`;
}
function vRec(){
 const a=S.orders.filter(o=>o.status!=='cancelado'&&orderTotal(o)-received(o)>0.004).sort((x,y)=>(x.data||'')>(y.data||'')?1:-1);
 const tot=a.reduce((s,o)=>s+orderTotal(o)-received(o),0);
 return `<div class="card" style="margin-bottom:10px"><div class="k">Total a receber</div><div class="v wa">${brl(tot)}</div></div>`+(a.map(o=>{const c=find('clients',o.cliente)||{},pr=(o.items||[]).map(i=>`${e(i.qtd)}x ${e(i.nome||'Produto')}`).join(', ');return `<div class="row" style="cursor:default"><div><b>#${o.num} ${e(c.nome||'Sem cliente')}</b><br><small>${pr}<br>Pedido em ${dt(o.data)} · Total ${brl(orderTotal(o))} · Recebido ${brl(received(o))}</small></div><div style="text-align:right"><b class="wa">${brl(orderTotal(o)-received(o))}</b><br><button class="btn" data-a="pay" data-id="${o.id}" style="margin-top:6px">Registrar pagamento</button></div></div>`}).join('')||'<div class="empty">Nada a receber</div>');
}
function vPag(){
 const a=[...S.expenses].sort((x,y)=>(x.status==='paga')-(y.status==='paga')||((y.data||'')>(x.data||'')?1:-1));
 const pend=S.expenses.filter(x=>x.status!=='paga').reduce((s,x)=>s+n(x.valor),0);
 return `<div class="bar"><div class="card"><div class="k">Total a pagar</div><div class="v er">${brl(pend)}</div></div><button class="btn" data-a="newExp">Nova despesa</button></div>`+(a.map(x=>`<div class="row" data-a="editExp" data-id="${x.id}"><div><b>${e(x.desc)}</b><br><small>${e(x.cat)} · ${dt(x.data)}${x.incl==='sim'?' · já incluída nos custos dos pedidos':''}</small></div><div style="text-align:right">${brl(x.valor)}<br>${x.status==='paga'?'<span class="tag t-entregue">Paga</span>':`<button class="btn" data-a="paid" data-id="${x.id}" style="margin-top:6px">Marcar paga</button>`}</div></div>`).join('')||'<div class="empty">Nenhuma despesa registrada</div>');
}
function expForm(x){
 S.expEdit=!!x.id;
 const cats=['Filamentos','Energia','Manutenção','Embalagens','Ferramentas','Outros custos'];
 modal(x.id?'Despesa':'Nova despesa',fields([['desc','Descrição',x.desc]])+`<label>Categoria</label><select name="cat">${opts(cats.map(c=>[c,c]),x.cat||'Filamentos')}</select>`+fields([['valor','Valor (R$)',x.valor,'num']])+
 `<label>Data</label><input type="date" name="data" value="${e(x.data||today())}"><label>Situação</label><select name="status">${opts([['pendente','Pendente (a pagar)'],['paga','Paga']],x.status||'pendente')}</select>
 <label>Esta despesa já está nos custos de fabricação dos pedidos?</label><select name="incl">${opts([['nao','Não, é despesa geral'],['sim','Sim, não contar de novo no lucro']],x.incl||(x.id?'nao':'sim'))}</select>`+(x.id?'<button class="btn r" data-a="del" data-id="expenses/'+x.id+'" style="margin-top:12px">Excluir despesa</button>':''),
 ()=>{const v=read();if(!v.desc||n(v.valor)<=0){alert('Informe a descrição e o valor.');return false}v.valor=n(v.valor);return save('expenses',x.id,v)});
}
function payForm(o){
 const pend=orderTotal(o)-received(o);
 modal('Registrar pagamento #'+o.num,`<div class="card">Total ${brl(orderTotal(o))} · Recebido ${brl(received(o))} · Pendente <b>${brl(pend)}</b></div>`+fields([['valor','Valor recebido (R$)',pend>0?pend.toFixed(2):'','num']])+`<label>Data do recebimento</label><input type="date" name="data" value="${today()}">`+payHist(o),()=>{
  const v=read(),val=n(v.valor);if(val<=0){alert('Informe o valor.');return false}
  if(val>pend+0.004&&!confirm('O valor é maior que o pendente. Continuar?'))return false;
  return save('orders',o.id,{pags:[...(o.pags||[]),{data:v.data||today(),valor:val}]})});
}
document.addEventListener('change',ev=>{const t=ev.target;if(t.name==='cat'&&t.closest('#box')&&!S.expEdit){const x=document.querySelector('#box [name="incl"]');if(x)x.value=t.value==='Filamentos'?'sim':'nao'}});
function pfImg(id){return id?`<img src="${e(blobUrl(id))}" style="width:72px;height:72px;object-fit:cover;border-radius:8px">`:'<div class="tag" style="width:72px;height:72px;display:flex;align-items:center;justify-content:center">Sem foto</div>'}
function prodExtra(p){
 const lk=(String(p.obs||'').match(/https:\/\/[^\s<>"']+/g)||[]).map(u=>`<a href="${e(u)}" target="_blank" rel="noopener" style="color:#c4b5fd;word-break:break-all">${e(u)}</a>`).join('<br>');
 return `<label>Foto do produto</label><div style="display:flex;gap:10px;align-items:center"><div id="pfimg">${pfImg(p.foto)}</div>${AS?'<input type="file" accept="image/*" data-pf="1">':'<small class="k">Envio de foto indisponível para este acesso</small>'}</div><input type="hidden" name="foto" value="${e(p.foto)}">
 <label>Observações (links ou anotações)</label><textarea name="obs" rows="3" placeholder="Cole um link do modelo, instruções, anotações...">${e(p.obs)}</textarea>${lk?`<small class="k">Links:</small><br>${lk}`:''}`}
async function pUpload(f){
 try{
  const bmp=await createImageBitmap(f),r=Math.min(1,900/Math.max(bmp.width,bmp.height));
  const c=document.createElement('canvas');c.width=Math.round(bmp.width*r);c.height=Math.round(bmp.height*r);c.getContext('2d').drawImage(bmp,0,0,c.width,c.height);
  const b=await new Promise(res=>c.toBlob(res,'image/jpeg',0.8));
  const u=await AS.upload(b);document.querySelector('#box [name="foto"]').value=u.id;$('#pfimg').innerHTML=pfImg(u.id);
 }catch(x){alert('Não foi possível enviar a foto.')}
}
document.addEventListener('change',ev=>{const t=ev.target;if(t.dataset&&t.dataset.pf&&t.files&&t.files[0])pUpload(t.files[0])});
async function upPhoto(i,f){
  try{
    const bmp=await createImageBitmap(f),r=Math.min(1,900/Math.max(bmp.width,bmp.height));
    const c=document.createElement('canvas');c.width=Math.round(bmp.width*r);c.height=Math.round(bmp.height*r);c.getContext('2d').drawImage(bmp,0,0,c.width,c.height);
    const b=await new Promise(res=>c.toBlob(res,'image/jpeg',0.8));
    const u=await AS.upload(b);D.items[i].foto=u.id;
    $('#items').innerHTML=D.items.map(itemHTML).join('');
  }catch(x){alert('Não foi possível enviar a foto.')}
}
document.addEventListener('change',ev=>{const t=ev.target;if(t.dataset&&t.dataset.f!==undefined&&t.files&&t.files[0])upPhoto(+t.dataset.f,t.files[0])});
/* ---------- inicialização ---------- */
function blobUrl(id){return id?sb.storage.from('fotos').getPublicUrl(id).data.publicUrl:''}
function loginScreen(){
 $('#nav').innerHTML='<b>Gestão 3D</b>';
 $('#main').innerHTML=`<div class="card" style="max-width:380px;margin:40px auto"><h2>Entrar</h2><label>E-mail</label><input id="lm" type="email" autocomplete="username"><label>Senha</label><input id="ls" type="password" autocomplete="current-password"><button class="btn" id="lb" style="width:100%;margin-top:14px">Entrar</button><div id="lerr" class="er" style="margin-top:8px"></div></div>`;
 return new Promise(res=>{
  const go=async()=>{const {data,error}=await sb.auth.signInWithPassword({email:$('#lm').value.trim(),password:$('#ls').value});if(error){$('#lerr').textContent='E-mail ou senha incorretos.';return}res(data.session)};
  $('#lb').onclick=go;$('#ls').onkeydown=ev=>{if(ev.key==='Enter')go()};
 });
}
(async function boot(){
 if(!window.supabase||SUPA_URL.startsWith('COLE')){$('#main').innerHTML='<div class="empty">Configuração pendente: preencha SUPA_URL e SUPA_KEY no início do arquivo index.html.</div>';return}
 sb=supabase.createClient(SUPA_URL,SUPA_KEY);
 let {data:{session}}=await sb.auth.getSession();
 if(!session)session=await loginScreen();
 const u=session.user,nm=(u.user_metadata&&u.user_metadata.name)||(u.email||'Usuário').split('@')[0];
 me={id:nm,name:nm};
 usr={profiles:async ids=>Object.fromEntries(ids.map(i=>[i,{name:i}]))};
 AS={upload:async blob=>{const id=crypto.randomUUID()+'.jpg';const {error}=await sb.storage.from('fotos').upload(id,blob,{contentType:'image/jpeg'});if(error)throw error;return{id}}};
 const cache={},reload={};
 db={collection:c=>({
  onSnapshot(cb,eb){
   const load=async()=>{const {data,error}=await sb.from('docs').select('id,data').eq('col',c);if(error){eb&&eb(error);return}cache[c]={};data.forEach(r=>cache[c][r.id]=r.data);await cb({docs:data.map(r=>({id:r.id,data:()=>r.data}))})};
   reload[c]=load;load();
   sb.channel('rt-'+c).on('postgres_changes',{event:'*',schema:'public',table:'docs',filter:'col=eq.'+c},load).subscribe();
  },
  async add(d){const {data,error}=await sb.from('docs').insert({col:c,data:d}).select('id').single();if(error)throw error;await reload[c]();return{id:data.id}},
  doc:id=>({
   async update(d){const m={...((cache[c]||{})[id]||{}),...d};const {error}=await sb.from('docs').update({data:m,updated_at:new Date().toISOString()}).eq('id',id);if(error)throw error;await reload[c]()},
   async delete(){const {error}=await sb.from('docs').delete().eq('id',id);if(error)throw error;await reload[c]()}
  })
 })};
 ['printers','clients','products','orders','expenses'].forEach(c=>db.collection(c).onSnapshot(async s=>{
  S[c]=s.docs.map(x=>({id:x.id,...x.data()}));
  if(c==='orders')await loadNames();
  if($('#modal').style.display!=='flex')render();
 },err=>{$('#main').innerHTML='<div class="empty">Erro ao ler dados: '+e(err&&err.message)+'</div>'}));
})();
</script>
</body>
</html>
