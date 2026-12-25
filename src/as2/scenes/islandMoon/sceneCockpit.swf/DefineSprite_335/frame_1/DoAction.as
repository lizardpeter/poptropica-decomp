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
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 14150857, 0, "squint", 355, "lc_sickastro", "lc_mic2", 1, 1, "directord", 1, "lc_helmet", "lc_astronaut", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.interaction = "phrase";
   char1.talkyText = "Ugh...\nI don't feel so well...";
   doorWall.id = null;
   doorWall.funcName = null;
   screen._visible = false;
   spareMic.squak._visible = false;
   spareMic.onRollOver = _root.useArrow;
   spareMic.onRelease = function()
   {
      _root.manualSay(char, "A spare mic to mission control.");
   };
}
function init2()
{
   cockPitLights._visible = false;
}
function UseGingerAle()
{
   useGingerAle = false;
   _root.takeClick._visible = true;
   char.clickClipTarget(charPoint1);
   charPoint1.targetFunction = function()
   {
      char._xscale = -100;
      _root.manualSay(char, "Here, I think this might help.");
      char.sayFunction = ApplyGingerAle;
   };
}
function ApplyGingerAle() /*: 5 */
{
   function UpdateChar()
   {
      _root.trc(skinColor.color);
      char1.avatar.changeSkinColor(skinColor.color);
      char1.avatar.setColors();
   }
   var skinColor = {color: 14150857};
   delete char.sayFunction;
   _root.manualSay(char1, "*Burp*");
   com.greensock.TweenMax.to(skinColor, 2, {hexColors: {color: 16111505}, onUpdate: UpdateChar});
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Ahh, I am starting to feel better!");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "You're a life saver.\nI've never been in space before.\nI guess I am a little nervous.");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "Glad I could help.");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "If you wouldn't mind\ndoing me one more favor;\ncould you hold this for a second?");
               char1.sayFunction = function()
               {
                  char.avatar.loadPart("item", "lc_helmet");
                  char1.avatar.loadPart("item", "");
                  _root.manualSay(char1, "I think I, uh,\nleft my wallet in the car.");
                  char1.sayFunction = function()
                  {
                     delete char1.sayFunction;
                     delete char.sayFunction;
                     char1.clickClipTarget(charPoint2);
                     char1.reachedTargetFunction = function()
                     {
                        char1._visible = false;
                        hatch.play();
                        char._xscale = 100;
                        _root.manualSay(char, "Hey!");
                     };
                  };
               };
            };
         };
      };
   };
}
function StartLaunch()
{
   _root.takeClick._visible = false;
   console.gotoAndStop(2);
   screen._visible = true;
   greenLight.play();
   doorWall.id = "hit";
   doorWall.funcName = "wallAngleHit";
   retractor.play();
   exit._visible = false;
   cockPitLights._visible = true;
   spareMic.squak._visible = true;
   spareMic.onRelease = function()
   {
      char.clickClipTarget(spareMic);
      spareMic.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char.avatar.loadPart("facial", "lc_mic");
         spareMic._visible = false;
         radioSquak("It seems Hatcher's had a case of the jitters and won't be coming back. Luckily, you seem to be a perfect replacement to fly the mission.");
      };
   };
}
function MainEngineStart()
{
   fx.FullScreen.shake(true, this, [-5, 5], 0.05, false);
   console.gotoAndStop(3);
}
function radioOver()
{
   switch(rrNum)
   {
      case 0:
         _root.manualSay(char, "Me?!\nI don't know how to fly a spaceship!");
         char.sayFunction = function()
         {
            delete char.sayFunction;
            radioSquak("Oh, it isn't much harder than flying a jumbo jet. Stay calm and follow our instructions.");
         };
         break;
      case 1:
         MainEngineStart();
         radioSquak("You might want to strap yourself in. This could be a bumpy ride.");
         break;
      case 2:
         _root.takeClick._visible = false;
         chairHit.onRollOver = _root.useArrow;
         chairHit.onRelease = function()
         {
            char.clickClipTarget(chairHit);
            chairHit.targetFunction = function()
            {
               char.avatar.completeEvent("moon_rocketLaunched");
               _root.popup("Moon/cockpitLaunch.swf", true, true, true);
            };
         };
         break;
   }
   rrNum++;
}
function continueAsMember()
{
   _root.takeClick._visible = false;
   chairHit.onRollOver = _root.useArrow;
   chairHit.onRelease = function()
   {
      char.clickClipTarget(chairHit);
      chairHit.targetFunction = function()
      {
         char.avatar.completeEvent("moon_rocketLaunched");
         _root.popup("Moon/cockpitLaunch.swf", true, true, true);
      };
   };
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
baseGround = 427;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 500;
sizeGuide._visible = false;
roomName = "Moon Cockpit";
roomNo = 665;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
_root.loadSceneChars(1);
var useGingerAle = true;
var rrNum = 0;
