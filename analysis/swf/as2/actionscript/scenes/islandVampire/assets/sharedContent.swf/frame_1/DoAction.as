function equipCrossbow()
{
   createEmptyMovieClip("handControl",getNextHighestDepth());
   handControl.onEnterFrame = moveCharHand;
}
function removeCrossbow()
{
   _root.pauseGame();
   char.loadingFinished = false;
   char._xscale = char.charScale;
   char.avatar.savePartsToSO();
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf",char);
   this.createEmptyMovieClip("loadCheck",getNextHighestDepth());
   loadCheck.onEnterFrame = function()
   {
      if(char.loadingFinished)
      {
         delete this.onEnterFrame;
         char.createBackPlayer();
         char.avatar.nextFrame();
         char.nextFrame();
         _root.unPauseGame();
         this.removeMovieClip();
      }
   };
}
function moveCharHand()
{
   this.dx = char.avatar.arm1._xmouse;
   if(this.dx > 0)
   {
      char.avatar.item.active_obj._rotation = -110;
   }
   else
   {
      char.avatar.item.active_obj._rotation = -80;
   }
   this.dy = char.avatar.arm1._ymouse;
   this.radians = Math.atan2(this.dy,this.dx);
   char.avatar.hand1._x = char.avatar.arm1._x + 50 * Math.cos(this.radians);
   char.avatar.hand1._y = char.avatar.arm1._y + 50 * Math.sin(this.radians);
   if(char.avatar.itemFrame != "VCcrossbow")
   {
      delete this.onEnterFrame;
      removeCrossbow();
   }
}
function moveNPCHand($npc, $target)
{
   this.dx = $target._x - $npc._x;
   this.dx *= $npc._xscale / 100;
   if(this.dx > 0)
   {
      $npc.avatar.item.active_obj._rotation = -110;
   }
   else
   {
      $npc.avatar.item.active_obj._rotation = -80;
   }
   this.dy = $target._y - $npc._y;
   this.radians = Math.atan2(this.dy,this.dx);
   $npc.avatar.hand1._x = $npc.avatar.arm1._x + 50 * Math.cos(this.radians);
   $npc.avatar.hand1._y = $npc.avatar.arm1._y + 50 * Math.sin(this.radians);
}
function npcFireCrossbow($npc, $target)
{
   var _loc9_ = $target._x - ($npc._x + random(10) - 5);
   var _loc7_ = $target._y - ($npc._y + random(10) - 5) + 60;
   var _loc3_ = _loc9_ * _loc9_ + _loc7_ * _loc7_;
   var _loc11_ = 0.5625;
   var _loc8_ = -1.5 * _loc7_ - VMAX * VMAX;
   var _loc6_ = _loc8_ * _loc8_ - 4 * _loc11_ * _loc3_;
   if(_loc6_ < 0)
   {
      _loc3_ = Math.sqrt(_loc3_);
      makeBolt(npc,VMAX * _loc9_ / _loc3_,VMAX * _loc7_ / _loc3_);
      _root.trc("DETER");
      return undefined;
   }
   _loc6_ = Math.sqrt(_loc6_);
   var _loc2_ = (- _loc8_ - _loc6_) / (2 * _loc11_);
   if(_loc2_ < 0)
   {
      _loc2_ = (- _loc8_ + _loc6_) / -0.75;
      if(_loc2_ < 0)
      {
         _loc2_ = 1;
      }
   }
   _loc2_ = Math.sqrt(_loc2_);
   var _loc5_ = _loc9_ / _loc2_;
   var _loc4_ = (_loc7_ - 0.75 * _loc2_ * _loc2_) / _loc2_;
   var _loc10_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
   _loc5_ = VMAX * _loc5_ / _loc10_;
   _loc4_ = VMAX * _loc4_ / _loc10_;
   makeBolt($npc,_loc5_,_loc4_);
}
function makeBolt(src, vx, vy)
{
   var _loc1_ = attachMovie("ArrowBolt","bolt" + boltDepth,++boltDepth);
   _loc1_.radius = _loc1_._width / 2 - 10;
   _loc1_.radians = Math.atan2(vy,vx);
   _loc1_._rotation = 180 * _loc1_.radians / 3.141592653589793;
   _loc1_._x = src._x;
   _loc1_._y = src._y - 50;
   _loc1_.vx = vx;
   _loc1_.vy = vy;
   _loc1_.onEnterFrame = moveBolt;
}
function fireCrossbow()
{
   if(char._visible && shotSyringe != true)
   {
      boltDepth++;
      if(_root.camera.scene.equipSyringe == true)
      {
         bolt = attachMovie("SyringeBolt","bolt" + boltDepth,boltDepth);
         bolt.syringe = true;
      }
      else
      {
         bolt = attachMovie("ArrowBolt","bolt" + boltDepth,boltDepth);
      }
      bolt._x = char._x;
      bolt._y = char._y - 50;
      bolt.radius = bolt._width / 2 - 10;
      bolt.dx = _xmouse - bolt._x;
      bolt.dy = _ymouse - bolt._y;
      bolt.radians = Math.atan2(bolt.dy,bolt.dx);
      bolt._rotation = 180 * bolt.radians / 3.141592653589793;
      bolt.vx = boltV * Math.cos(bolt.radians);
      bolt.vy = boltV * Math.sin(bolt.radians);
      bolt.onEnterFrame = moveBolt;
      if(!_root.takeClick._visible)
      {
         if(!_root.camera.scene.equipSyringe)
         {
            _root.takeClick._visible = true;
         }
         scene.panChar = bolt;
      }
   }
}
function moveBolt()
{
   this.vy += boltGravity;
   this._x += this.vx;
   this._y += this.vy;
   this.radians = Math.atan2(this.vy,this.vx);
   this._rotation = 180 * this.radians / 3.141592653589793;
   if(this._y > scene.downLimit + 100)
   {
      if(scene.panChar == this && boltFollowCam == true)
      {
         _root.takeClick._visible = false;
         scene.panChar = char;
      }
      this.removeMovieClip();
   }
   for(var _loc3_ in scene)
   {
      hitClip = scene[_loc3_];
      if(hitClip.doArrows || hitClip.id == "hit" && !hitClip.noArrows && (hitClip.funcName == "wallHit" || hitClip.funcName == "ceilingHit"))
      {
         this.hitX = this._x + _root.camera._x + _root._x;
         this.hitY = this._y + _root.camera._y + _root._y;
         if(hitClip.hitTest(this.hitX,this.hitY,true))
         {
            if(hitClip.blockArrows || hitClip.funcName == "ceilingHit")
            {
               dropBolt(this);
               this.blocked = true;
            }
            else
            {
               this.wait = 0;
               this.tr = this._rotation;
               this.onEnterFrame = waitForBoltDrop;
               this.twang.nextFrame();
               twangBolt(this.twang);
               addBoltPlatform(this);
            }
         }
      }
   }
   if(_root.camera.scene.equipSyringe == true)
   {
      if(_root.camera.scene.bat.hitTest(this._x + _root.camera._x + _root._x,this._y + _root.camera._y + _root._y,true))
      {
         trace("HIT THE BAT!");
         this.removeMovieClip();
         _root.camera.scene.FinalSequence();
      }
   }
   else if(_root.camera.scene.day2content.charBat.hitTest(this))
   {
      this.removeMovieClip();
      _root.camera.scene.day2content.HitCharBat();
   }
}
function waitForBoltDrop()
{
   this.wait++;
   if(this.wait > 450)
   {
      dropBolt(this);
   }
   this._rotation += (this.tr - this._rotation) / 4;
}
function addBoltPlatform(boltClip)
{
   if(boltClip.tr > boltMaxAngle && boltClip.tr < 90)
   {
      boltClip.tr = boltMaxAngle;
   }
   else if(boltClip.tr < - boltMaxAngle && boltClip.tr > -90)
   {
      boltClip.tr = - boltMaxAngle;
   }
   else if(boltClip.tr > -180 + boltMaxAngle && boltClip.tr < -90)
   {
      boltClip.tr = -180 + boltMaxAngle;
   }
   else if(boltClip.tr < 180 - boltMaxAngle && boltClip.tr > 90)
   {
      boltClip.tr = 180 - boltMaxAngle;
   }
   boltPlatform = scene.attachMovie("PlatformHit","boltPlatform" + scene.getNextHighestDepth(),scene.getNextHighestDepth());
   boltClip.boltPlatform = boltPlatform;
   boltClip.radians = 3.141592653589793 * boltClip.tr / 180;
   boltPlatform._x = boltClip._x - boltClip.radius * Math.cos(boltClip.radians);
   boltPlatform._y = boltClip._y - boltClip.radius * Math.sin(boltClip.radians);
   boltPlatform._xscale = (boltClip.radius + 10) * 2;
   boltPlatform._alpha = 0;
   boltPlatform.boltClip = boltClip;
   boltPlatform.onEnterFrame = checkForBoltLand;
   boltPlatform._rotation = boltClip.tr;
   if(boltPlatform._rotation > 90 || boltPlatform._rotation < -90)
   {
      boltPlatform._rotation += 180;
   }
}
function checkForBoltLand()
{
   if(char.currentHit == this)
   {
      if(!this.twanging)
      {
         this.twanging = true;
         twangBolt(this.boltClip.twang);
      }
   }
   else
   {
      this.twanging = false;
   }
}
function twangBolt(twangClip)
{
   twangClip.t = 0;
   twangClip.mag = 4;
   twangClip.onEnterFrame = moveTwang;
}
function moveTwang()
{
   this.t += 1.5707963267948966;
   this._rotation = this.mag * Math.sin(this.t);
   if(this.mag > 0)
   {
      this.mag -= 0.2;
   }
   else
   {
      delete this.onEnterFrame;
      if(!this.completedFirstTwang)
      {
         this.completedFirstTwang = true;
         if(boltFollowCam == true)
         {
            _root.takeClick._visible = false;
            scene.panChar = char;
         }
      }
      else
      {
         dropBolt(this._parent);
      }
   }
}
function dropBolt(boltClip)
{
   boltClip.twang.prevFrame();
   boltClip.boltPlatform.id = null;
   boltClip.boltPlatform.removeMovieClip();
   if(char.currentHit == boltClip.boltPlatform)
   {
      char.platformOff();
   }
   boltClip.vy = 0;
   if(char._x > boltClip._x)
   {
      boltClip.vr = 2;
   }
   else
   {
      boltClip.vr = -2;
   }
   boltClip.onEnterFrame = moveBoltDrop;
}
function moveBoltDrop()
{
   this.vy += scene.gravity;
   this._y += this.vy;
   this._rotation += this.vr;
   if(this._y > scene.downLimit + 100)
   {
      if(this.blocked && boltFollowCam == true)
      {
         _root.takeClick._visible = false;
         scene.panChar = char;
      }
      this.removeMovieClip();
   }
}
function setRain()
{
   _root.createEmptyMovieClip("rainEffect",_root.navDepth - 2000);
   _root.rainEffect.onEnterFrame = doRain;
}
function doRain()
{
   this.clear();
   this.lineStyle(1,16777215,10);
   i = 1;
   while(i <= rainDensity)
   {
      this.rainX = Math.random() * (gameWidth + Math.abs(rainSlant)) - Math.abs(rainSlant) / 2 - rainSlant / 2;
      this.rainY = 0;
      this.moveTo(this.rainX,this.rainY);
      this.lineTo(this.rainX + rainSlant,this.rainY + gameHeight);
      i++;
   }
   if(raining && rainDensity < 20)
   {
      rainDensity += 0.1;
   }
   else if(!raining && rainDensity > 0)
   {
      rainDensity -= 0.1;
   }
   if(rainDensity < 0)
   {
      rainDensity = 0;
   }
   if(scene.doRandomLightning && Math.random() * 200 < 1 && lightning.wait < -30)
   {
      raining = false;
   }
   scene.cold = raining;
   if(rainDensity > 3 && Math.random() < 0.2)
   {
      makeRainSplash(- camera._x + Math.random() * gameWidth,scene.baseGround + Math.random() * 20 - 10);
      if(char.currentHit && Math.random() < 0.5)
      {
         splashX = char.currentHit._x + Math.random() * char.currentHit._width - char.currentHit._width / 2;
         splashY = char.currentHit._y + (splashX - char.currentHit._x) * Math.tan(char.currentHit._rotation * 3.141592653589793 / 180) + Math.random() * 5;
         makeRainSplash(splashX,splashY,char.currentHit._rotation);
      }
   }
   rainSound1.setVolume(rainDensity * 2);
   rainSound2.setVolume(rainDensity * 2);
}
function makeRainSplash(posX, posY, rot)
{
   if(rot == undefined)
   {
      rot = 0;
   }
   rainSplash = scene.bg.createEmptyMovieClip("rainSplash" + scene.bg.getNextHighestDepth(),scene.bg.getNextHighestDepth());
   rainSplash.loadMovie("scenes/islandVampire/assets/rainSplash.swf");
   rainSplash._x = posX;
   rainSplash._y = posY;
   rainSplash._rotation = rot;
}
function setLightning()
{
   if(scene.lightningBackColor == undefined)
   {
      scene.lightningBackColor = 10660526;
   }
   if(scene.lightningFrontColor == undefined)
   {
      scene.lightningFrontColor = 1515296;
   }
   if(scene.lightningLineColor == undefined)
   {
      scene.lightningLineColor = 16777215;
   }
   if(scene.doRandomLightning == undefined)
   {
      scene.doRandomLightning = true;
   }
   for(var _loc2_ in scene)
   {
      if(scene[_loc2_].id == "hit")
      {
         scene[_loc2_]._alpha = 0;
      }
   }
   backLight = camera.createEmptyMovieClip("backLight",camera.getNextHighestDepth());
   backLight.lineStyle(0,0,0);
   backLight.beginFill(scene.lightningBackColor);
   backLight.moveTo(0,0);
   backLight.lineTo(scene.rightLimit,0);
   backLight.lineTo(scene.rightLimit,scene.downLimit);
   backLight.lineTo(0,scene.downLimit);
   backLight.endFill();
   scene.swapDepths(backLight);
   bgColorTransform = new flash.geom.ColorTransform();
   rgb = hexToRgb(scene.lightningFrontColor);
   totalRGB = rgb.red + rgb.green + rgb.blue;
   redMultiplier = rgb.red / totalRGB;
   greenMultiplier = rgb.green / totalRGB;
   blueMultiplier = rgb.blue / totalRGB;
   bgColorTransform.redMultiplier = redMultiplier * 0.8;
   bgColorTransform.greenMultiplier = greenMultiplier * 0.8;
   bgColorTransform.blueMultiplier = blueMultiplier * 0.8;
   bgTransform = new flash.geom.Transform(scene);
   createEmptyMovieClip("lightning",getNextHighestDepth());
   lightning.wait = 0;
   lightning.onEnterFrame = function()
   {
      this.wait--;
      if(this.wait == 0)
      {
         lightningOff();
         thunderSound.start();
      }
      else if(this.wait == 4)
      {
         lightningOn();
      }
      else if(this.wait == 6)
      {
         lightningOff();
      }
      else if(this.wait == 8)
      {
         lightningOn();
      }
      if(scene.doRandomLightning && Math.random() * 150 < 1 && this.wait < -150)
      {
         startLightning();
      }
   };
}
function startLightning()
{
   shakeScene();
   lightning.wait = 9;
   raining = true;
}
function lightningOn()
{
   scene.bd._visible = false;
   bgTransform.colorTransform = bgColorTransform;
   makeLightningLine();
}
function lightningOff()
{
   scene.bd._visible = true;
   bgTransform.colorTransform = new flash.geom.ColorTransform();
}
function makeLightningLine()
{
   lightningLines = scene.bd.createEmptyMovieClip("lightningLines" + scene.bd.getNextHighestDepth(),scene.bd.getNextHighestDepth());
   lightningLines.startX = - _root.camera._x + Math.random() * gameWidth - scene.bd._x;
   lightningLines.startY = - _root.camera._y - scene.bd._y - 200;
   lightningLines.lineStyle(Math.random() * 3 + 2,scene.lightningLineColor);
   lightningLines.moveTo(lightningLines.startX,lightningLines.startY);
   i = 1;
   while(i <= 12)
   {
      lightningLines.startX += Math.random() * 40 - 20;
      lightningLines.startY += 60;
      lightningLines.lineTo(lightningLines.startX,lightningLines.startY);
      i++;
   }
   lightningLines.onEnterFrame = fadeLightningLine;
}
function fadeLightningLine()
{
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function shakeScene()
{
   if(sceneShaker == undefined)
   {
      createEmptyMovieClip("sceneShaker",getNextHighestDepth());
   }
   sceneShaker.shakeT = 0;
   sceneShaker.shakeMag = 2;
   sceneShaker.onEnterFrame = moveSceneShake;
}
function moveSceneShake()
{
   this.shakeT += 0.7853981633974483;
   scene._y = this.shakeMag * Math.sin(this.shakeT);
   this.shakeMag -= 0.05;
   if(this.shakeMag <= 0)
   {
      delete this.onEnterFrame;
      scene._y = 0;
   }
}
function hexToRgb(val)
{
   var _loc1_ = {};
   _loc1_.red = val >> 16 & 0xFF;
   _loc1_.green = val >> 8 & 0xFF;
   _loc1_.blue = val & 0xFF;
   return _loc1_;
}
function scanForDracula()
{
   var _loc2_ = 1;
   var _loc1_;
   while(scene["char" + _loc2_] != undefined)
   {
      _loc1_ = scene["char" + _loc2_];
      if(_loc1_.avatar.packFrame == "VCdracula")
      {
         charDracula = _loc1_;
         checkForDracula();
      }
      _loc2_ = _loc2_ + 1;
   }
}
function checkForDracula()
{
   amuletGlowCheck.onEnterFrame = function()
   {
      if(!charDracula._visible)
      {
         return undefined;
      }
      this.dx = charDracula._x - char._x;
      this.dy = charDracula._y - char._y;
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d < 600)
      {
         startAmuletGlow();
      }
   };
}
function startAmuletGlow()
{
   delete amuletGlowCheck.onEnterFrame;
   if(char.avatar.overshirtFrame == "VCamulet")
   {
      char.avatar.body.overshirt.glow.t = 0;
      char.avatar.body.overshirt.glow.onEnterFrame = function()
      {
         this.t += 0.2;
         this._alpha = -50 * Math.cos(this.t) + 50;
      };
   }
}
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
boltDepth = 1000;
boltV = 40;
boltGravity = 0.8;
boltMaxAngle = 30;
var VMAX = 50;
var SLOW = 1;
var shotSyringe = false;
var boltFollowCam = true;
rainDensity = 0;
rainSlant = -50;
raining = false;
var rainSoundPath = _root.getFlashPrefix() + "scenes/islandVampire/assets/RainSound.mp3";
var thunderSoundPath = _root.getFlashPrefix() + "scenes/islandVampire/assets/ThunderSound.mp3";
var rainSound1 = new Sound();
rainSound1.loadSound(rainSoundPath,false);
var rainSound2 = new Sound();
rainSound2.loadSound(rainSoundPath,false);
var thunderSound = new Sound();
thunderSound.loadSound(thunderSoundPath,false);
rainSound1.onLoad = function(success)
{
   if(success)
   {
      rainSound1.setVolume(0);
      rainSound1.start(0,9999);
   }
};
rainSound2.onLoad = function(success)
{
   if(success)
   {
      rainSound2.setVolume(0);
      rainSound2.start(1,9999);
   }
};
setRain();
setLightning();
createEmptyMovieClip("amuletGlowCheck",getNextHighestDepth());
amuletGlowCheck.onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      delete this.onEnterFrame;
      scanForDracula();
   }
};
createEmptyMovieClip("pokerChecker",getNextHighestDepth());
pokerChecker.onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      delete this.onEnterFrame;
      if(char.avatar.itemFrame == "VCpoker")
      {
         char.avatar.itemFrame = 1;
         char.avatar.setParts();
      }
   }
};
if(!char.avatar.checkItem(scene.logNum) && char.avatar.checkEvent("vampire_logFell") && !char.avatar.checkEvent("vampire_usedLog"))
{
   char.avatar.getItem(scene.logNum);
}
