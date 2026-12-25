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
   if(char._x < 1992)
   {
      Outside();
      HelmetOn();
   }
   else
   {
      Inside();
   }
   if(!char.avatar.checkEvent("moon_reachedMoon"))
   {
      radioSquak("You continue to surprise me, that was a textbook landing.  Now let's get to work and find Salerno.");
      char.avatar.completeEvent("moon_reachedMoon");
   }
}
function init2()
{
}
function Outside()
{
   gravity = 1.5;
   outside = true;
   delete airlock_exit.onRollOver;
   delete airlock_exit.onRelease;
   airlock_entrance.onRollOver = _root.useArrow;
   airlock_entrance.onRelease = function()
   {
      wall_enter.id = null;
      wall_enter.funcName = null;
      wall_exit.id = null;
      wall_exit.funcName = null;
      _root.takeClick._visible = true;
      airlock.door_enter.gotoAndPlay("open");
      airlock.pressureLight.play();
      char.clickClipTarget(airLock_mid);
      airLock_mid.targetFunction = function()
      {
         airlock.door_enter.gotoAndPlay("close");
         airlock.pressureLight.gotoAndPlay("repressurize");
      };
   };
}
function Inside()
{
   gravity = 1.5;
   outside = false;
   delete airlock_enter.onRollOver;
   delete airlock_enter.onRelease;
   airlock_exit.onRollOver = _root.useArrow;
   airlock_exit.onRelease = function()
   {
      wall_enter.id = null;
      wall_enter.funcName = null;
      wall_exit.id = null;
      wall_exit.funcName = null;
      _root.takeClick._visible = true;
      airlock.door_exit.gotoAndPlay("open");
      airlock.pressureLight.play();
      char.clickClipTarget(airLock_mid);
      airLock_mid.targetFunction = function()
      {
         airlock.door_exit.gotoAndPlay("close");
         airlock.pressureLight.gotoAndPlay("repressurize");
      };
   };
}
function Repressurized()
{
   if(outside == true)
   {
      airlock.door_exit.gotoAndPlay("open");
      char.clickClipTarget(airLock_inside);
      airLock_inside.targetFunction = function()
      {
         airlock.door_exit.gotoAndPlay("close");
         _root.takeClick._visible = false;
         wall_enter.id = "hit";
         wall_enter.funcName = "wallHit";
         wall_exit.id = "hit";
         wall_exit.funcName = "wallHit";
      };
      HelmetOff();
      Inside();
   }
   else
   {
      airlock.door_enter.gotoAndPlay("open");
      char.clickClipTarget(airLock_outside);
      airLock_outside.targetFunction = function()
      {
         airlock.door_enter.gotoAndPlay("close");
         _root.takeClick._visible = false;
         wall_enter.id = "hit";
         wall_enter.funcName = "wallHit";
         wall_exit.id = "hit";
         wall_exit.funcName = "wallHit";
      };
      HelmetOn();
      Outside();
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
baseGround = 1434;
gravity = 0.8;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Landing Site";
roomNo = 666;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var outside = false;
