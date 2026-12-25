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
   initEyeColor();
   SuitUp();
   if(char.avatar.checkEvent("moon_obeliskActivated"))
   {
      ObeliskUp();
      rover.setLoc(rover._x + 300, rover._y);
   }
   else
   {
      rover.myHook.enable();
      obeliskClick.onRollOver = _root.useArrow;
      obeliskClick.onPress = doTarget;
      obeliskClick.targetFunction = atObelisk;
      hit1.id = hit2.id = hit3.id = hit4.id = hit5.id = hit6.id = null;
   }
}
function init2()
{
   rover.desc = ["Rover", 629, 1814];
}
function doTarget()
{
   char.clickClipTarget(this);
}
function atObelisk()
{
   if(rover.myHook.isHeld == true)
   {
      _root.camera.scene.panChar = rover;
      rover.driveTo(rover._x + 300);
      rover.myHook.pull(obeliskClick._x, obeliskClick._y - 50);
      _root.camera.scene.onEnterFrame = waitRise;
      obeliskClick._visible = false;
      delete obeliskClick.onRollOver;
      delete obeliskClick.onPress;
      delete obeliskClick.targetFunction;
   }
   else
   {
      _root.manualSay(char, "It seems buried really\ndeep in the ground.");
   }
}
function waitRise()
{
   if(this.sceneHook._x > obeliskClick._x + obeliskClick._width / 2)
   {
      delete this.onEnterFrame;
      rover.retractHook();
   }
}
function tryRoverExit()
{
   return true;
}
function roverLoaded()
{
   _root.nextFrame();
}
function hookRetracted()
{
}
function driveDone()
{
   RaiseObelisk();
}
function RaiseObelisk()
{
   obelisk.play();
   panChar = camPointObelisk;
   this.onEnterFrame = function()
   {
      camPointObelisk._y -= 4;
   };
   _root.takeClick._visible = true;
}
function ActivateObelisks()
{
   char.avatar.completeEvent("moon_obeliskActivated");
   delete this.onEnterFrame;
   ActivateLaser();
   ObeliskUp();
}
function ActivateLaser()
{
   _global.setTimeout(Delegate.create(this, RefreshCamera), 2000);
}
function RefreshCamera()
{
   panChar = char;
   _root.takeClick._visible = false;
   if(!char.avatar.checkEvent("moon_obeliskEncountered"))
   {
      _root.manualSay(char, "What is that thing?\nI've never seen\nanything like it.");
   }
}
function ObeliskUp()
{
   obelisk.gotoAndStop("active");
   hit1.id = hit2.id = hit3.id = hit4.id = hit5.id = hit6.id = "hit";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   rover.loadMovie("scenes/islandMoon/assets/rover.swf");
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
baseGround = 924;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "HiddenObelisk";
roomNo = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
