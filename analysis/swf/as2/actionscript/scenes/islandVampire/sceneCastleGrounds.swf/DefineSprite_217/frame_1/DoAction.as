function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content",fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(pumpFront,true);
   mausoleumExit.desc = ["Mausoleum",562,471];
   mausoleumExit.labelText = "ENTER";
   mausoleumExit.angle = 360;
   batExit.desc = ["SecondMausoleum",350,83];
   batExit.labelText = "ENTER";
   batExit.angle = 360;
   castleExit.desc = ["Castle",790,2637];
   castleExit.labelText = "ENTER";
   castleExit.angle = 360;
   cliffExit.desc = ["AdGroundH36",920,600];
   cliffExit.labelText = "GO LEFT";
   cliffExit.angle = 0;
   cliffExit.leftExit = ["Cliff",2800,375];
   cliffExit.rightExit = ["CastleGrounds",80,1900];
   if(!char.avatar.checkEvent("vampire_day2Start") || char.avatar.checkEvent("vampire_day2Complete"))
   {
      batExit.onRelease = function()
      {
         _root.manualSay(char,"I\'d have to be tiny\nto go through there.");
      };
   }
   pipeSink._visible = false;
   initMoat();
   if(char.avatar.checkItem(mandrakeNum) == true)
   {
      mandrake._visible = false;
   }
   else
   {
      mandrake.onRollOver = _root.useArrow;
      mandrake.item = mandrakeNum;
      mandrake.id = "hit";
      mandrake.funcName = "itemHit";
      mandrake.hit = mandrake;
      mandrake.onRelease = clickTarget;
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      mausoleumExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      castleExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      batExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      cliffExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      day2content.LoadHunterNPC(castleExit._x,castleExit._y);
   }
}
function init2()
{
   handlePlat.startY = handlePlat._y;
   handlePlat.wide = handlePlat._width / 2;
   pumpHandle.onEnterFrame = doPump;
   pipe.setClips(fountain,pipeSource,pipeSink);
   pipeSource.setListener(this);
   pipeSource.addHit(plat0);
   pipeSource.addHit(plat1);
   pipeSource.addHit(plat2);
   pipeSource.addHit(swimHit);
   swimHit.sink = swimHit.sinkNow = true;
   plat0.sink = plat0.sinkNow = true;
   plat1.sink = true;
   waterFlow = 0;
   fountain.addHit(plat0);
   fountain.addHit(plat1);
   fountain.setInitVelocity(-10,-10);
   initGraves();
}
function useBucket()
{
   var _loc2_ = swimHit._x - char._x;
   if(plat3.id != null || Math.abs(_loc2_) > swimHit._width / 2)
   {
      _root.manualSay(char,"I need to find some water\nto fill it with.");
      return undefined;
   }
   fillBucket();
}
function fillBucket()
{
   char.avatar.completeEvent("vampire_filledBucket");
   _root.pickedItem = bucketNum;
   _root.popup("getcard.swf");
}
function doSink(hit, p)
{
   if(hit != swimHit)
   {
      return undefined;
   }
   if(fillingMoat != true)
   {
      fillMoat();
   }
}
function reduceFlow()
{
   if(waterFlow > 0)
   {
      waterFlow--;
   }
   else if(waterFlow <= 0)
   {
      delete this.onEnterFrame;
      fountain.disable();
   }
}
function doPump()
{
   var _loc6_;
   if(char.currentHit != handlePlat)
   {
      if(this._rotation < 0)
      {
         _loc6_ = Math.sin(RAD_PER_DEG * this._rotation);
         this._rotation++;
         handlePlat._rotation = this._rotation;
         handlePlat._y = handlePlat.startY - handlePlat.wide * _loc6_;
      }
      return undefined;
   }
   var _loc4_ = char._x - this._x;
   var _loc2_ = char._y - this._y;
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc2_ * _loc2_);
   var _loc3_ = Math.cos(RAD_PER_DEG * this._rotation) * (_loc5_ / 100);
   this._rotation -= _loc3_;
   if(this._rotation <= -20)
   {
      this._rotation = -20;
   }
   else
   {
      fountain.enable();
      waterFlow += 2 * _loc3_ + 1.5;
      if(this._parent.onEnterFrame == null)
      {
         this._parent.onEnterFrame = reduceFlow;
      }
   }
   _loc6_ = Math.sin(RAD_PER_DEG * this._rotation);
   handlePlat._rotation = this._rotation;
   handlePlat._y = handlePlat.startY - handlePlat.wide * _loc6_;
}
function initMoat()
{
   moatClip.gotoAndStop(moatClip._totalframes);
   var _loc3_ = moatClip._y;
   var _loc4_ = swimHit._y - 48 - moatClip._y;
   topBitmap = new flash.display.BitmapData(moatClip._width,moatClip._height,true,0);
   botBitmap = new flash.display.BitmapData(moatClip._width,moatClip._height,true,0);
   var _loc2_ = this.createEmptyMovieClip("moatTop",this.getNextHighestDepth());
   _loc2_.attachBitmap(topBitmap,1,null,true);
   _loc2_._x = moatClip._x;
   _loc2_._y = moatClip._y;
   _loc2_.swapDepths(moatClip);
   _loc2_ = this.createEmptyMovieClip("moatBot",this.getNextHighestDepth());
   _loc2_.attachBitmap(botBitmap,1,null,true);
   _loc2_._x = moatClip._x;
   _loc2_._y = moatClip._y;
   if(char.avatar.checkEvent("vampire_filledMoat") == true)
   {
      bitmapMoat();
      moatClip.removeMovieClip();
      delete this.doSink;
      plat3.id = null;
   }
   else
   {
      moatClip._visible = false;
      moatClip.gotoAndStop(1);
      swimHit.id = null;
      swimHit._y = swimMaxY;
   }
}
function fillMoat()
{
   moatTop._visible = moatBot._visible = false;
   moatClip._visible = true;
   _root.takeClick._visible = true;
   panChar = fillView;
   char.mouseFollow = false;
   char.airControl = false;
   this.fillTimer = 0;
   this.fillingMoat = true;
   this.onEnterFrame = waitPan;
}
function waitPan()
{
   var _loc4_ = 320 - (_root.camera._x + fillView._x);
   var _loc3_ = 240 - (_root.camera._y + fillView._y);
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 180)
   {
      this.onEnterFrame = waitFill;
   }
}
function waitFill()
{
   if(fillTimer++ % 2 == 0)
   {
      moatClip.nextFrame();
      if(moatClip._currentframe == moatClip._totalframes)
      {
         swimHit._y = swimMinY;
         char.avatar.completeEvent("vampire_filledMoat");
         delete this.doSink;
         endPan();
         this.onEnterFrame = reduceFlow;
         return undefined;
      }
   }
   swimHit._y = swimMaxY + (swimMinY - swimMaxY) * (moatClip._currentframe / moatClip._totalframes);
   if(plat3.id == "hit" && swimHit._y + 20 < plat3._y)
   {
      plat3.id = null;
      swimHit.id = "hit";
   }
   if(waterFlow > 0)
   {
      waterFlow--;
      if(waterFlow <= 0)
      {
         fountain.disable();
      }
   }
   else if(fillTimer > 30 && moatClip._currentframe < 80 && pipe.flow <= 0)
   {
      delete this.onEnterFrame;
      endPan();
   }
}
function endPan()
{
   this.fillingMoat = false;
   if(plat3.id == null)
   {
      bitmapMoat();
   }
   panChar = char;
   _root.takeClick._visible = false;
}
function bitmapMoat()
{
   var _loc3_ = moatClip._y;
   var _loc1_ = swimHit._y - 48 - moatClip._y;
   var _loc2_ = new flash.geom.Matrix();
   _loc2_.ty = topBitmap.height - _loc1_;
   topBitmap.fillRect(topBitmap.rectangle,0);
   topBitmap.draw(moatClip,_loc2_);
   moatTop._y = moatClip._y - topBitmap.height + _loc1_;
   _loc2_.ty = - _loc1_;
   botBitmap.fillRect(botBitmap.rectangle,0);
   botBitmap.draw(moatClip,_loc2_);
   moatBot._y = moatClip._y + _loc1_;
   moatTop._visible = moatBot._visible = true;
   moatClip._visible = false;
}
function clickTarget()
{
   char.clickClipTarget(this);
}
function readGrave()
{
   _root.manualSay(char,this.graveText);
}
function initGraves()
{
   graveClick0.graveText = "\"R.I.P. Mr. Renfield\"";
   graveClick0.onPress = clickTarget;
   graveClick0.onRollOver = _root.useArrow;
   graveClick0.targetFunction = readGrave;
   graveClick1.graveText = "\"Quincy P. Morris, devoted friend.\"";
   graveClick1.onPress = clickTarget;
   graveClick1.onRollOver = _root.useArrow;
   graveClick1.targetFunction = readGrave;
   graveClick2.graveText = "This grave is so old,\nI can\'t make out what\nit says.";
   graveClick2.onPress = clickTarget;
   graveClick2.onRollOver = _root.useArrow;
   graveClick2.targetFunction = readGrave;
   graveClick3.graveText = "\"Here lies\nLucy Westenra.\"";
   graveClick3.onPress = clickTarget;
   graveClick3.onRollOver = _root.useArrow;
   graveClick3.targetFunction = readGrave;
}
baseGround = 1890;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CastleGrounds";
roomNo = 607;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
var RAD_PER_DEG = 0.017453292519943295;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var waterVx;
var waterVy;
var waterFlow;
var moatLevel;
var topBitmap;
var botBitmap;
var swimMinY = swimHit._y;
var swimMaxY = plat3._y;
