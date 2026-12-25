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
   HelmetOn();
   initMeteor();
   infExit._visible = false;
   initEyeColor();
   pressureChamber.init();
   if(char._x > 2200)
   {
      Outside();
      HelmetOn();
   }
   else
   {
      Inside();
   }
   thruHit.onEnterFrame = function()
   {
      if(this.hitTest(char))
      {
         infExit._visible = true;
         delete thruHit.onEnterFrame;
         openingWall.id = "hit";
         openingWall.funcName = "wallHit";
      }
   };
   if(!char.avatar.checkEvent("moon_bioDoorOpen"))
   {
      bioDoor.openDoor._visible = false;
      bioExit._visible = false;
   }
   else
   {
   }
   if(!char.avatar.checkEvent("moon_movedMeteor"))
   {
      meteorHit.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete meteorHit.onEnterFrame;
            radioSquak("That meteor's no match for PASE technology. Use your rover's winch to haul it away!");
         }
      };
   }
   else
   {
      meteorHit._visible = false;
   }
   leverLow.onRollOver = _root.useArrow;
   leverLow.onRelease = function()
   {
      pressureChamber.CheckEyes();
      leverLow.play();
      _root.takeClick._visible = true;
      pressure = "lowPressure";
      char.clickClipTarget(pressureChamber);
      pressureChamber.targetFunction = function()
      {
         if(inPC == false)
         {
            InPressureChamber();
         }
      };
   };
   leverHigh.onRollOver = _root.useArrow;
   leverHigh.onRelease = function()
   {
      pressureChamber.CheckEyes();
      s;
      leverHigh.play();
      _root.takeClick._visible = true;
      pressure = "highPressure";
      char.clickClipTarget(pressureChamber);
      pressureChamber.targetFunction = function()
      {
         if(inPC == false)
         {
            InPressureChamber();
         }
      };
   };
   eyeHit.onRollOver = _root.useArrow;
   eyeHit.onRelease = function()
   {
      char.clickClipTarget(eyeHit);
      eyeHit.targetFunction = function()
      {
         char._xscale = -100;
         _root.popup("Moon/eyecolor.swf", false, true, false);
      };
   };
   computer.onRollOver = _root.useArrow;
   computer.onRelease = function()
   {
      char.clickClipTarget(computer);
      computer.targetFunction = function()
      {
         _root.popup("Moon/researchComputer.swf", true, true, false);
      };
   };
}
function init2()
{
   rover.desc = ["Rover", 4081, 1558];
   pressureChamber.char._visible = false;
}
function initMeteor()
{
   rightDoor.gotoAndStop("close");
   if(char.avatar.checkEvent("moon_movedMeteor") == true)
   {
      rover.setLoc(rover._x + 300, rover._y);
      meteor._x = MOVE_X;
      meteorWall._visible = false;
      meteorWall.id = null;
      meteorClick._visible = false;
   }
   else
   {
      rover.myHook.enable();
      meteorClick.onPress = doTarget;
      meteorClick.onRollOver = _root.useArrow;
      meteorClick.targetFunction = atMeteor;
   }
}
function doTarget()
{
   char.clickClipTarget(this);
}
function atMeteor()
{
   if(rover.myHook.isHeld == true)
   {
      rover.driveTo(rover._x + 300);
      rover.myHook.pull(meteor._x + meteor.hookTarget._x, meteor._y + meteor.hookTarget._y);
      _root.camera.scene.panChar = rover;
      meteor.dx = meteor._x - sceneHook._x;
      meteor.onEnterFrame = followHook;
      delete meteorClick.targetFunction;
      meteorClick.onRollOver;
      meteorClick.onPress;
      meteorClick._visible = false;
   }
   else
   {
      _root.manualSay(char, "I can't get in. That meteor\nis blocking the entrance.");
      char.sayFunction = function()
      {
         delete char.sayFunction;
      };
   }
}
function followHook()
{
   this._x = sceneHook._x + this.dx;
   if(this._x >= MOVE_X)
   {
      rover.myHook.retract();
      delete this.onEnterFrame;
      char.avatar.completeEvent("moon_movedMeteor");
      meteorWall._visible = false;
      meteorWall.id = null;
   }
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
   this.panChar = _root.camera.scene.char;
}
function InPressureChamber()
{
   char._visible = false;
   _root.trc("char dir: " + char.dir);
   if(char.dir == -1)
   {
      pressureChamber.char._xscale = -100;
   }
   else
   {
      pressureChamber.char._xscale = 100;
   }
   pressureChamber.char._x = char._x - pressureChamber._x;
   pressureChamber.char._y = char._y - pressureChamber._y;
   pressureChamber.char._visible = true;
   pressureChamber.screen.play();
}
function ApplyPressure() /*: 4 */
{
   if(pressure == "lowPressure")
   {
      com.greensock.TweenLite.killTweensOf(char);
      com.greensock.TweenLite.killTweensOf(pressureChamber.char);
      com.greensock.TweenLite.to(pressureChamber.char, 1, {_yscale: 120});
      com.greensock.TweenLite.to(char, 1, {_yscale: 120});
      char.slowSpin = char.fastSpin = 0;
      pressure = "";
      openingWall.id = "hit";
      openingWall.funcName = "wallHit";
      _global.clearTimeout(timerID);
      timerID = null;
      timerID = _global.setTimeout(Delegate.create(this, ApplyPressure), 17000);
   }
   else if(pressure == "highPressure")
   {
      com.greensock.TweenLite.killTweensOf(char);
      com.greensock.TweenLite.killTweensOf(pressureChamber.char);
      com.greensock.TweenLite.to(pressureChamber.char, 1, {_yscale: 50});
      com.greensock.TweenLite.to(char, 1, {_yscale: 50});
      char.slowSpin = char.fastSpin = 0;
      pressure = "";
      openingWall.id = null;
      openingWall.funcName = null;
      _global.clearTimeout(timerID);
      timerID = null;
      timerID = _global.setTimeout(Delegate.create(this, ApplyPressure), 17000);
   }
   else
   {
      com.greensock.TweenLite.to(pressureChamber.char, 10, {_yscale: 100});
      com.greensock.TweenLite.to(char, 10, {_yscale: 100});
      char.slowSpin = 12;
      char.fastSpin = 24;
      if(leaveOpening != true)
      {
         openingWall.id = "hit";
         openingWall.funcName = "wallHit";
      }
   }
}
function OutPressureChamber()
{
   _root.takeClick._visible = false;
   char._visible = true;
   pressureChamber.char._visible = false;
}
function ActivateEyeMachine($color)
{
   _root.takeClick._visible = true;
   eyeMachine.play();
   eyeColor = $color;
}
function ChangeEyeColor($color)
{
   EyeColor(eyeColor, false);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   rover.loadMovie("scenes/islandMoon/assets/rover.swf");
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
function radioOver()
{
   _root.dContainer._visible = false;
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
baseGround = 1768;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Research Lab";
roomNo = 669;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var inPC = false;
var pressure = "";
var eyeColor;
var leaveOpening = false;
var MOVE_X = 2600;
var timerID;
