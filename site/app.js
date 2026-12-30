document.getElementById('year').textContent=new Date().getFullYear();
const m=document.getElementById('menu'),n=document.getElementById('nav');
const set=o=>{n.classList.toggle('open',o);m.setAttribute('aria-expanded',o);m.setAttribute('aria-label',o?'Fechar menu':'Abrir menu');m.textContent=o?'×':'☰'};
m.onclick=()=>set(!n.classList.contains('open'));
n.querySelectorAll('a').forEach(a=>a.onclick=()=>set(false));
addEventListener('keydown',e=>{if(e.key==='Escape'&&n.classList.contains('open')){set(false);m.focus()}});
