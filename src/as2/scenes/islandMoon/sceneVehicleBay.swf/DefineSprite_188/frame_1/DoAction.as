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
function init()
{
   initMirrors();
   initSun();
   if(char.avatar.checkItem(manualNum) == true)
   {
   }
   else
   {
      locker.onRollOver = _root.useArrow;
      locker.targetFunction = openLocker;
      locker.onPress = doClick;
   }
   doorCtrl = new DoorSystem(door1, door2);
   if(char.avatar.checkEvent("moon_vehicleDoorOpen"))
   {
      if(char._x > door1._x)
      {
         doorCtrl.openDoor(door2);
      }
      doorLever.isStuck = false;
      this.onEnterFrame = watchDoors;
   }
   else
   {
      doorLever.isStuck = true;
   }
   if(char._x < door1._x)
   {
      inSpace = true;
      HelmetOn();
      leftExit.desc = ["Rover", 3385, 3481];
      leftExit.labelText = "GO LEFT";
      leftExit.angle = 0;
      rover.doHide();
   }
   else
   {
      inSpace = false;
      leftExit._visible = false;
   }
   canvas = this.createEmptyMovieClip("canvas", this.getNextHighestDepth());
   canvas._x = canvas._y = 0;
   fg.swapDepths(canvas);
   this.createEmptyMovieClip("charTarget", this.getNextHighestDepth());
   if(char.avatar.checkEvent("moon_roverCharged") == true)
   {
      isCharged = true;
   }
   else
   {
      isCharged = false;
   }
   charging = false;
}
function init2()
{
   exitBarracks.labelText = "EXIT";
   exitBarracks.desc = ["LandingSite", 2858, 1396];
   exitBarracks.angle = 360;
   updateShield();
}
function openLocker()
{
   delete locker.onRollOver;
   delete locker.onPress;
   _root.pickedItem = manualNum;
   char.avatar.getItem(manualNum);
   _root.popup("getcard.swf");
}
function doClick()
{
   char.clickClipTarget(this);
}
function clickPanel()
{
   shield.doMove();
}
function tryRoverExit()
{
   if(door2.isOpen == false)
   {
      _root.manualSay(char, "I can't leave yet. The airlock\nis still closed.");
   }
   else
   {
      rover.driveTo((door1._x + door2._x) / 2, true);
   }
   return false;
}
function roverLoaded()
{
   _root.nextFrame();
}
function batteryCharged()
{
   isCharged = true;
   _root.takeClick._visible = false;
   panChar = char;
}
function mirrorMoved()
{
   if(isCharged == false && charging == true)
   {
      rover.startCharge(0.02);
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.airControl = false;
      panChar = rover;
   }
}
function leverTurned()
{
   doorCtrl.doToggle();
}
function watchDoors()
{
   if(char._x > door2._x)
   {
      if(inSpace == true)
      {
         HelmetOff();
         inSpace = false;
      }
      return;
   }
   else if(char._x < door1._x)
   {
      return;
   }
   if(inSpace == false)
   {
      inSpace = true;
      HelmetOn();
   }
   if(door1.isOpen == false && Math.abs(char._x - door1._x) < 180)
   {
      doorCtrl.openDoor(door1);
   }
   else if(door2.isOpen == false && Math.abs(char._x - door2._x) < 180)
   {
      doorCtrl.openDoor(door2);
   }
}
function initSun()
{
   leftRay1 = new Ray(shield.xmin, shield._y + 22, SUN_COS, SUN_SIN);
   leftRay2 = new Ray(shield._x, shield._y + 22, SUN_COS, SUN_SIN);
   rightRay1 = new Ray(shield._x + shield._width, shield._y + 22, SUN_COS, SUN_SIN);
   rightRay2 = new Ray(shield.xmax + shield._width, shield._y + 22, SUN_COS, SUN_SIN);
   leftPanel.onRollOver = rightPanel.onRollOver = _root.useArrow;
   leftPanel.onPress = rightPanel.onPress = doClick;
   leftPanel.targetFunction = rightPanel.targetFunction = clickPanel;
   var _loc2_ = rover.solarPanel;
   panelRay = new Ray(rover._x + _loc2_._x, rover._y + _loc2_._y, -1, 0);
}
function initMirrors()
{
   mirror2._xscale = -100;
   mirror2.update();
   mirrors = [mirror1, mirror2, mirror3];
}
function updateShield()
{
   leftRay2.x = shield._x;
   rightRay1.x = shield._x + shield._width;
   var _loc1_ = rightRay2.x - rightRay1.x;
   if(Math.abs(_loc1_) < 10)
   {
      canvas.clear();
      if(Math.abs(_loc1_) >= 4)
      {
         drawRays(rightRay1, rightRay2, 600);
      }
   }
   else
   {
      updateRays();
      drawRays(rightRay1, rightRay2, 600);
   }
   _loc1_ = leftRay2.x - leftRay1.x;
   if(Math.abs(_loc1_) > 4)
   {
      drawRays(leftRay1, leftRay2, 600);
   }
}
function updateRays()
{
   var _loc4_ = rightRay1;
   var _loc3_ = rightRay2;
   var _loc5_ = [];
   var _loc1_ = undefined;
   var _loc11_ = undefined;
   var _loc10_ = undefined;
   for(var _loc2_ = mirrors.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = mirrors[_loc2_].testHit(_loc4_, _loc3_);
      if(_loc1_ == null)
      {
         break;
      }
      _loc4_ = _loc1_.high;
      _loc3_ = _loc1_.low;
      _loc5_.push(_loc1_);
   }
   drawGrps(_loc5_);
   if(isCharged == true)
   {
      charging = false;
      return;
   }
   if(_loc1_ != null)
   {
      _loc6_ = rover.solarPanel;
      _loc8_ = _loc4_.getT(panelRay);
      _loc7_ = _loc3_.getT(panelRay);
      if(_loc8_ > _loc7_)
      {
         _loc9_ = _loc7_;
         _loc7_ = _loc8_;
         _loc8_ = _loc9_;
      }
      if(_loc8_ > _loc6_._width / 2 || _loc7_ < -_loc6_._width / 2)
      {
         rover.stopCharge();
         return;
      }
      if(_loc8_ < -_loc6_._width / 2)
      {
         _loc8_ = -_loc6_._width / 2;
      }
      if(_loc7_ > _loc6_._width / 2)
      {
         _loc7_ = _loc6_._width / 2;
      }
      if(isCharged == false)
      {
         charging = true;
      }
   }
   else
   {
      charging = false;
   }
}
function drawGrps(rayGroups)
{
   canvas.clear();
   var _loc7_ = new flash.geom.Matrix();
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   var _loc6_ = rayGroups.length;
   var _loc4_ = 1000;
   for(var _loc3_ = 0; _loc3_ < _loc6_; _loc3_++)
   {
      _loc1_ = rayGroups[_loc3_].low;
      _loc2_ = rayGroups[_loc3_].high;
      if(_loc3_ + 1 < _loc6_)
      {
         _loc4_ = rayGroups[_loc3_ + 1].d;
      }
      else
      {
         _loc4_ = 600;
      }
      _loc7_.createGradientBox(_loc4_ / 2, 2 * GBOX, Math.atan2(_loc1_.sin, _loc1_.cos), (_loc1_.x + _loc2_.x) / 2 + GBOX * (_loc1_.cos - 1), (_loc1_.y + _loc2_.y) / 2 + GBOX * (_loc1_.sin - 1));
      canvas.beginGradientFill("linear", COLORS, ALPHAS, RATIOS, _loc7_, "pad");
      canvas.moveTo(_loc2_.x, _loc2_.y);
      canvas.lineTo(_loc2_.x + _loc4_ * _loc2_.cos, _loc2_.y + _loc4_ * _loc2_.sin);
      canvas.lineTo(_loc1_.x + _loc4_ * _loc1_.cos, _loc1_.y + _loc4_ * _loc1_.sin);
      canvas.lineTo(_loc1_.x, _loc1_.y);
      canvas.endFill();
   }
}
function drawRays(r1, r2, d)
{
   var _loc4_ = new flash.geom.Matrix();
   _loc4_.createGradientBox(2 * GBOX, 2 * GBOX, Math.atan2(r1.sin, r1.cos), (r1.x + r2.x) / 2 + GBOX * (r1.cos - 1), (r1.y + r2.y) / 2 + GBOX * (r1.sin - 1));
   canvas.beginGradientFill("linear", COLORS, ALPHAS, RATIOS, _loc4_, "pad");
   canvas.moveTo(r2.x, r2.y);
   canvas.lineTo(r2.x + d * r2.cos, r2.y + d * r2.sin);
   canvas.lineTo(r1.x + d * r1.cos, r1.y + d * r1.sin);
   canvas.lineTo(r1.x, r1.y);
   canvas.endFill();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   rover.loadMovie("scenes/islandMoon/assets/rover.swf");
}
function radioOver()
{
   switch(rrNum)
   {
      case 0:
         radioSquak("You can probably unjam the door using the computer's facility controls in the crew barracks.");
         rrNum++;
         break;
      case 1:
         if(!char.avatar.checkItem(manualNum))
         {
            radioSquak("To access the controls, you will need to find the GatOS operator's manual somewhere in this facility.  Try to find it!");
         }
         else
         {
            radioSquak("That GatOS operator's manual you found will come in handy accessing the computer's facility controls.");
         }
         rrNum++;
         break;
   }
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
baseGround = 1357;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Crew Vehicle Bay";
roomNo = 668;
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var SUN_ANGLE = 137;
var SUN_COS = Math.cos(RAD_PER_DEG * SUN_ANGLE);
var SUN_SIN = Math.sin(RAD_PER_DEG * SUN_ANGLE);
var COLORS = [16777194, 16711603, 16777210];
var ALPHAS = [10, 50, 10];
var RATIOS = [0, 80, 255];
var GBOX = 500;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var leftRay1;
var leftRay2;
var rightRay1;
var rightRay2;
var inSpace;
var doorCtrl;
var mirrors;
var panelRay;
var canvas;
var isCharged;
var charging;
var rrNum = 0;
