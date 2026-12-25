function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function setRain()
{
   _root.createEmptyMovieClip("rainEffect", _root.navDepth - 2000);
   _root.rainEffect.onEnterFrame = doRain;
}
function doRain()
{
   this.clear();
   this.lineStyle(1, 16777215, 10);
   for(i = 1; i <= rainDensity; i++)
   {
      this.rainX = Math.random() * (gameWidth + Math.abs(rainSlant)) - Math.abs(rainSlant) / 2 - rainSlant / 2;
      this.rainY = 0;
      this.moveTo(this.rainX, this.rainY);
      this.lineTo(this.rainX + rainSlant, this.rainY + gameHeight);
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
      makeRainSplash(-camera._x + Math.random() * gameWidth, scene.baseGround + Math.random() * 20 - 10);
      if(char.currentHit && Math.random() < 0.5)
      {
         splashX = char.currentHit._x + Math.random() * char.currentHit._width - char.currentHit._width / 2;
         splashY = char.currentHit._y + (splashX - char.currentHit._x) * Math.tan(char.currentHit._rotation * 3.141592653589793 / 180) + Math.random() * 5;
         makeRainSplash(splashX, splashY, char.currentHit._rotation);
      }
   }
}
function makeRainSplash(posX, posY, rot) /*: 4 3 2 1 */
{
   if(rot == undefined)
   {
      rot = 0;
   }
   rainSplash = scene.bg.createEmptyMovieClip("rainSplash" + scene.bg.getNextHighestDepth(), scene.bg.getNextHighestDepth());
   rainSplash.loadMovie("scenes/islandVillain/assets/rainSplash.swf");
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
   backLight = camera.createEmptyMovieClip("backLight", camera.getNextHighestDepth());
   backLight.lineStyle(0, 0, 0);
   backLight.beginFill(scene.lightningBackColor);
   backLight.moveTo(0, 0);
   backLight.lineTo(scene.rightLimit, 0);
   backLight.lineTo(scene.rightLimit, scene.downLimit);
   backLight.lineTo(0, scene.downLimit);
   backLight.endFill();
   scene.swapDepths(backLight);
   bgColorTransform = new ColorTransform();
   rgb = hexToRgb(scene.lightningFrontColor);
   totalRGB = rgb.red + rgb.green + rgb.blue;
   redMultiplier = rgb.red / totalRGB;
   greenMultiplier = rgb.green / totalRGB;
   blueMultiplier = rgb.blue / totalRGB;
   bgColorTransform.redMultiplier = redMultiplier * 0.8;
   bgColorTransform.greenMultiplier = greenMultiplier * 0.8;
   bgColorTransform.blueMultiplier = blueMultiplier * 0.8;
   bgTransform = new Transform(scene);
   createEmptyMovieClip("lightning", getNextHighestDepth());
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
   bgTransform.colorTransform = new ColorTransform();
}
function makeLightningLine()
{
   lightningLines = scene.bd.createEmptyMovieClip("lightningLines" + scene.bd.getNextHighestDepth(), scene.bd.getNextHighestDepth());
   lightningLines.startX = -_root.camera._x + Math.random() * gameWidth - scene.bd._x;
   lightningLines.startY = -_root.camera._y - scene.bd._y - 200;
   lightningLines.lineStyle(Math.random() * 3 + 2, scene.lightningLineColor);
   lightningLines.moveTo(lightningLines.startX, lightningLines.startY);
   for(i = 1; i <= 12; i++)
   {
      lightningLines.startX += Math.random() * 40 - 20;
      lightningLines.startY += 60;
      lightningLines.lineTo(lightningLines.startX, lightningLines.startY);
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
      createEmptyMovieClip("sceneShaker", getNextHighestDepth());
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
   _loc1_.red = val >> 16 & 255;
   _loc1_.green = val >> 8 & 255;
   _loc1_.blue = val & 255;
   return _loc1_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   cameraDark._visible = false;
   cameraDarkBG._visible = falsecameraDarkBG._visible = true;
   prisonEntrance._visible = false;
   if(!char.avatar.checkItem(walkieTalkieNum))
   {
      char.avatar.getItem(walkieTalkieNum);
   }
   if(char.avatar.checkEvent("villain_passedSecurity"))
   {
      door = door1;
      door.gotoAndStop("open");
      door2._visible = false;
      _root.makeBackdrop();
      _root.makeBackground();
      _root.makeForeground();
      prisonEntrance._visible = true;
      prisonEntrance._y = 658;
      waterMag = 0.1;
      makeWater(1850, undefined, 5486514, 7860963, 90);
   }
   else
   {
      if(!char.avatar.checkEvent("villain_enteredPrison"))
      {
         door = door2;
         door1._visible = false;
         setupCamera();
      }
      else
      {
         door = door2;
         door1._visible = false;
         door.gotoAndStop("open");
         prisonEntrance._visible = true;
         prisonEntrance._y = 658;
         cameraLight._visible = false;
         cameraDarkBG._visible = true;
         cameraDark._visible = true;
         cameraDark._rotation = 157;
      }
      bdVector.gotoAndStop(2);
      bgVector.gotoAndStop(2);
      fgVector.gotoAndStop(2);
      _root.makeBackdrop();
      _root.makeBackground();
      _root.makeForeground();
      raining = true;
      setRain();
      setLightning();
      waterMag = 0.6;
      makeWater(1800, undefined, 1649194, 6783615, 90);
   }
   if(char.avatar.checkEvent("villain_inHelicopter"))
   {
      _root.takeClick._visible = true;
      helicopter.loadMovie("scenes/islandVillain/assets/helicopter.swf");
   }
}
function init2()
{
   if(char._y > 1800)
   {
      char.avatar.gotoAndPlay("tread");
      char._xscale = -char.charScale;
   }
}
function setupCamera() /*: 5 */
{
   cameraLight._visible = false;
   cameraDarkBG._visible = true;
   cameraDark._visible = true;
   var wait = 0;
   cameraDark.onEnterFrame = function()
   {
      var _loc4_ = char._x - this._x;
      var _loc2_ = char._y - 60 - this._y;
      var _loc3_ = Math.atan2(_loc2_, _loc4_);
      this._rotation = _loc3_ * 180 / 3.141592653589793;
      if(Math.abs(this._x - char._x) < 300)
      {
         if(Math.abs(this._y - char._y) < 300)
         {
            wait++;
            if(wait > 180)
            {
               door.play();
               prisonEntrance._visible = true;
               char.avatar.completeEvent("villain_enteredPrison");
               prisonEntrance._y = 658;
               delete this.onEnterFrame;
            }
         }
      }
   };
}
function makeWater(waterLevel, waterClip, waterColor, waterLineColor, waterAlpha, waterLineAlpha) /*: 8 5 7 2 4 6 3 */
{
   if(waterLevel == undefined)
   {
      waterLevel = 0;
   }
   if(waterClip == undefined)
   {
      water = scene.createEmptyMovieClip("water", scene.getNextHighestDepth());
   }
   else
   {
      water = waterClip;
      water._x = 0;
      water._y = 0;
   }
   if(waterColor == undefined)
   {
      waterColor = 3497896;
   }
   if(waterLineColor == undefined)
   {
      waterLineColor = 7906032;
   }
   if(waterAlpha == undefined)
   {
      waterAlpha = 70;
   }
   if(waterLineAlpha == undefined)
   {
      waterLineAlpha = 75;
   }
   water.id = "hit";
   water.funcName = "diveHit";
   water.yHitOffset = -30;
   water.padding = 200;
   water.waterLevel = waterLevel;
   water.spacing = 50;
   water.damp = 0.97;
   water.aFactor = 0.05;
   water.waterPoints = new Array();
   water.numPoints = Math.ceil(scene.rightLimit / water.spacing);
   for(i = 0; i <= water.numPoints; i++)
   {
      _loc1_ = new Object();
      _loc1_.px = i * water.spacing;
      _loc1_.py = water.waterLevel;
      _loc1_.vy = 0;
      _loc1_.ay = 0;
      water.waterPoints.push(_loc1_);
   }
   water.t = 0;
   water.waterColor = waterColor;
   water.waterLineColor = waterLineColor;
   water.waterAlpha = waterAlpha;
   water.waterLineAlpha = waterLineAlpha;
   water.doHit = function(targetClip)
   {
      doWaterHit(targetClip);
   };
   if(water.waterLevel > 0)
   {
      water.onEnterFrame = drawWater;
   }
   else
   {
      drawStaticWater();
   }
   if(floats == null)
   {
      initFloats();
   }
}
function doWaterHit(clip)
{
   char.lastWaterX = char._x;
   charWaterX = Math.round(clip._x / water.spacing);
   curPoint = water.waterPoints[charWaterX];
   curPoint.vy += clip.vSpeed;
}
function drawWater()
{
   this.t += 0.2;
   for(i = 0; i < this.waterPoints.length; i++)
   {
      curPoint = this.waterPoints[i];
      if(i > 0)
      {
         leftAY = (this.waterPoints[i - 1].py - curPoint.py) * this.aFactor / 2;
      }
      else
      {
         leftAY = 0;
      }
      if(i < this.numPoints - 1)
      {
         rightAY = (this.waterPoints[i + 1].py - curPoint.py) * this.aFactor / 2;
      }
      else
      {
         rightAY = 0;
      }
      curPoint.ay = (this.waterLevel - curPoint.py) * this.aFactor + leftAY + rightAY;
      curPoint.vy += curPoint.ay;
      curPoint.vy += waterMag * Math.sin(this.t + i);
      curPoint.vy *= this.damp;
      curPoint.py += curPoint.vy;
   }
   this.clear();
   this.lineStyle(2, this.waterLineColor, this.waterLineAlpha);
   this.beginFill(this.waterColor, this.waterAlpha);
   this.moveTo(-this.padding, scene.downLimit + this.padding);
   this.lineTo(-this.padding, this.waterLevel);
   this.lineTo(0, this.waterPoints[0].py);
   for(i = 0; i < this.waterPoints.length; i++)
   {
      curPoint = this.waterPoints[i];
      nextPoint = this.waterPoints[i + 1];
      if(nextPoint == undefined)
      {
         nextPoint = curPoint;
      }
      this.curveTo(curPoint.px, curPoint.py, (nextPoint.px + curPoint.px) / 2, (nextPoint.py + curPoint.py) / 2);
   }
   this.lineTo(scene.rightLimit + this.padding, this.waterLevel);
   this.lineTo(scene.rightLimit + this.padding, scene.downLimit + this.padding);
   this.endFill();
   if(char._y > 1900)
   {
      char.vSpeed--;
   }
}
function drawStaticWater()
{
   water.lineStyle(2, water.waterLineColor, water.waterLineAlpha);
   water.beginFill(water.waterColor, water.waterAlpha);
   water.moveTo(-water.padding, scene.downLimit + water.padding);
   water.lineTo(-water.padding, water.waterLevel - water.padding);
   water.lineTo(scene.rightLimit + water.padding, water.waterLevel - water.padding);
   water.lineTo(scene.rightLimit + water.padding, scene.downLimit + water.padding);
   water.endFill();
}
function useWalkieTalkie()
{
   if(char.avatar.checkEvent("villain_passedSecurity"))
   {
      if(helicopter._width < 100)
      {
         _root.takeClick._visible = true;
         helicopter.loadMovie("scenes/islandVillain/assets/helicopter.swf");
      }
   }
   else
   {
      _root.manualSay(char, "I'll have to wait until\nthe storm passes.");
   }
}
baseGround = 2100;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Prison Exterior";
roomNo = 690;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
camera = this._parent;
scene = this;
gameWidth = 640;
gameHeight = 480;
rainDensity = 0;
rainSlant = -50;
raining = false;
var door;
_root.loadSceneChars(0);
