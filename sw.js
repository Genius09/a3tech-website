/* AAA TECH service worker — app-shell cache only.
   Prices, update feed and APIs are network-only: never cached. */
var CACHE='a3-shell-v100';
var SHELL=['./','./index.html','./manifest.webmanifest','./icon-192.svg','./icon-512.svg','./apple-touch-icon.svg','./assets/ads.json','./privacy-policy.html'];
self.addEventListener('install',function(e){
  e.waitUntil(caches.open(CACHE).then(function(c){return c.addAll(SHELL);}).then(function(){return self.skipWaiting();}));
});
self.addEventListener('activate',function(e){
  e.waitUntil(caches.keys().then(function(keys){
    return Promise.all(keys.map(function(k){return k===CACHE?null:caches.delete(k);}));
  }).then(function(){return self.clients.claim();}));
});
self.addEventListener('fetch',function(e){
  var req=e.request;
  if(req.method!=='GET')return;
  var url=new URL(req.url);
  /* Network-only: cross-origin (update feed, Apps Script prices/trial/visitor,
     Drive APKs, fonts) so prices/feed are never stale or cached. */
  if(url.origin!==self.location.origin)return;
  if(url.pathname.indexOf('/downloads/')!==-1)return; /* APK downloads: network only */
  if(req.mode==='navigate'){
    e.respondWith(fetch(req).then(function(res){
      var copy=res.clone();
      caches.open(CACHE).then(function(c){c.put('./index.html',copy);});
      return res;
    }).catch(function(){return caches.match('./index.html');}));
    return;
  }
  /* IC data: network-first so a stale/interrupted cached copy can
     never stick; fall back to cache only when truly offline. */
  if(url.pathname.indexOf('/assets/ic-data.js')!==-1){
    e.respondWith(fetch(req).then(function(res){
      if(res&&res.ok){var copy=res.clone();caches.open(CACHE).then(function(c){c.put(req,copy);});}
      return res;
    }).catch(function(){return caches.match(req,{ignoreSearch:true});}));
    return;
  }
  e.respondWith(caches.match(req).then(function(hit){
    var net=fetch(req).then(function(res){
      if(res&&res.ok){var copy=res.clone();caches.open(CACHE).then(function(c){c.put(req,copy);});}
      return res;
    }).catch(function(){return hit;});
    return hit||net;
  }));
});
