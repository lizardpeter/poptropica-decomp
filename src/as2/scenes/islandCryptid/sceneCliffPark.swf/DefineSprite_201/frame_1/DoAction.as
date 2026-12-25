function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   setKiteHolder();
   initKites();
   initChairs();
   initBalloons();
   exitClick.desc = ["AdGroundH12", 40, 418];
   exitClick.scale = -100;
   exitClick.labelText = "GO RIGHT";
   exitClick.leftExit = ["CliffPark", 4320, 1600];
   exitClick.rightExit = ["CryptidMain", 40, 1080];
   char4.action("readstart");
   char4.sayFunction = function()
   {
      this.action("readstart");
   };
   char5.action("readstart");
   char5.sayFunction = function()
   {
      this.action("readstart");
   };
   if(char.avatar.checkEvent("cryptid_usedShears") == true)
   {
      char3._visible = balloon1._visible = plat1._visible = false;
      delete balloon1.onEnterFrame;
      plat1.id = null;
   }
}
function init2()
{
   balloon1.char = char3;
   balloon3.char = char2;
   if(char.avatar.checkEvent("cryptid_balloonLeft"))
   {
      char2._visible = balloon3._visible = plat3._visible = false;
   }
   else
   {
      _root.takeClick._visible = true;
      panChar = balloon3;
      char2.sayFunction = balloonLeft;
      balloon3.exitText = " Loch Ness, here I come! ";
      balloon3.onEnterFrame = waitToExit;
   }
   if(char.avatar.checkEvent("cryptid_pushedGlider") == false)
   {
      char1.action("readstart");
      char1.onPress = function()
      {
         glider.targetFunction = askPush;
         char.clickClipTarget(glider);
      };
      char1.onRollOver = _root.useArrow;
   }
   else
   {
      glider._visible = false;
   }
   this.onEnterFrame = doUpdate;
}
function initKites()
{
   rope0.init(ROPE_PTS, 800, 0, 0);
   rope1.init(ROPE_PTS, 1000, 0, 0);
   rope0.myColor = rope1.myColor = 12499612;
   kite0.rope = rope0;
   kite1.rope = rope1;
   rope0.flipY();
   rope1.flipY();
   kite0.onEnterFrame = kite1.onEnterFrame = doKite;
}
function waitToExit()
{
   if(Math.abs(_root.camera._x + this._x - 320) < 40)
   {
      delete this.onEnterFrame;
      exitBalloon(this);
   }
}
function balloonLeft()
{
   _root.camera.scene.panChar = _root.camera.scene.char;
   _root.takeClick._visible = false;
   _root.char.avatar.completeEvent("cryptid_balloonLeft");
}
function initChairs()
{
   var _loc6_ = undefined;
   var _loc3_ = undefined;
   var _loc2_ = undefined;
   var _loc5_ = undefined;
   for(var _loc4_ = 1; _loc4_ <= 2; _loc4_++)
   {
      _loc2_ = this["chair" + _loc4_];
      _loc2_.ybase = _loc2_._y;
      _loc2_.vy = -1.5 + 3 * Math.random();
      _loc2_.plat = this["chair" + _loc4_ + "Hit"];
      _loc2_.plat.myBalloon = _loc2_;
      _loc2_.chord = this["chair" + _loc4_ + "Chord"];
      _loc3_ = _loc2_.balloons;
      _loc6_ = new flash.display.BitmapData(_loc3_._width, _loc3_._height, true, 16777215);
      _loc6_.draw(_loc3_);
      _loc3_._visible = false;
      _loc5_ = _loc2_.createEmptyMovieClip("bClip", 1);
      _loc5_.attachBitmap(_loc6_, 1, null, false);
      _loc5_._x = _loc3_._x;
      _loc5_._y = _loc3_._y;
      _loc2_.onEnterFrame = doBalloon;
   }
}
function initBalloons()
{
   var _loc5_ = undefined;
   var _loc2_ = undefined;
   var _loc4_ = undefined;
   for(var _loc3_ = 1; _loc3_ <= 4; _loc3_++)
   {
      _loc2_ = this["balloon" + _loc3_];
      if(this["plat" + _loc3_] != null)
      {
         _loc2_.plat = this["plat" + _loc3_];
         _loc2_.plat.myBalloon = _loc2_;
      }
      if(this["chord" + _loc3_] != null)
      {
         _loc2_.chord = this["chord" + _loc3_];
      }
      _loc5_ = new flash.display.BitmapData(_loc2_.bVector._width, _loc2_.bVector._height, true, 16777215);
      _loc5_.draw(_loc2_.bVector);
      _loc2_.bVector._visible = false;
      _loc4_ = _loc2_.createEmptyMovieClip("bClip", 1);
      _loc4_._x = _loc2_.bVector._x;
      _loc4_._y = _loc2_.bVector._y;
      _loc4_.attachBitmap(_loc5_, 1, null, false);
      _loc2_.ybase = _loc2_._y;
      _loc2_.vy = 0.5 + 0.5 * Math.random();
      if(Math.random() < 0.5)
      {
         _loc2_.vy = -_loc2_.vy;
      }
      _loc2_.onEnterFrame = doBalloon;
   }
   balloon1.sag = 10;
}
function doUpdate()
{
   timer += 0.02;
   var _loc1_ = char.currentHit;
   if(_loc1_.myBalloon == null)
   {
      curPlat = null;
   }
   else if(_loc1_ != curPlat)
   {
      curPlat = _loc1_;
      curPlat.myBalloon.vy += 6;
   }
}
function doBalloon()
{
   this.plat._y = this._y += this.vy;
   this.vy += 0.004 * (this.ybase - this._y);
   if(this.chord != null)
   {
      if(this.anchor != null)
      {
         doChord(this.chord, this._x + this.anchor._x, this._y + this.anchor._y, this.sag);
      }
      else
      {
         doChord(this.chord, this._x, this._y);
      }
   }
   if(Math.abs(this.vy) > 1)
   {
      this.vy *= 0.8;
   }
}
function exitBalloon(b)
{
   _root.manualSay(b.char, b.exitText);
   b.onEnterFrame = balloonRise;
   if(b.anchor != null)
   {
      b.chord.xf = b._x + b.anchor._x;
      b.chord.yf = b._y + b.anchor._y;
   }
   else
   {
      b.chord.xf = b._x;
      b.chord.yf = b._y;
   }
   b.chord.vy = b.vy;
   b.chord.onEnterFrame = dropChord;
}
function dropChord()
{
   this.yf += this.vy;
   this.vy += 1;
   if(this.yf > this._y + 200)
   {
      this.clear();
      this._visible = false;
      delete this.onEnterFrame;
   }
   else
   {
      doChord(this, this.xf, this.yf);
   }
}
function balloonRise()
{
   this.vy -= 0.4;
   this.vy *= 0.9;
   this.plat._y = this._y += this.vy;
   if(this._y < -100)
   {
      delete this.onEnterFrame;
      this._visible = false;
      this.plat._visible = false;
      this.char._visible = false;
      this.char.checkHits = false;
   }
}
function doPush()
{
   glider.onEnterFrame = doGlider;
}
function doThrust()
{
   var _loc2_ = this.attachMovie("Flame", "f" + this.cnt, this.cnt++);
   _loc2_._xscale = 100 + 50 * Math.random();
   _loc2_._yscale = 100 + 50 * Math.random();
   _loc2_._x = -10 + 20 * Math.random();
   _loc2_.onEnterFrame = doFlame;
}
function doFlame()
{
   this._xscale--;
   this._yscale--;
   this._alpha -= 4;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function doKite()
{
   var _loc3_ = this.rope;
   if(Math.abs(_loc3_._x + _root.camera._x - 320) > 700)
   {
      delete _loc3_.onEnterFrame;
      return;
   }
   else
   {
      _loc3_.onEnterFrame = _loc3_.doRun;
   }
   var _loc4_ = _loc3_.top;
   _loc3_.x_accel = -0.5 - Math.cos(timer);
   _loc3_.y_accel = -2;
   _loc3_.doRun();
   _loc4_.vx = _loc4_.vy = 0;
   _loc4_.x = _loc4_.y = 0;
   _loc4_ = _loc3_.bot;
   this._x = _loc3_._x + _loc3_.bot.x;
   this._y = _loc3_._y + _loc3_.bot.y;
   var _loc5_ = _loc3_.getBotDir();
   this._rotation = DEG_PER_RAD * Math.atan2(_loc5_.dx, -_loc5_.dy);
}
function doChord(mc, x, y, sag) /*: 7 1 5 4 6 */
{
   x -= mc._x;
   y -= mc._y;
   if(sag == null)
   {
      sag = 150;
   }
   var _loc3_ = x / 2;
   var _loc2_ = y / 2 + sag;
   mc.clear();
   mc.lineStyle(6, CHORD1);
   mc.moveTo(0, 0);
   mc.curveTo(_loc3_, _loc2_, x, y);
   mc.lineStyle(4, CHORD2);
   mc.moveTo(0, 0);
   mc.curveTo(_loc3_, _loc2_, x, y);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 0, null, 13806194, 0, "casual", "skullPirate5", 1, "gliderGirl", "gilderGirl", "gliderGirl", "pVampire_girl01", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.Static = true;
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 15382937, 10853239, "casual", "pPharaoh", 1, "balloonPilate01", 1, "balloonPilate01", "balloonpilate01", 1, 1, "ballonPilate01", 1);
   char2.avatar.nextFrame();
   char2.checkHits = true;
   char2.Static = true;
   char3.createNPC(100, 200, 0, 0, "specific", 1, null, 15382937, 10853239, "casual", "sponsor_KK_Bully03", "scuffMarks", "balloonPilate02", 1, "balloonPilot02", "balloonPilot02", 1, 1, 1, "balloonPilate02");
   char3.avatar.nextFrame();
   char3.Static = true;
   char3.checkHits = true;
   char3.interaction = "phrase";
   char3.talkyText = "I can't get my balloon off the\nground! Can you cut me loose?";
   char4.createNPC(100, 200, 0, 0, "specific", 1, null, 8084542, 0, "squint", "PuertoRicoFarmer", 1, "sponsorTinkBobble", "Nessie_tourist2", "sponsorFarmKid", "balloonpilate01", 1, 1, "sponsor_MrHan", 1);
   char4.avatar.nextFrame();
   char4.Static = true;
   char4.interaction = "phrase";
   char4.talkyText = "Amateurs, all of them! Mews is daffy \nif he thinks these fools can\nhelp him find what he's looking for.";
   char5.createNPC(100, 200, 0, 0, "specific", 0, null, 8084542, 0, "squint", "fortuneHunter", 1, 1, "sponsor_KarateKid", "sponsor_Ramona", "sponsorFarmMom", 1, 1, "sponsor_Ramona", 1);
   char5.avatar.nextFrame();
   char5.Static = true;
   char5.interaction = "phrase";
   char5.talkyText = "It's a great day\nfor flying kites.";
   _root.nextFrame();
}
function askPush()
{
   _root.manualSay(char1, "Could you give me a push?");
   char1.onPress = function()
   {
      glider.targetFunction = doPush;
      char.clickClipTarget(glider);
   };
}
function doPush()
{
   delete char1.onPress;
   _root.takeClick._visible = true;
   char._xscale = Math.abs(char._xscale);
   char.action("push");
   char1.action("readstart");
   glider.vx = 0;
   glider.ax = -0.2;
   glider.vy = 0;
   glider.ay = 0;
   glider.onEnterFrame = startPush;
}
function useShears()
{
   if(char.avatar.checkEvent("cryptid_usedShears") == true)
   {
      _root.manualSay(char, "I don't see anything\nI should cut.");
      return;
   }
   var _loc3_ = char._x - chord1._x;
   var _loc2_ = char._y - chord1._y;
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) > 300)
   {
      _root.manualSay(char, "I don't know what to cut.");
      return;
   }
   shearStand.targetFunction = doShears;
   char.clickClipTarget(shearStand);
}
function doShears()
{
   _root.takeClick._visible = true;
   char3.sayFunction = getRope;
   balloon1.exitText = "Up, up, and away!";
   _root.camera.scene.panChar = balloon1;
   balloon1.onEnterFrame = waitToExit;
}
function getRope()
{
   _root.camera.scene.panChar = _root.camera.scene.char;
   _root.takeClick._visible = false;
   char.avatar.completeEvent("cryptid_usedShears");
   _root.pickedItem = ropeNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(ropeNum);
}
function useKite()
{
   surfTarget.targetFunction = function()
   {
      char.loadScene("Surf");
   };
   char.clickClipTarget(surfTarget);
}
function startPush()
{
   glider._x += glider.vx;
   glider.vx += glider.ax;
   char._x += glider.vx;
   if(char._x <= gliderStand._x)
   {
      glider.vy = 6;
      glider.ay = -0.3;
      glider.ax = -0.1;
      char.action("score");
      char.avatar.completeEvent("cryptid_pushedGlider");
      _root.takeClick._visible = false;
      glider.onEnterFrame = doGlider;
   }
}
function doGlider()
{
   this._x += this.vx;
   this.vx += this.ax;
   this._y += this.vy;
   this.vy += this.ay;
   if(this._x + this._width < leftLimit)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
baseGround = 2000;
gravity = 1.5;
leftLimit = 0;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = 0;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Cliff Park";
roomNo = 362;
var DEG_PER_RAD = 57.29577951308232;
var ROPE_PTS = 10;
var CHORD1 = 6644561;
var CHORD2 = 13683627;
var timer = 0;
var curPlat;
var char1 = glider.char;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
