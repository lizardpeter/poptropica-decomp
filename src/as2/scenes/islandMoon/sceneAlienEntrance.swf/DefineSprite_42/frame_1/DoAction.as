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
   char1.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 4536617, "open", 19, "bags", "lc_astronaut", "sears3", "lc_salerno", "lc_salerno", "lc_astronaut", "shovel", 1, 1);
   char1.avatar.nextFrame();
   rover.loadMovie("scenes/islandMoon/assets/rover.swf");
}
function roverLoaded()
{
   _root.nextFrame();
}
function init()
{
   initEyeColor();
   SuitUp();
   if(char.avatar.checkEvent("moon_alienBaseOpened"))
   {
      setOpenedHole();
   }
   else
   {
      setStart();
   }
}
function init2()
{
   rover.desc = ["Rover", 2171, 2800];
}
function setStart()
{
   holeExit._visible = false;
   _root.convertToBitmap(holeCover, false);
   onEnterFrame = function()
   {
      if(char._x < 680)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char.clickClipTarget(walkTarget1);
      }
   };
   walkTarget1.targetFunction = function()
   {
      _root.manualSay(char, "Well, this is where the\nlights cross. What now?");
      char.sayFunction = function()
      {
         char._xscale = -char.charScale;
         panChar = char1;
         char1.clickClipTarget(walkTarget2);
         char1.canRun = true;
         char1.maxSpeed = 8;
      };
   };
   char1.reachedTargetFunction = function()
   {
      char1._xscale = char1.charScale;
      _root.manualSay(char1, "You did it! You're not\nstill going to take\nme home, are you?");
      char1.sayFunction = function()
      {
         _root.manualSay(char, "Well, as long as we're here...");
         char.sayFunction = function()
         {
            startDigging();
         };
      };
   };
}
function startDigging()
{
   char1.avatar.head.eyes.pupils.gotoAndStop("down");
   char1.avatar.item._visible = false;
   char1.action("shovel");
   finishShovel = function()
   {
      char1.action("shovel");
      finishShovel = function()
      {
         char1.action("shovel");
         finishShovel = function()
         {
            shakeScene();
            char1.avatar.item._visible = true;
            char1.avatar.head.eyes.pupils.gotoAndStop(1);
         };
      };
   };
}
function shakeScene()
{
   t = 4.71238898038469;
   mag = 4;
   holeCover.by = holeCover._y;
   onEnterFrame = function()
   {
      t += 1.5707963267948966;
      _y = mag * Math.sin(t) + mag;
      mag *= 0.98;
      if(!finishedShake && mag < 2)
      {
         finishedShake = true;
         finishShake();
      }
      else if(mag > 2)
      {
         holeCover._y = holeCover.by + 2 * Math.cos(t);
      }
   };
}
function finishShake()
{
   _root.manualSay(char, "What was that!?");
   char.sayFunction = function()
   {
      char.avatar.completeEvent("moon_alienBaseOpened");
      holePlatform.id = null;
      char.airControl = false;
      char.platformOff();
      char1.ground = baseGround;
      holeCover.vy = 0;
      holeCover.onEnterFrame = function()
      {
         this.vy += gravity;
         this._y += this.vy;
         if(this._y > baseGround + 500)
         {
            this._visible = false;
            this.wait = 0;
            this.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait > 62)
               {
                  delete this.onEnterFrame;
                  char.exitRoom(holeExit);
               }
            };
         }
      };
      for(i = 1; i <= 40; i++)
      {
         clod = bg.attachMovie("Clod", "clod" + i, i + 5000);
         _root.convertToBitmap(clod.vectorArt, false);
         clod._x = holeCover._x + Math.random() * holeCover._width;
         clod._y = holeCover._y + Math.random() * 50 + 70;
         clod._xscale = clod._yscale = Math.random() * 50 + 50;
         clod._rotation = Math.random() * 360;
         clod.vy = Math.random() * 20 - 30;
         clod.vx = Math.random() * 8 - 4;
         clod.onEnterFrame = moveClod;
      }
   };
}
function moveClod()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this.vy > 0 && this._y > 700)
   {
      this.removeMovieClip();
   }
}
function setOpenedHole()
{
   holePlatform.id = null;
   holeCover._visible = false;
   char1._visible = false;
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
baseGround = 835;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Alien Base Entrance";
roomNo = 684;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
