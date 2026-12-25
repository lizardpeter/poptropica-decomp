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
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16639926, 5323563, 2, 15, "shadow2", "SVheli", 1, "svrn01", "svrn01", 1, 1, 1, "mthshopkeeper");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char.avatar.deleteEvent("villain_inHelicopter");
   char.setMask(doorMask);
   char._xscale = -100;
   char1._xscale = -100;
   char1.avatar.hand1._x -= 130;
   char1.avatar.hand2._x -= 45;
   char1.avatar.hand1._y -= 70;
   char1.avatar.hand2._y -= 70;
   _root.takeClick._visible = true;
   char.avatar.packFrame = "explorer";
   char.avatar.setParts();
   this.onEnterFrame = onEF;
   startDialog();
   panChar = panTarg;
}
function init2()
{
}
function onEF()
{
   if(blueSky._alpha > 0)
   {
      blueSky._alpha -= 0.01;
   }
   door.swapDepths(500);
   char.swapDepths(400);
   helicopter.swapDepths(300);
   char1.swapDepths(200);
   steering.swapDepths(100);
   this._x = randRange(-1, 1);
   this._y = randRange(-1, 1);
   clouds._x -= 5;
   if(clouds._x < -clouds._width + camera._x)
   {
      clouds._x = rightLimit;
   }
   if(char._y > 690)
   {
      wait++;
      if(wait > 45)
      {
         char.loadScene("Parachute", 320, -97, "Villain");
         delete this.onEnterFrame;
      }
   }
}
function movePanTarg() /*: 10 */
{
   var _loc1_ = char._x + randRange(-20, 260);
   var _loc3_ = char._y + randRange(-200, 200);
   var _loc2_ = randRange(1, 4);
   caurina.transitions.Tweener.addTween(panTarg, {_x: _loc1_, _y: _loc3_, time: _loc2_, delay: 0, transition: "linear", onComplete: movePanTarg});
}
function startDialog()
{
   var wait = 0;
   door.onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         _root.manualSay(char, "Where are we going?");
         char.sayFunction = function()
         {
            dialog2();
            movePanTarg();
         };
         delete this.onEnterFrame;
      }
   };
}
function dialog2()
{
   _root.manualSay(char1, "I'm not authorized to\nanswer any questions.");
   char1.sayFunction = function()
   {
      flyThroughRain();
   };
}
function flyThroughRain()
{
   var wait = 0;
   door.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         dialog3();
         delete this.onEnterFrame;
      }
   };
}
function dialog3()
{
   _root.manualSay(char1, "It’s too windy!\nI can’t land!\nYou’ll have to jump!");
   char1.sayFunction = function()
   {
      dialog4();
   };
}
function dialog4()
{
   door.gotoAndStop(2);
   _root.manualSay(char, "Jump?!");
   char.sayFunction = function()
   {
      dialog5();
   };
}
function dialog5()
{
   _root.manualSay(char1, "You’ll be fine!");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "When the weather clears,\ncall me on this walkie-talkie\nand I’ll pick you up!");
      char1.sayFunction = function()
      {
         char.avatar.getItem(walkieTalkieNum);
         _root.pickedItem = walkieTalkieNum;
         _root.popup("getcard.swf");
         gotWalkieTalkie();
      };
   };
}
function gotWalkieTalkie()
{
   var w = 0;
   helicopter.onEnterFrame = function()
   {
      w++;
      if(w > 100)
      {
         dialog6();
         delete this.onEnterFrame;
      }
   };
}
function dialog6()
{
   _root.manualSay(char, "Are you crazy?!");
   char.sayFunction = function()
   {
      dialog7();
   };
}
function dialog7()
{
   _root.manualSay(char1, "Go!!!");
   char1.sayFunction = function()
   {
      jump();
   };
}
function jump()
{
   char.avatar.completeEvent("villain_rodeInHelicopter");
   doorPlat.id = "nohit";
   char.setMask(null);
   char.platformOff();
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Helicopter Ride";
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
raining = true;
setRain();
setLightning();
var wait = 0;
_root.makeBackdrop();
_root.makeBitmap(bgVector, camera.scene, clouds, bgVector._width, downLimit, true, 0, _root.bdScale);
_root.convertToBitmap(helicopter.bg, true);
_root.loadSceneChars(1);
