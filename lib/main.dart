<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{background:#000;color:#fff;font-family:Arial;overflow:hidden}
.top{position:fixed;top:15px;width:100%;text-align:center;z-index:10;font-weight:bold}
.top span{margin:0 15px;opacity:.6}.top span.active{opacity:1;border-bottom:2px solid #fff;padding-bottom:3px}
.video{height:100vh;width:100%;position:relative;display:none}
.video.active{display:block}
video{width:100%;height:100%;object-fit:cover}
.right{position:absolute;right:12px;bottom:110px;display:flex;flex-direction:column;gap:18px;align-items:center;z-index:5}
.right div{text-align:center;font-size:12px;font-weight:bold}
.icon{font-size:32px}
.avatar{width:50px;height:50px;border-radius:50%;background:#555;display:flex;align-items:center;justify-content:center;font-size:24px;border:2px solid #fff;position:relative}
.plus{position:absolute;bottom:-8px;left:50%;transform:translateX(-50%);background:#fe2c55;width:20px;height:20px;border-radius:50%;font-size:14px}
.bottom-info{position:absolute;left:12px;bottom:100px;right:80px;z-index:5}
.bottom-info b{font-size:17px}
.bottom-info p{margin:6px 0}
.bottom-nav{position:fixed;bottom:0;width:100%;background:#000;display:flex;justify-content:space-around;padding:10px 0;border-top:1px solid #333;z-index:10}
.add{background:#fff;color:#000;padding:2px 12px;border-radius:8px;font-weight:bold;font-size:20px}
.heart{position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);font-size:100px;display:none;z-index:6}
</style>
</head>
<body>
<div class="top"><span>Following</span><span class="active">For You</span> 🔍</div>

<div class="video active" onclick="playPause(0)">
<video src="https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4" loop autoplay muted playsinline></video>
<div class="heart" id="h0">❤️</div>
<div class="bottom-info"><b>@pagi_tz</b><p>Mwanza 🔥 #fyp #tanzania</p><p>🎵 Original sound - @pagi_tz</p></div>
<div class="right"><div><div class="avatar">👤<div class="plus">+</div></div></div><div><div class="icon" onclick="like(this)">❤️</div><span>12.5K</span></div><div><div class="icon">💬</div><span>342</span></div><div><div class="icon">↗️</div><span>1.2K</span></div></div>
</div>

<div class="video" onclick="playPause(1)">
<video src="https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4" loop muted playsinline></video>
<div class="heart" id="h1">❤️</div>
<div class="bottom-info"><b>@neema</b><p>Dance challenge 💃 #viral</p><p>🎵 Original sound - @neema</p></div>
<div class="right"><div><div class="avatar">👤<div class="plus">+</div></div
