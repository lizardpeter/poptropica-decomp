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
   initTarps();
   doorCtrl = new DoorSystem(door1, door2);
   doorLever.isStuck = false;
   this.onEnterFrame = watchDoors;
   gotGeiger = char.avatar.checkEvent("moon_gotGeiger");
   rightExit.desc = ["Rover", 930, 757];
   rightExit.labelText = "GO RIGHT";
   rightExit.angle = 0;
   rightExit.scale = -100;
   rover.doHide();
   if(char._x > door2._x)
   {
      inSpace = true;
      HelmetOn();
   }
   else
   {
      rightExit._visible = false;
      rover.desc = ["Rover", 930, 757];
      inSpace = false;
   }
   this.createEmptyMovieClip("charTarget", this.getNextHighestDepth());
}
function init2()
{
   if(gotGeiger == false)
   {
      rightExit._visible = false;
      pipePlat.id = null;
      pipeTarget.onRollOver = _root.useArrow;
      pipeTarget.onPress = doTarget;
      pipeTarget.targetFunction = pushPipe;
      radioSquak("Gave you the slip, huh? She's a crafty one. Look around the lab a bit. You might still find something of use.");
   }
   else
   {
      rightExit._visible = true;
      myPipe._rotation = minPipeAngle;
      geiger._visible = false;
      tarp4._visible = false;
   }
   robot.init(true, doTarget);
}
function pushPipe()
{
   char.action("push");
   myPipe.omega = -1 * RAD_PER_DEG;
   myPipe.theta = 0;
   myPipe.r = myPipe._height;
   myPipe.t = 20;
   myPipe.onEnterFrame = pipeFall;
   delete pipeTarget.onEnterFrame;
   delete pipeTarget.onPress;
   delete pipeTarget.onRollOver;
}
function initTarps()
{
   var _loc4_ = 0;
   for(var _loc3_ = this["tarp" + _loc4_]; _loc3_ != null; _loc3_ = this["tarp" + _loc4_])
   {
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onPress = doTarget;
      _loc3_.targetFunction = removeTarp;
      _loc4_++;
   }
}
function uncoverGeiger()
{
   _root.takeClick._visible = true;
   talkPhase = 1;
   radioSquak("It's a Geiger Counter! I'll bet Salerno wishes she'd found that before ditching you. Figure out how to move that thing, and I'll signal your rover to come meet you.");
   geiger.id = "hit";
   geiger.onEnterFrame = moveGeiger;
   if(pipePlat.id == null)
   {
      pipePlat.onEnterFrame = stopFall;
   }
}
function geigerDown()
{
   gotGeiger = true;
   char.avatar.completeEvent("moon_gotGeiger");
   geiger._visible = false;
   delete geiger.onEnterFrame;
   delete geiger.id;
   char.action("throw");
   rover.geiger._visible = true;
   radioSquak("Finally, we've got the edge! Maybe you can find the fourth artifact and draw her out of hiding.");
}
function moveGeiger()
{
   this.movement();
   this.hitTests();
   this.hit._rotation = -this._rotation;
   if(this.currentHit == floorPlat && Math.abs(this._rotation) < 1)
   {
      delete this.onEnterFrame;
      this._parent.geigerDown();
   }
   else if(char.currentObjectHit == this)
   {
      if(this._x > char._x)
      {
         char.pushRight = true;
      }
      else
      {
         char.pushLeft = true;
      }
   }
}
function stopFall()
{
   if(pipePlat.id != null)
   {
      delete this.onEnterFrame;
   }
   else if(geiger._x > geigerPlat._x + (geigerPlat._width - geiger._width) / 2)
   {
      geiger.id = null;
      if(char.currentObjectHit == geiger)
      {
         char.currentObjectHit = null;
      }
      geiger.speed = 0;
      delete this.onEnterFrame;
      geiger.onRollOver = _root.useArrow;
      geiger.onPress = doTarget;
      geiger.targetFunction = warnBreak;
      warnBreak();
   }
}
function warnBreak()
{
   _root.manualSay(char, "I can't push it over\nthe edge. I don't want to\nbreak it.");
}
function pipeFall()
{
   if(--this.t > 0)
   {
      return;
   }
   else if(this.t == 0)
   {
      char.action("stand");
   }
   this.theta += this.omega;
   this.omega += gravity * Math.sin(this.theta) / this.r;
   this._rotation = DEG_PER_RAD * this.theta;
   if(this._rotation <= minPipeAngle)
   {
      this._rotation = minPipeAngle;
      this.theta = RAD_PER_DEG * this._rotation;
      this.omega *= -0.1 * this.omega;
      if(this.omega < 0.01)
      {
         delete this.onEnterFrame;
         pipeFell();
      }
   }
}
function pipeFell()
{
   delete pipe.t;
   pipe.theta;
   pipe.omega;
   pipePlat.id = "hit";
   if(geiger.onPress != null)
   {
      geiger.id = "hit";
      delete geiger.onPress;
      geiger.onRollOver;
      geiger.targetFunction;
   }
}
function doTarget()
{
   char.clickClipTarget(this);
}
function radioOver()
{
   if(talkPhase != 1)
   {
      return;
   }
   talkPhase++;
   _root.takeClick._visible = true;
   rover.doShow();
   this.panChar = rover;
   this.openDone = function()
   {
      delete this.openDone;
      this.driveDone = function()
      {
         this.panChar = char;
         delete this.driveDone;
         _root.takeClick._visible = false;
      };
      rover.driveTo(1426);
   };
   if(door1.isOpen == true)
   {
      this.openDone();
   }
   else
   {
      doorCtrl.openDoor(door1);
   }
}
function tryRoverExit()
{
   if(gotGeiger != true)
   {
      _root.manualSay(char, "I better get the geiger\ncounter first.");
   }
   else if(door1.isOpen == false)
   {
      _root.manualSay(char, "I can't leave yet. The airlock\nis still closed.");
   }
   else
   {
      char.currentHit = rover.roverPlat;
      char._y = rover.roverPlat._y;
      char._x = rover.roverPlat._x;
      rover.driveTo((door1._x + door2._x) / 2, true);
   }
   return false;
}
function roverLoaded()
{
   rover.setDir(-1);
   _root.nextFrame();
}
function hookRetracted()
{
}
function leverTurned()
{
   doorCtrl.doToggle();
}
function watchDoors()
{
   if(char._x <= door1._x)
   {
      if(inSpace == true)
      {
         HelmetOff();
         inSpace = false;
      }
      return;
   }
   else if(char._x > door2._x)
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
function removeTarp()
{
   this.onEnterFrame = shrinkTarp;
}
function shrinkTarp()
{
   this._yscale -= 8;
   if(this._yscale <= 10)
   {
      delete this.onEnterFrame;
      this._visible = false;
      if(this == tarp4)
      {
         this._parent.uncoverGeiger();
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   rover.loadMovie("scenes/islandMoon/assets/rover.swf");
}
baseGround = 1356;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon RockLab Vehicle Bay";
roomNo = 673;
var RAD_PER_DEG = 0.017453292519943295;
var DEG_PER_RAD = 57.29577951308232;
var inSpace;
var minPipeAngle = -48;
var gotGeiger;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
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
_root.loadSceneChars(0);
var talkPhase = 0;
