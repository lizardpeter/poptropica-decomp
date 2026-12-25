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
   if(!char.avatar.checkItem(noteBookNum))
   {
      sNotebook.onRollOver = _root.useArrow;
      sNotebook.onRelease = function()
      {
         char.clickClipTarget(sNotebook);
         sNotebook.targetFunction = function()
         {
            delete sNotebook.onRollOver;
            delete sNotebook.onRelease;
            _root.pickedItem = noteBookNum;
            _root.popup("getcard.swf");
            char.avatar.getItem(noteBookNum);
            sNotebook._visible = false;
         };
      };
   }
   else
   {
      sNotebook._visible = false;
   }
   compTerm.onRollOver = _root.useArrow;
   compTerm.onRelease = function()
   {
      char.clickClipTarget(compTerm);
      compTerm.targetFunction = function()
      {
         _root.popup("Moon/computer.swf", true, true, false);
      };
   };
   if(!char.avatar.checkItem(photoAlbumNum))
   {
      albumHit.onRollOver = _root.useArrow;
      albumHit.onRelease = function()
      {
         char.clickClipTarget(albumHit);
         albumHit.targetFunction = function()
         {
            delete albumHit.onRollOver;
            delete albumHit.onRelease;
            _root.pickedItem = photoAlbumNum;
            _root.popup("getcard.swf");
            char.avatar.getItem(photoAlbumNum);
         };
      };
   }
   mapHit.onRollOver = _root.useArrow;
   mapHit.onRelease = function()
   {
      _root.popup("Moon/map.swf", true, true, false);
      rrNum = 0;
      radioSquak("Salerno's on a wild goose chase. Her suit should be sending a tracking signal.");
   };
   arcades.onRollOver = _root.useArrow;
   arcades.onRelease = function()
   {
      _root.manualSay(char, "Looks like fun!\nBut I have a job to do.");
   };
   treadButton.onRollOver = _root.useArrow;
   treadButton.onRelease = function()
   {
      if(treadState == 0)
      {
         treadMill.play();
         treadState++;
      }
      else if(treadState == 1)
      {
         treadMill.gotoAndPlay("speedUp");
         treadState++;
      }
      else
      {
         treadMill.gotoAndPlay("shutDown");
         treadState = 0;
      }
   };
   gyroHit.onRollOver = _root.useArrow;
   gyroHit.onRelease = function()
   {
      char.clickClipTarget(gyro);
      _root.takeClick._visible = true;
      gyro.targetFunction = function()
      {
         revs = 1;
         gyro.innerRing.char._visible = true;
         char._visible = false;
         gyro.play();
      };
   };
   gyro.innerRing.init();
}
function init2()
{
   tread.speed = 0;
   gyro.innerRing.char._visible = false;
}
function LeaveGyro()
{
   _root.takeClick._visible = false;
   revs = 0;
   gyro.innerRing.char._visible = false;
   char._visible = true;
   char.action("dizzy");
}
function radioOver()
{
   if(rrNum == 0)
   {
      radioSquak("Find the locator device in one of the lunar facilities, and it will lead you to her.");
   }
   rrNum++;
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
baseGround = 1835;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Barracks";
roomNo = 667;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var rrNum = 0;
var treadState = 0;
var revs = 0;
