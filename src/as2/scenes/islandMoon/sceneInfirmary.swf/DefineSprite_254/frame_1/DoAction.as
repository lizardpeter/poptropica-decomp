function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandMoon/assets/sharedContent.swf");
}
function initEyeColor()
{
   cookie = char.avatar.FunBrain_so.data;
   if(cookie.userData.moonData.eyeColor)
   {
      _root.trc("SO COOKIE: " + cookie.userData.moonData.eyeColor);
      EyeColor(cookie.userData.moonData.eyeColor, true);
   }
   eyeColorNum = cookie.userData.moonData.eyeColor;
}
function radioSquak($message)
{
   radioPopup.show(playerLook, $message);
}
function SuitUp()
{
   char.avatar.facialFrame = "lc_astronaut";
   char.avatar.overshirtFrame = "lc_astronaut2";
   char.avatar.pantsFrame = "directord";
   char.avatar.overpantsFrame = 1;
   char.avatar.marksFrame = "lc_astronaut";
   char.avatar.packFrame = "lc_astronaut";
   char.avatar.savePartsToSO();
   char.avatar.loadPart("facial", "lc_astronaut");
   char.avatar.loadPart("overshirt", "lc_astronaut2");
   char.avatar.loadPart("pants", "directord");
   char.avatar.loadPart("overpants", 1);
   char.avatar.loadPart("marks", "lc_astronaut");
   char.avatar.loadPart("pack", "lc_astronaut");
}
function HelmetOn()
{
   SuitUp();
}
function HelmetOff()
{
   char.avatar.facialFrame = "lc_mic";
   char.avatar.savePartsToSO();
   char.avatar.loadPart("facial", "lc_mic");
}
function EyeColor($colorNum, $instant) /*: 6 5 4 */
{
   if($instant == false)
   {
      cookie = char.avatar.FunBrain_so.data;
      if(!cookie.userData)
      {
         cookie.userData = new Object();
      }
      if(!cookie.userData.moonData)
      {
         cookie.userData.moonData = new Object();
      }
      cookie.userData.moonData.eyeColor = $colorNum;
      char.avatar.setUserField("moonData", cookie.userData.moonData);
      cookie.MOON_eyeColor = cookie.userData.moonData.eyeColor;
   }
   var _loc2_ = undefined;
   switch($colorNum)
   {
      case 1:
         _loc2_ = 11356758;
         break;
      case 2:
         _loc2_ = 11366436;
         break;
      case 3:
         _loc2_ = 0;
         break;
      case 4:
         _loc2_ = 6004322;
         break;
      case 5:
         _loc2_ = 5992665;
         break;
      case 6:
         _loc2_ = 9785049;
         break;
   }
   if($instant == false)
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils, 1, {tint: _loc2_});
   }
   else
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils, 0, {tint: _loc2_});
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   initEyeColor();
   if(char._x < 10)
   {
      degrees = 160;
   }
   char._x = 320;
   char._y = 1205;
   setExit();
   setRotatingRoom();
   setHose();
   setVents();
   if(char.avatar.checkItem(deviceNum))
   {
      gotDevice = true;
      rotatingBG.beepWaves._visible = false;
      rotatingBG.deviceAnimation._visible = false;
   }
   if(!char.avatar.checkEvent("moon_bioDoorOpen"))
   {
      char.avatar.completeEvent("moon_bioDoorOpen");
      rotatingBG.openDoor._visible = false;
   }
   else
   {
      rotatingBG.openDoor._visible = true;
   }
}
function init2()
{
   if(!gotDevice)
   {
      radioSquak("The locator for Salerno's tracking device must be in here somewhere. See if you can find it.");
   }
}
function setExit()
{
   rotatingBG.exitClick.onRelease = function()
   {
      char.clickClipTarget(exitTarget);
   };
   exitTarget.targetFunction = function()
   {
      char.exitRoom(rotatingBG.exitClick);
   };
   rotatingBG.exitClick2.onRelease = function()
   {
      char.clickClipTarget(exitTarget2);
   };
   exitTarget2.targetFunction = function()
   {
      char.exitRoom(rotatingBG.exitClick2);
   };
}
function setRotatingRoom()
{
   setRotatingHits();
   onEnterFrame = rotateRoom;
}
function setRotatingHits()
{
   for(var _loc2_ in this)
   {
      hit = this[_loc2_];
      if(hit.id == "hit")
      {
         hitsArray.push(hit);
         hit.dx = hit._x - bx;
         hit.dy = hit._y - by;
         hit.radius = Math.sqrt(hit.dx * hit.dx + hit.dy * hit.dy);
         hit.dr = Math.atan2(hit.dy, hit.dx);
         hit.degrees = hit._rotation;
      }
   }
}
function rotateRoom()
{
   dx = char._x - rightLimit / 2;
   char._x -= dx;
   if(char._y < 100)
   {
      char._y = 100;
      char.vSpeed = 0;
   }
   degrees += dx / (char._y / 50);
   radians = 3.141592653589793 * degrees / 180;
   rotatingBG._rotation = degrees;
   for(i = 0; i < hitsArray.length; i++)
   {
      hit = hitsArray[i];
      hit._x = bx + hit.radius * Math.cos(radians + hit.dr);
      hit._y = by + hit.radius * Math.sin(radians + hit.dr);
      hit._rotation = degrees + hit.degrees;
      hit.charDX = hit._x - char._x;
      hit.charDY = hit._y - char._y;
      if(Math.abs(hit.charDX) < 500 && Math.abs(hit.charDY) < 500)
      {
         hit.id = "hit";
      }
      else
      {
         hit.id = null;
      }
   }
}
function setHose()
{
   rotatingBG.hoseWinder.swapDepths(100);
   rotatingBG.hoseWinder.hoseCoil.by = rotatingBG.hoseWinder.hoseCoil._y;
   rotatingBG.hose.onRollOver = _root.useArrow;
   rotatingBG.hose.onRelease = function()
   {
      char.clickClipTarget(hoseTarget);
   };
   hoseTarget.targetFunction = function()
   {
      setDrawHose();
   };
}
function setDrawHose()
{
   rotatingBG.hoseBMD = new flash.display.BitmapData(bgSize, bgSize, true, 16777215);
   rotatingBG.createEmptyMovieClip("hoseDrawingBM", 10);
   rotatingBG.hoseDrawingBM.attachBitmap(rotatingBG.hoseBMD, 1, "auto", true);
   rotatingBG.hoseDrawingBM._x = rotatingBG.bg._x;
   rotatingBG.hoseDrawingBM._y = rotatingBG.bg._y;
   rotatingBG.createEmptyMovieClip("hoseDrawing", 11);
   rotatingBG.hoseDrawing._x = rotatingBG.bg._x;
   rotatingBG.hoseDrawing._y = rotatingBG.bg._y;
   rcLastX = rcMidX = rcLastMidX = rotatingBG.hose._x - rotatingBG.hoseDrawingBM._x;
   rcLastY = rcMidX = rcLastMidY = rotatingBG.hose._y - rotatingBG.hoseDrawingBM._y;
   hoseT = 0;
   usedHose = 0;
   rotatingBG.hoseDrawing.onEnterFrame = drawHose;
   rotatingBG.hoseWinder.hoseCoil.t = 0;
   rotatingBG.hoseWinder.hoseCoil._y = rotatingBG.hoseWinder.hoseCoil.by;
   rotatingBG.hoseWinder.hoseCoil._yscale = 100;
   rotatingBG.hoseWinder.hoseCoil.onEnterFrame = doCoil;
   rotatingBG.hoseWinder.hoseEnd._visible = false;
   rotatingBG.createEmptyMovieClip("hoseNozzle", 101);
   rotatingBG.hoseNozzle._x = rotatingBG.bg._x;
   rotatingBG.hoseNozzle._y = rotatingBG.bg._y;
   rotatingBG.hoseNozzle.attachMovie("HoseNozzle", "nozzle", 1);
   holdingHose = true;
}
function doCoil()
{
   this.t += (Math.abs(char.speed) + Math.abs(char.vSpeed)) / 20;
   this._y = this.by + 2 * Math.sin(this.t);
   this._yscale = 100 - usedHose / maxHose * 58;
}
function drawHose()
{
   rcX = getRotatedCoordinates()[0];
   rcY = getRotatedCoordinates()[1];
   rcDX = rcX - rcLastX;
   rcDY = rcY - rcLastY;
   rcD = Math.sqrt(rcDX * rcDX + rcDY * rcDY);
   if(rcD > 100 && !char.jumping)
   {
      drawingHose = true;
      usedHose += rcD;
   }
   else
   {
      drawingHose = false;
   }
   rcMidX = (rcLastX + rcX) / 2;
   rcMidY = (rcLastY + rcY) / 2;
   this.clear();
   this.lineStyle(12, 5646375, 100, false, "normal", "none");
   this.moveTo(rcLastMidX, rcLastMidY);
   this.curveTo(rcLastX, rcLastY, rcMidX, rcMidY);
   this.lineStyle(10, 11555151, 100, false, "normal", "none");
   this.moveTo(rcLastMidX, rcLastMidY);
   this.curveTo(rcLastX, rcLastY, rcMidX, rcMidY);
   this.lineStyle(4, 16777215, 20, false, "normal", "none");
   this.moveTo(rcLastMidX, rcLastMidY);
   this.curveTo(rcLastX, rcLastY, rcMidX, rcMidY);
   if(drawingHose)
   {
      rcLastMidX = rcMidX;
      rcLastMidY = rcMidY;
      rcLastX = rcX;
      rcLastY = rcY;
      rotatingBG.hoseBMD.draw(this);
   }
   if(char.mouseFollow)
   {
      usingHose = false;
   }
   if(!usingHose && usedHose > maxHose)
   {
      _root.manualSay(char, "I'm out of hose.\nI'll have to wind it\nup and try again.");
      delete this.onEnterFrame;
      holdingHose = false;
      if(!char.jumping)
      {
         rotatingBG.hoseNozzle.nozzle._x = rcMidX;
         rotatingBG.hoseNozzle.nozzle._y = rcMidY;
         rotatingBG.hoseNozzle.nozzle._rotation = -rotatingBG._rotation + 90 - char.dir * 90;
         return;
      }
   }
   handOffsetX = -char.charScale * 0.01 * char.dir * (char.avatar._x + 0.36 * char.avatar.hand2._x);
   handOffsetY = char.charScale * 0.01 * (char.avatar._y + 0.36 * char.avatar.hand2._y);
   rcX2 = getRotatedCoordinates(handOffsetX, handOffsetY)[0];
   rcY2 = getRotatedCoordinates(handOffsetX, handOffsetY)[1];
   this.lineStyle(12, 5646375, 100, false, "normal", "none");
   this.moveTo(rcMidX, rcMidY);
   this.curveTo(rcX, rcY, rcX2, rcY2);
   this.lineStyle(10, 11555151, 100, false, "normal", "none");
   this.moveTo(rcMidX, rcMidY);
   this.curveTo(rcX, rcY, rcX2, rcY2);
   this.lineStyle(4, 16777215, 20, false, "normal", "none");
   this.moveTo(rcMidX, rcMidY);
   this.curveTo(rcX, rcY, rcX2, rcY2);
   rotatingBG.hoseNozzle.nozzle._x = rcX2;
   rotatingBG.hoseNozzle.nozzle._y = rcY2;
   rotatingBG.hoseNozzle.nozzle._rotation = -rotatingBG._rotation + 90 - char.dir * 30;
}
function getRotatedCoordinates(extraXOffset, extraYOffset) /*: 6 5 4 */
{
   if(extraXOffset == undefined)
   {
      extraXOffset = 0;
   }
   if(extraYOffset == undefined)
   {
      extraYOffset = 0;
   }
   var _loc2_ = char._y - rotatingBG._y + extraYOffset;
   var _loc1_ = -radians + 1.5707963267948966;
   _loc1_ += Math.atan2(extraXOffset, _loc2_);
   var _loc3_ = new Array(_loc2_ * Math.cos(_loc1_) - rotatingBG.hoseDrawingBM._x, _loc2_ * Math.sin(_loc1_) - rotatingBG.hoseDrawingBM._y);
   return _loc3_;
}
function setVents()
{
   for(i = 1; i <= 4; i++)
   {
      vent = rotatingBG["vent" + i];
      ventTarget = this["vent" + i + "Target"];
      vent.num = i;
      vent.onRollOver = _root.useArrow;
      vent.ventTarget = ventTarget;
      ventTarget.blowEffect = rotatingBG["blowEffect" + i];
      ventTarget.blowEffect.num = i;
      vent.onRelease = clickVent;
      ventTarget.targetFunction = reachVent;
      ventTarget.blowEffect.completeFunction = completeVent;
   }
}
function clickVent()
{
   if(this.num == 3 && !gotDevice)
   {
      _root.manualSay(char, "There's a beeping noise coming\nfrom deep inside this vent.");
   }
   else if(holdingHose)
   {
      if(this.ventTarget == undefined)
      {
         _root.manualSay(char, "I can't hold the\nhose that high.");
      }
      else
      {
         usingHose = true;
         char.clickClipTarget(this.ventTarget);
      }
   }
   else
   {
      _root.manualSay(char, "It looks like a vent.");
   }
}
function reachVent()
{
   _root.takeClick._visible = true;
   char._xscale = char.charScale;
   char.action("readstart");
   this.blowEffect.turnOn();
}
function completeVent()
{
   char.charState = null;
   if(this.num == 4 && !gotDevice)
   {
      dropDevice();
   }
   else
   {
      _root.takeClick._visible = false;
      _root.manualSay(char, "That didn't accomplish anything.");
   }
}
function dropDevice()
{
   gotDevice = true;
   rotatingBG.beepWaves._visible = false;
   rotatingBG.deviceAnimation.play();
   char._xscale = -char.charScale;
}
function getDevice()
{
   _root.takeClick._visible = false;
   char.avatar.getItem(deviceNum);
   _root.pickedItem = deviceNum;
   _root.popup("getcard.swf");
   rotatingBG.deviceAnimation._visible = false;
}
medalNum = 1029;
gingerAleNum = 470;
radioHeadsetNum = 471;
noteBookNum = 472;
photoAlbumNum = 473;
manualNum = 474;
gravityBootsNum = 475;
deviceNum = 476;
keyCardNum = 477;
alienCodesNum = 478;
loadSharedContent();
_root.createEmptyMovieClip("dContainer", _root.getNextHighestDepth());
var slaytonLook = "1,16506827,16106581,13152930,70,1,1,hillary,4,lc_slayton,lc_slayton,69,1,1,lc_mic,1,1,none:";
var turingLook = "1,16703704,10066329,13349804,66,1,oldsherpa,lc_alan,4,lc_alan,9,131,1,1,1,1,1,none:";
var playerLook = new entity.character.Look();
if(!thisIsMissionControl)
{
   var look = slaytonLook.split(",");
}
else
{
   var look = turingLook.split(",");
}
playerLook.__set__fullLook(look);
var radioPopup = new CharacterDialog(_root.dContainer, "popups/Moon/dialog.swf");
var _eventManager = new EventManager();
radioPopup.hideWait = 3000;
_eventManager.add(_root.camera.scene.radioPopup, "RadioDialog", "Complete", Delegate.create(this, radioOver));
trace("EventManager :: " + _eventManager);
var eyeColorNum;
baseGround = 1205;
gravity = 1;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Infirmary";
roomNo = 670;
dx = 0;
degrees = 90;
radians = 0;
bx = rotatingBG._x;
by = rotatingBG._y;
hitsArray = new Array();
maxHose = 5000;
rotatingBC.bg._x = rotatingBG.bgVector._x;
rotatingBC.bg._y = rotatingBG.bgVector._y;
bgSize = Math.floor(rotatingBG.bgVector.sizeGuide._width);
rotatingBG.useSmoothing = true;
_root.makeBackground(rotatingBG.bgVector, rotatingBG, rotatingBG.bg, bgSize, bgSize);
rotatingBG.swapDepths(bg);
_root.loadSceneChars(0);
