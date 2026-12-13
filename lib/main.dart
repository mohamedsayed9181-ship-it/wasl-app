<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>واصل - WASL</title>
<style>
*{box-sizing:border-box;font-family:'Segoe UI',Tahoma,sans-serif;margin:0;padding:0}
body{background:#f2f6fb;color:#0a2a4a}
header{background:#0a2a4a;color:#fff;padding:14px 16px;display:flex;justify-content:space-between;align-items:center;position:sticky;top:0;z-index:10}
.logo{font-weight:900;font-size:24px;cursor:pointer;user-select:none}.logo span{color:#00c2ff}
.hero{background:linear-gradient(180deg,#0a2a4a 0%,#123f6b 60%,#1a5a8a 100%);color:#fff;padding:26px 16px 30px;text-align:center;border-radius:0 0 28px 28px}
.hero h1{font-size:30px;line-height:1.3}.hero h1 b{color:#ffcc00}
.hero p{opacity:.9;margin:10px 0 18px;font-size:14px}
.heroBtns{display:flex;gap:10px;justify-content:center}
.btnGreen{background:#00b894;color:#fff;border:0;padding:13px 18px;border-radius:14px;font-weight:800;cursor:pointer;flex:1}
.btnWhite{background:#fff;color:#0a2a4a;border:0;padding:13px 18px;border-radius:14px;font-weight:800;cursor:pointer;flex:1}
.section{padding:16px}
.secTitle{font-size:19px;font-weight:900;margin-bottom:12px}
.services{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}
.srv{background:#fff;border-radius:16px;padding:14px 6px;text-align:center;cursor:pointer;box-shadow:0 2px 8px #0001}
.srv div{font-size:26px}.srv b{font-size:12px;display:block;margin-top:6px}
.searchBox{background:#fff;padding:14px;border-radius:18px;box-shadow:0 2px 10px #0001;margin-top:14px}
.searchBox input,.searchBox select{width:100%;padding:12px;border:1px solid #ddd;border-radius:12px;margin-bottom:10px;font-size:15px}
.searchBtn{width:100%;background:#0a2a4a;color:#fff;border:0;padding:13px;border-radius:12px;font-weight:800;cursor:pointer}
.cards{display:grid;gap:14px;margin-top:14px}
.card{background:#fff;border-radius:20px;box-shadow:0 3px 12px #0001;display:flex;padding:12px;gap:12px;position:relative}
.card img{width:82px;height:82px;object-fit:cover;border-radius:50%;border:3px solid #eee}
.dot{position:absolute;right:78px;top:78px;width:16px;height:16px;border-radius:50%;border:2px solid #fff}
.online{background:#00d26a}.offline{background:#999}
.card h3{font-size:17px}.card p{font-size:13px;color:#666;margin:3px 0}
.badge{background:#fff3cd;padding:3px 8px;border-radius:10px;font-size:12px;font-weight:700}
.cardBtns{display:flex;gap:6px;margin-top:8px;flex-wrap:wrap}
.cardBtns button,.cardBtns a{padding:8px 11px;border-radius:10px;border:0;font-weight:700;cursor:pointer;font-size:13px;text-decoration:none;text-align:center}
.wa{background:#25D366;color:#fff}.call{background:#0a2a4a;color:#fff}.order{background:#ffcc00;color:#000}.del{background:#ffdddd;color:#c00}.block{background:#eee}
.modal{position:fixed;inset:0;background:#0008;display:none;align-items:center;justify-content:center;z-index:99;padding:14px}
.modal.open{display:flex}.modalBox{background:#fff;width:100%;max-width:480px;max-height:92vh;overflow:auto;border-radius:22px;padding:18px}
.modalBox h2{margin-bottom:12px}.modalBox label{font-size:13px;font-weight:700;display:block;margin:10px 0 4px}
.modalBox input,.modalBox select,.modalBox textarea{width:100%;padding:11px;border:1px solid #ddd;border-radius:11px}
.modalBox button{width:100%;padding:12px;border:0;border-radius:12px;font-weight:800;cursor:pointer;margin-top:10px}
.primary{background:#0a2a4a;color:#fff}.closeBtn{background:#eee}
.toggle{display:flex;gap:8px}.toggle button{flex:1}.toggle .on{background:#00d26a;color:#fff}.toggle .off{background:#ddd}
.ownerId{width:100%;border-radius:12px;margin-top:8px}
.tabs{display:flex;gap:8px;margin-bottom:12px}.tabs button{flex:1;padding:10px;border-radius:12px;border:1px solid #ddd;background:#fff;font-weight:700;cursor:pointer}.tabs button.active{background:#0a2a4a;color:#fff}
.bottomNav{position:fixed;bottom:0;right:0;left:0;background:#fff;display:flex;justify-content:space-around;padding:10px;border-top:1px solid #eee;z-index:10}
.bottomNav button{border:0;background:none;font-size:13px;font-weight:700;cursor:pointer;color:#0a2a4a}
.empty{text-align:center;color:#888;padding:30px}
</style>
</head>
<body>
<header>
<div class="logo" onclick="secretClick()">WAS<span>L</span> 🏠<br><small style="font-size:10px;letter-spacing:2px">واصل</small></div>
<div style="font-size:12px;opacity:.8">كل خدمات بيتك</div>
</header>
<div class="hero">
<h1>كل خدمات بيتك<br><b>في مكان واحد</b></h1>
<p>اطلب صنايعي موثوق في منطقتك، و شوف تقييمه قبل ما تكلمه</p>
<div class="heroBtns">
<button class="btnGreen" onclick="scrollToSearch()">اطلب خدمة 🛠️</button>
<button class="btnWhite" onclick="openRegister()">انضم كمقدم خدمة +</button>
</div>
</div>
<div class="section">
<div class="secTitle">اكتشف الخدمات</div>
<div class="services" id="services"></div>
<div class="searchBox" id="searchBox">
<div style="font-weight:900;margin-bottom:10px">ابحث عن صنايعي في منطقتك</div>
<select id="filterJob"><option value="">كل المهن</option></select>
<input id="filterArea" placeholder="اكتب منطقتك .. مثال: فيصل ، الهرم ، صفط اللبن">
<button class="searchBtn" onclick="render()">🔍 ابحث في منطقتك</button>
</div>
<div id="workersList" class="cards"></div>
</div>
<div style="height:70px"></div>
<div class="bottomNav">
<button onclick="window.scrollTo({top:0,behavior:'smooth'})">🏠 الرئيسية</button>
<button onclick="scrollToSearch()">🔍 البحث</button>
<button onclick="openRegister()">➕ انضم</button>
<button onclick="openMyStatus()">🟢 حالتي</button>
<button onclick="openMyOrders()">📋 طلباتي</button>
</div>

<div class="modal" id="regModal"><div class="modalBox">
<h2>انضم لواصل</h2>
<div class="tabs"><button id="tabW" class="active" onclick="setType('worker')">انا صنايعي</button><button id="tabC" onclick="setType('client')">انا عميل</button></div>
<label>الاسم بالكامل</label><input id="rName" placeholder="مثال: احمد محمد">
<label>رقم الموبايل - ده رقم التواصل فون و واتساب</label><input id="rPhone" placeholder="01xxxxxxxxx">
<label>العنوان بالتفصيل</label><input id="rAddress" placeholder="المحافظة - المنطقة - الشارع - رقم العمارة - الدور">
<div id="workerFields">
<label>المهنة</label><select id="rJob"><option>سباك</option><option>كهربائي</option><option>نجار</option><option>نقاش</option><option>فني تكييف</option><option>فني دش و سات</option><option>حداد</option><option>مبيض محارة</option><option>سيراميك</option><option>اخرى</option></select>
<label>المنطقة اللي بتشتغل فيها</label><input id="rArea" placeholder="مثال: فيصل - الهرم - صفط اللبن">
<label>حالتك دلوقتي</label><div class="toggle"><button id="btnOnline" class="on" onclick="setOnline(true)">🟢 متاح</button><button id="btnOffline" onclick="setOnline(false)">⚪ مش متاح</button></div>
<label>صورتك الشخصية</label><input type="file" id="rPhoto" accept="image/*">
<label>صورة البطاقة (لصاحب المشروع بس)</label><input type="file" id="rId" accept="image/*">
</div>
<div id="clientFields" style="display:none"><p style="font-size:13px;color:#666">بياناتك هتتحفظ و مش هتكتبها كل مرة.</p></div>
<button class="primary" onclick="saveUser()">سجل دلوقتي ✅</button>
<button class="closeBtn" onclick="closeModal('regModal')">الغاء</button>
</div></div>

<div class="modal" id="orderModal"><div class="modalBox">
<h2 id="orderTitle">اطلب صنايعي</h2>
<label>اسمك</label><input id="oName" placeholder="اسمك">
<label>رقمك</label><input id="oPhone" placeholder="01xxxxxxxxx">
<label>عنوانك بالتفصيل</label><input id="oAddress" placeholder="المنطقة - الشارع - العمارة - الدور">
<label>ايه المشكلة؟</label><textarea id="oDesc" rows="3" placeholder="مثال: الحنفية بتسرب"></textarea>
<button class="primary" onclick="sendOrder()">ابعت الطلب على واتساب ✅</button>
<button onclick="callWorker()" style="background:#0a2a4a;color:#fff">📞 اتصل بالصنايعي بدل الواتساب</button>
<p id="workerPhoneShow" style="text-align:center;font-weight:800;margin-top:10px"></p>
<button class="closeBtn" onclick="closeModal('orderModal')">الغاء</button>
</div></div>

<div class="modal" id="statusModal"><div class="modalBox">
<h2>غير حالتك</h2>
<label>رقم موبايلك اللي سجلت بيه</label><input id="myPhone" placeholder="01xxxxxxxxx">
<div class="toggle"><button id="myOn" class="on" onclick="setMyStatus(true)">🟢 متاح - اونلاين</button><button id="myOff" onclick="setMyStatus(false)">⚪ مش متاح - اوفلاين</button></div>
<p style="font-size:12px;color:#888;margin-top:10px">لما تبقى اوفلاين محدش هيعرف يطلبك.</p>
<button class="closeBtn" onclick="closeModal('statusModal')">اقفل</button>
</div></div>

<div class="modal" id="myOrdersModal"><div class="modalBox">
<h2>طلباتي 📋</h2>
<div id="myOrdersList"></div>
<button class="closeBtn" onclick="closeModal('myOrdersModal')">اقفل</button>
</div></div>

<div class="modal" id="ownerModal"><div class="modalBox">
<h2>لوحة صاحب المشروع 🔒</h2>
<p id="ownerStats" style="font-size:13px;color:#666"></p>
<h3 style="margin:12px 0 8px">الطلبات</h3><div id="ownerOrders"></div>
<h3 style="margin:12px 0 8px">الصنايعية</h3><div id="ownerList"></div>
<button class="closeBtn" onclick="closeModal('ownerModal')">اقفل</button>
</div></div>

<script>
let users = JSON.parse(localStorage.getItem('wasl_users')||'[]');
let orders = JSON.parse(localStorage.getItem('wasl_orders')||'[]');
let userType='worker'; let isOnline=true;
let jobs=['سباك','كهربائي','نجار','نقاش','فني تكييف','فني دش و سات','حداد','مبيض محارة'];
let icons={'سباك':'🔧','كهربائي':'⚡','نجار':'🪚','نقاش':'🎨','فني تكييف':'❄️','فني دش و سات':'📡','حداد':'🔨','مبيض محارة':'🧱'};
function save(){localStorage.setItem('wasl_users',JSON.stringify(users)); localStorage.setItem('wasl_orders',JSON.stringify(orders))}
function fileToBase64(f){return new Promise(res=>{if(!f) return res(''); let r=new FileReader(); r.onload=()=>res(r.result); r.readAsDataURL(f)})}
function setType(t){userType=t; document.getElementById('tabW').classList.toggle('active',t=='worker'); document.getElementById('tabC').classList.toggle('active',t=='client'); document.getElementById('workerFields').style.display=t=='worker'?'block':'none'; document.getElementById('clientFields').style.display=t=='client'?'block':'none'}
function setOnline(v){isOnline=v; document.getElementById('btnOnline').className=v?'on':''; document.getElementById('btnOffline').className=!v?'off':''}
function openRegister(){document.getElementById('regModal').classList.add('open')}
function closeModal(id){document.getElementById(id).classList.remove('open')}
function scrollToSearch(){document.getElementById('searchBox').scrollIntoView({behavior:'smooth'})}
async function saveUser(){
let name=document.getElementById('rName').value.trim(), phone=document.getElementById('rPhone').value.trim(), address=document.getElementById('rAddress').value.trim();
if(!name||!phone||!address){alert('كمل الاسم و الرقم و العنوان');return}
let photo=await fileToBase64(document.getElementById('rPhoto').files[0]);
let idImg=''; let job='', area='';
if(userType=='worker'){
 job=document.getElementById('rJob').value; area=document.getElementById('rArea').value.trim();
 if(!area){alert('اكتب المنطقة');return}
 idImg=await fileToBase64(document.getElementById('rId').files[0]);
 if(!idImg){alert('صورة البطاقة مهمة');return}
}
users.push({id:Date.now(),type:userType,name,phone,address,job,area,photo:photo||'https://via.placeholder.com/150',idImg,online:userType=='worker'?isOnline:true,rating:5,ratings:0,blocked:false});
if(userType=='client'){ localStorage.setItem('wasl_current_client', JSON.stringify({name,phone,address})); }
save(); closeModal('regModal'); render(); alert('تم التسجيل بنجاح ✅'); document.getElementById('rName').value=''; document.getElementById('rPhone').value=''; document.getElementById('rAddress').value=''; document.getElementById('rArea').value='';
}
function renderServices(){
let h=''; jobs.forEach(j=>{h+=`<div class="srv" onclick="pickJob('${j}')"><div>${icons[j]||'🛠️'}</div><b>${j}</b></div>`}); document.getElementById('services').innerHTML=h;
let fj=document.getElementById('filterJob'); fj.innerHTML='<option value="">كل المهن</option>'+jobs.map(j=>`<option>${j}</option>`).join('');
}
function pickJob(j){document.getElementById('filterJob').value=j; render(); scrollToSearch()}
function toggleOnline(id){let u=users.find(x=>x.id==id); u.online=!u.online; save(); render()}
function rate(id){let s=prompt('قيم الصنايعي من 1 ل 5'); s=parseInt(s); if(s>=1&&s<=5){let u=users.find(x=>x.id==id); u.rating=((u.rating*u.ratings)+s)/(u.ratings+1); u.ratings++; save(); render()}}
function blockUser(id){if(confirm('هتعمل بلوك؟')){users.find(x=>x.id==id).blocked=true; save(); render()}}
function delUser(id){if(confirm('هتمسح نهائيا؟')){users=users.filter(x=>x.id!=id); save(); render()}}
function showAllAreas(){document.getElementById('filterArea').value=''; render()}
function render(){
let fj=document.getElementById('filterJob').value, fa=document.getElementById('filterArea').value.trim();
let list=users.filter(u=>u.type=='worker'&&!u.blocked);
if(fj) list=list.filter(u=>u.job==fj);
if(fa){
  list=list.filter(u=>u.area.includes(fa)||fa.includes(u.area));
  if(list.length==0){
    document.getElementById('workersList').innerHTML=`<div class="empty"><div style="font-size:40px">😔</div><h3 style="margin:10px 0">مفيش صنايعي في منطقة ${fa}</h3><p>تحب نجيبلك صنايعي من اي منطقة تانية؟</p><button onclick="showAllAreas()" style="background:#0a2a4a;color:#fff;border:0;padding:12px 20px;border-radius:12px;font-weight:800;margin-top:12px;cursor:pointer">اعرض كل المناطق</button></div>`;
    return;
  }
}
list.sort((a,b)=>(b.online-a.online));
let el=document.getElementById('workersList');
if(!list.length){el.innerHTML='<div class="empty">لسه مفيش صنايعية هنا<br>سجل كصنايعي و كن اول واحد في منطقتك</div>';return}
el.innerHTML=list.map(u=>`<div class="card"><div style="position:relative"><img src="${u.photo}"><span class="dot ${u.online?'online':'offline'}"></span></div><div style="flex:1"><h3>${u.name} ${u.online?'🟢 متاح':'⚪ مش متاح'}</h3><p>${icons[u.job]||'🛠️'} ${u.job} | 📍 ${u.area}</p><p>🏠 ${u.address}</p><p>📞 ${u.phone}</p><p><span class="badge">⭐ ${u.rating.toFixed(1)} (${u.ratings} تقييم)</span></p><div class="cardBtns">${u.online?`<a class="wa" target="_blank" href="https://wa.me/2${u.phone}">واتساب</a><a class="call" href="tel:${u.phone}">📞 اتصال</a><button class="order" onclick="openOrder(${u.id})">اطلب دلوقتي</button>`:`<button disabled style="background:#ddd">مش متاح دلوقتي</button>`}<button onclick="rate(${u.id})">⭐ قيم</button></div></div></div>`).join('');
}
let currentOrderId=null;
function openOrder(id){
  currentOrderId=id;
  let u=users.find(x=>x.id==id);
  document.getElementById('orderTitle').innerText='اطلب '+u.name+' - '+u.job;
  let saved = JSON.parse(localStorage.getItem('wasl_current_client')||'null');
  if(saved){ document.getElementById('oName').value=saved.name; document.getElementById('oPhone').value=saved.phone; document.getElementById('oAddress').value=saved.address; }
  document.getElementById('workerPhoneShow').innerText='رقم الصنايعي: '+u.phone;
  document.getElementById('orderModal').classList.add('open');
}
function sendOrder(){
  let u=users.find(x=>x.id==currentOrderId);
  let name=document.getElementById('oName').value.trim();
  let phone=document.getElementById('oPhone').value.trim();
  let address=document.getElementById('oAddress').value.trim();
  let desc=document.getElementById('oDesc').value.trim();
  if(!name||!phone||!address){alert('كمل اسمك و رقمك و عنوانك');return}
  localStorage.setItem('wasl_current_client', JSON.stringify({name,phone,address}));
  orders.unshift({id:Date.now(),workerName:u.name,workerPhone:u.phone,job:u.job,clientName:name,clientPhone:phone,address,desc,date:new Date().toLocaleString('ar-EG')});
  save();
  let msg=`اهلا ${u.name}، انا ${name} من تطبيق واصل.%0Aعايز ${u.job}.%0A📍 العنوان: ${address}%0A📝 المشكلة: ${desc}%0A📞 رقمي: ${phone}`;
  window.open(`https://wa.me/2${u.phone}?text=${msg}`,'_blank');
  closeModal('orderModal');
}
function callWorker(){ let u=users.find(x=>x.id==currentOrderId); window.location.href='tel:'+u.phone; }
function openMyStatus(){ document.getElementById('statusModal').classList.add('open'); }
function setMyStatus(v){
  let phone=document.getElementById('myPhone').value.trim();
  if(!phone){alert('اكتب رقمك الاول');return}
  let u=users.find(x=>x.phone==phone && x.type=='worker');
  if(!u){alert('الرقم ده مش متسجل كصنايعي');return}
  u.online=v; save(); render();
  alert(v?'بقيت متاح دلوقتي 🟢':'بقيت مش متاح ⚪');
  closeModal('statusModal');
}
function openMyOrders(){
  let saved = JSON.parse(localStorage.getItem('wasl_current_client')||'null');
  let my = saved ? orders.filter(o=>o.clientPhone==saved.phone) : [];
  document.getElementById('myOrdersList').innerHTML = my.length ? my.map(o=>`<div class="card" style="display:block"><b>${o.job} - ${o.workerName}</b><p>📞 ${o.workerPhone}</p><p>📍 ${o.address}</p><p>📝 ${o.desc||''}</p><p style="font-size:12px;color:#888">${o.date}</p></div>`).join('') : '<p>لسه مطلبتش حاجة</p>';
  document.getElementById('myOrdersModal').classList.add('open');
}
function openOwner(){
let list=users.filter(u=>u.type=='worker');
document.getElementById('ownerStats').innerText=`عدد الصنايعية: ${list.length} | العملاء: ${users.filter(u=>u.type=='client').length} | الطلبات: ${orders.length}`;
document.getElementById('ownerOrders').innerHTML = orders.length ? orders.map(o=>`<div style="background:#f7f7f7;padding:10px;border-radius:12px;margin-bottom:8px;font-size:13px"><b>${o.clientName} طلب ${o.job} من ${o.workerName}</b><br>📍 ${o.address}<br>📞 عميل: ${o.clientPhone} | صنايعي: ${o.workerPhone}<br>📝 ${o.desc||''}<br><span style="color:#888">${o.date}</span></div>`).join('') : '<p>لسه مفيش طلبات</p>';
document.getElementById('ownerList').innerHTML=list.map(u=>`<div class="card"><img src="${u.photo}" style="width:60px;height:60px"><div style="flex:1"><h3>${u.name} - ${u.job}</h3><p>📍 ${u.area} | 📞 ${u.phone}</p><p>🏠 ${u.address}</p><p>${u.online?'🟢 اونلاين':'⚪ اوفلاين'} | ⭐ ${u.rating.toFixed(1)}</p>${u.idImg?`<img class="ownerId" src="${u.idImg}">`:''}<div class="cardBtns"><button onclick="toggleOnline(${u.id})">${u.online?'خليه اوفلاين':'خليه اونلاين'}</button><button class="block" onclick="blockUser(${u.id})">بلوك</button><button class="del" onclick="delUser(${u.id})">مسح</button></div></div></div>`).join('')||'<p>لسه مفيش صنايعية</p>';
document.getElementById('ownerModal').classList.add('open');
}
let clicks=0;
function secretClick(){
  clicks++;
  if(clicks>=5){ clicks=0; let pass=prompt('اكتب كلمة سر صاحب المشروع'); if(pass=='wasl123'){ openOwner(); } else { alert('كلمة السر غلط'); } }
  setTimeout(()=>{clicks=0},2000);
}
renderServices(); render();
</script>
</body>
</html>
