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
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 7489323, "closed", "sponsorbarbieggdog3", "sponsorcddog", "securitydog", "bald", "sponsorbarbieggdog4", 1, "sponsorcddog", 1, 1, 1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.onRollOver = _root.useArrow;
   char1.onRelease = function()
   {
      _root.manualSay(char, "Is this their idea\nof a security system?");
   };
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("moon_salernoTeleported"))
   {
      bgVector.rocket._visible = false;
      cockpitEntrance._visible = false;
      rocketPlat.id = null;
      _root.makeBackground();
   }
   char1.action("sleep");
   char1.sayFunction = function()
   {
      char1.action("sleep");
   };
   elevButton.onRollOver = _root.useArrow;
   elevButton.onRelease = OperateElevator;
}
function init2()
{
   savedCharEOF = char.onEnterFrame;
}
function OperateElevator() /*: 7 */
{
   if(!elevMoving)
   {
      if(!elevDown)
      {
         _root.takeClick._visible = true;
         panChar = elevator;
         com.greensock.TweenLite.to(elevator, 8, {_y: elevBottom, onUpdate: FixPlatform, onComplete: FinishElevator, delay: 1.5, ease: com.greensock.easing.Cubic.easeInOut});
      }
      else
      {
         com.greensock.TweenLite.to(elevator, 8, {_y: elevTop, onUpdate: FixPlatform, onComplete: FinishElevator, ease: com.greensock.easing.Cubic.easeInOut});
      }
      StartElevator();
      if(elevDown)
      {
         elevatorControls.gotoAndStop("up");
         elevDown = false;
      }
      else
      {
         elevatorControls.gotoAndStop("down");
         elevDown = true;
      }
      elevMoving = true;
   }
}
function FixPlatform()
{
   elevatorHit._y = elevator._y;
   if(char.currentHit == elevatorHit)
   {
      if(charRooted == true)
      {
         _root.trc("on elevator");
         char._y = elevatorHit._y;
      }
      else
      {
         delete char.onEnterFrame;
         char.avatar._rotation = 0;
         char.spin = 0;
         char.avatar.gotoAndPlay("stand");
         charRooted = true;
         _root.takeClick._visible = true;
      }
   }
}
function StartElevator()
{
   for(var _loc2_ = 1; _loc2_ <= 6; _loc2_++)
   {
      this["eHit" + _loc2_].id = null;
      this["eHit" + _loc2_].funcName = null;
   }
}
function FinishElevator()
{
   for(var _loc3_ = 1; _loc3_ <= 6; _loc3_++)
   {
      this["eHit" + _loc3_].id = "hit";
      this["eHit" + _loc3_].funcName = "platformHit";
   }
   _root.takeClick._visible = false;
   panChar = char;
   elevMoving = false;
   if(charRooted)
   {
      char.onEnterFrame = savedCharEOF;
      charRooted = false;
      _root.takeClick._visible = false;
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
baseGround = 2749;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Mission Control Int";
roomNo = 665;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char1.isCreature = true;
var elevDown = false;
var elevTop = 418;
var elevBottom = 2600;
var elevMoving = false;
var charRooted = false;
var savedCharEOF;
_root.loadSceneChars(1);
