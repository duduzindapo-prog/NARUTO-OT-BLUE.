(() => {
  const canvas=document.getElementById('world'),ctx=canvas.getContext('2d');
  const W=480,H=320,T=32,C=15,R=10;canvas.width=W;canvas.height=H;
  const player={x:7,y:5,hp:150,mana:80,xp:0,level:8};
  const monsters=[{x:11,y:3,name:'Lobo sombrio',hp:45,max:45,alive:true},{x:3,y:8,name:'Lobo sombrio',hp:45,max:45,alive:true},{x:12,y:8,name:'Esqueleto errante',hp:70,max:70,alive:true}];
  const trees=[[1,1],[2,1],[3,1],[12,1],[13,1],[14,1],[0,3],[0,4],[14,4],[1,9],[2,9],[13,9],[14,9]];
  const stones=[[4,3],[5,3],[9,2],[10,2],[4,7],[9,7],[10,7]];
  let messageTimer;
  function log(s){const el=document.getElementById('log'),p=document.createElement('p');p.textContent=s;el.prepend(p);while(el.children.length>5)el.lastChild.remove()}
  function tile(x,y,color){ctx.fillStyle=color;ctx.fillRect(x*T,y*T,T,T);ctx.strokeStyle='#242a23';ctx.strokeRect(x*T,y*T,T,T)}
  function draw(){
    for(let y=0;y<R;y++)for(let x=0;x<C;x++){let c=((x+y)%2)?'#34402e':'#394632';tile(x,y,c)}
    for(let x=0;x<C;x++){tile(x,0,'#34302b');tile(x,R-1,'#34302b')}
    for(let y=0;y<R;y++){tile(0,y,'#34302b');tile(C-1,y,'#34302b')}
    // trilha de pedra e praça
    for(let x=5;x<10;x++)tile(x,5,'#696052');for(let y=4;y<7;y++)tile(7,y,'#696052');
    for(const [x,y] of stones){tile(x,y,'#5b554b');ctx.fillStyle='#81796a';ctx.fillRect(x*T+7,y*T+8,18,15)}
    for(const [x,y] of trees){ctx.fillStyle='#211f1d';ctx.fillRect(x*T+9,y*T+20,14,12);ctx.fillStyle='#1c3024';ctx.fillRect(x*T+3,y*T+4,26,23);ctx.fillStyle='#344c32';ctx.fillRect(x*T+8,y*T+2,16,15)}
    // lamp posts
    for(const [x,y] of [[6,4],[8,6]]){ctx.fillStyle='#342a20';ctx.fillRect(x*T+14,y*T+12,4,18);ctx.fillStyle='#d6a65c';ctx.fillRect(x*T+11,y*T+6,10,8);ctx.fillStyle='#e7bc70';ctx.fillRect(x*T+14,y*T+8,4,4)}
    for(const m of monsters)if(m.alive){ctx.fillStyle='#171217';ctx.fillRect(m.x*T+7,m.y*T+9,19,19);ctx.fillStyle=m.name.includes('Esqueleto')?'#c7c1aa':'#6c403c';ctx.fillRect(m.x*T+9,m.y*T+6,15,15);ctx.fillStyle='#d34c45';ctx.fillRect(m.x*T+11,m.y*T+11,3,3);ctx.fillRect(m.x*T+19,m.y*T+11,3,3);ctx.fillStyle='#160f12';ctx.fillRect(m.x*T+8,m.y*T+3,17,4)}
    // player sprite, original pixel-art placeholder
    const px=player.x*T,py=player.y*T;ctx.fillStyle='#151116';ctx.fillRect(px+8,py+7,17,22);ctx.fillStyle='#b89a78';ctx.fillRect(px+11,py+5,12,10);ctx.fillStyle='#4a252b';ctx.fillRect(px+8,py+15,17,12);ctx.fillStyle='#b6b0a1';ctx.fillRect(px+5,py+15,4,13);ctx.fillStyle='#c4a66e';ctx.fillRect(px+13,py+26,5,5);ctx.fillRect(px+20,py+26,5,5);ctx.fillStyle='#211b1c';ctx.fillRect(px+13,py+9,2,2);ctx.fillRect(px+19,py+9,2,2);
    ctx.strokeStyle='#d6b77d';ctx.strokeRect(px+5,py+4,22,29);
  }
  function update(){document.getElementById('hpBar').style.width=(player.hp/150*100)+'%';document.getElementById('manaBar').style.width=(player.mana/80*100)+'%';document.getElementById('hpText').textContent=player.hp+' / 150 HP';document.getElementById('manaText').textContent=player.mana+' / 80 MP';document.getElementById('level').textContent='Nível '+player.level;draw()}
  function move(dx,dy){const nx=player.x+dx,ny=player.y+dy;if(nx<1||nx>C-2||ny<1||ny>R-2)return;if(trees.some(([x,y])=>x===nx&&y===ny))return;player.x=nx;player.y=ny;update()}
  function attack(){const m=monsters.find(m=>m.alive&&Math.abs(m.x-player.x)+Math.abs(m.y-player.y)<=1);if(!m){log('Nenhum monstro ao alcance. Aproxime-se de um inimigo.');return}m.hp-=25;log('Você atingiu '+m.name+'!');if(m.hp<=0){m.alive=false;player.xp+=20;log(m.name+' derrotado. +20 XP e algum ouro.');if(player.xp>=100){player.level++;player.xp=0;log('Você avançou para o nível '+player.level+'!')}}else log(m.name+' ainda tem '+m.hp+' HP.');update()}
  document.querySelectorAll('[data-move]').forEach(b=>{const dirs={up:[0,-1],down:[0,1],left:[-1,0],right:[1,0]};b.addEventListener('click',()=>move(...dirs[b.dataset.move]))});
  document.getElementById('attack').addEventListener('click',attack);
  canvas.addEventListener('click',e=>{const r=canvas.getBoundingClientRect(),x=Math.floor((e.clientX-r.left)/r.width*C),y=Math.floor((e.clientY-r.top)/r.height*R);const dx=Math.sign(x-player.x),dy=Math.sign(y-player.y);if(Math.abs(x-player.x)>Math.abs(y-player.y))move(dx,0);else move(0,dy)});
  window.addEventListener('keydown',e=>{const d={ArrowUp:[0,-1],w:[0,-1],ArrowDown:[0,1],s:[0,1],ArrowLeft:[-1,0],a:[-1,0],ArrowRight:[1,0],d:[1,0]};if(d[e.key]){e.preventDefault();move(...d[e.key])}if(e.key===' '||e.key==='1')attack()});
  document.getElementById('enterWorld').addEventListener('click',()=>{const name=document.getElementById('characterName').value.trim().slice(0,18)||'Aventureiro';const vocation=document.getElementById('vocationSelect').value;document.getElementById('playerName').textContent=name;document.querySelector('.vocation').textContent=vocation;document.getElementById('setupScreen').hidden=true;log(name+' entrou na Vila do Crepúsculo como '+vocation+'.');});
  update();
})();