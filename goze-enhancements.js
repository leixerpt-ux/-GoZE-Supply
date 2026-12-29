/* GoZE visual experience layer. Keeps the existing goze_supply_v1 data model intact. */
(()=>{
 const splash=document.getElementById('gozeSplash');
 const hideSplash=()=>{if(splash){splash.classList.add('is-leaving');setTimeout(()=>splash.remove(),550)}};
 window.addEventListener('load',()=>setTimeout(hideSplash,1150));setTimeout(hideSplash,3500);
 const dict={en:{workspace:'MY WORKSPACE',workspaceNav:'WORKSPACE',home:'Overview',customers:'Customers',products:'Products & stock',suppliers:'Suppliers',quotes:'Quotes',orders:'Orders & sales',delivery:'Delivery',insights:'INSIGHTS & TOOLS',analytics:'Analytics',calendar:'Business calendar',connections:'Connections',setup:'Setup assistant',settings:'Settings',saved:'All changes saved'},es:{workspace:'MI ESPACIO',workspaceNav:'ESPACIO DE TRABAJO',home:'Resumen',customers:'Clientes',products:'Productos e inventario',suppliers:'Proveedores',quotes:'Cotizaciones',orders:'Pedidos y ventas',delivery:'Entregas',insights:'ANÁLISIS Y HERRAMIENTAS',analytics:'Analítica',calendar:'Calendario',connections:'Conexiones',setup:'Asistente de configuración',settings:'Configuración',saved:'Todos los cambios guardados'}};
 const picker=document.getElementById('gozeLanguage');let lang=localStorage.getItem('goze_ui_language')||'en';picker.value=lang;
 function translate(){document.documentElement.lang=lang;document.querySelectorAll('[data-i18n]').forEach(el=>{let k=el.dataset.i18n;if(dict[lang][k])el.textContent=dict[lang][k]});}
 picker.addEventListener('change',()=>{lang=picker.value;localStorage.setItem('goze_ui_language',lang);translate();});translate();
 document.addEventListener('click',e=>{if(e.target.closest('.nav-item[data-page]')&&innerWidth<=760)document.getElementById('sidebar').classList.remove('open');if(e.target===document.getElementById('modalBackdrop'))document.getElementById('modalBackdrop').classList.remove('show')});
})();
