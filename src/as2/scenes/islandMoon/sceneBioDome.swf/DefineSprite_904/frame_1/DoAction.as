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
   if(char._x < 423)
   {
      Outside();
      HelmetOn();
   }
   else
   {
      sharedContent.setZeroGravity(char);
      setDispenser();
      setSpray();
      sceneSetup = true;
      Inside();
   }
   setOpening();
   setHamster();
}
function init2()
{
}
function setComplete()
{
}
function setOpening()
{
}
function setDispenser()
{
   dispenser.onRollOver = _root.useArrow;
   dispenser.onRelease = function()
   {
      addCork();
      this._visible = false;
      this.wait = 155;
   };
   dispenser.t = 0;
   dispenser.onEnterFrame = function()
   {
      this.t += 0.5;
      this._alpha = 100 * Math.sin(this.t);
      if(this.wait > 0)
      {
         this.wait--;
         if(this.wait <= 0)
         {
            this._visible = true;
         }
      }
   };
}
function addCork()
{
   if(cork)
   {
      cork.onEnterFrame = fadeOut;
   }
   cork = attachMovie("Cork", "cork" + getNextHighestDepth(), getNextHighestDepth());
   cork._x = corkMask._x;
   cork._y = corkMask._y - 50;
   cork.setMask(corkMask);
   cork.onEnterFrame = showCork;
   cork.onRollOver = _root.useArrow;
   cork.onRelease = clickCork;
}
function clickCork()
{
   if(this.targetChar)
   {
      this.targetChar = null;
      char.curGrabObject = null;
      this.id = "zeroGravityObject";
   }
   else
   {
      grabDX = this._x - char._x;
      grabDY = this._y - (char._y - char.charScale / 2);
      grabD = Math.sqrt(grabDX * grabDX + grabDY * grabDY);
      if(grabD > this.radius + 80)
      {
         _root.manualSay(char, "I can't reach\nit from here.");
      }
      else
      {
         this.targetChar = char;
         char.curGrabObject = this;
         this.id = null;
      }
   }
}
function showCork()
{
   this._y += (corkMask._y - this._y) / 4;
   if(this._y > corkMask._y - 1)
   {
      delete this.onEnterFrame;
      this.setMask(null);
      sharedContent.setZeroGravity(this, this._width / 2);
   }
}
function fadeOut()
{
   this._xscale = this._yscale -= 10;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function setSpray()
{
   for(i = 1; i <= 5; i++)
   {
      spray = this["spray" + i];
      spray.force = this["force" + i];
      spray.wait = -i * 20;
      spray.isOn = true;
      spray.sprayArrow._visible = false;
      spray.num = i;
      spray.onEnterFrame = doSpray;
      nozzle = this["nozzle" + i];
      nozzle.spray = spray;
      nozzle._alpha = 0;
      nozzle.onRollOver = _root.useArrow;
      nozzle.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      nozzle.targetFunction = plugNozzle;
      plugEventName = "moon_pluggedSprayer" + i;
      if(char.avatar.checkEvent(plugEventName))
      {
         spray.nextFrame();
         spray.force.id = null;
         delete spray.onEnterFrame;
      }
   }
}
function plugNozzle()
{
   if(this.spray._currentframe == 2)
   {
      _root.manualSay(char, "It's already plugged.");
   }
   else if(char.curGrabObject)
   {
      char.curGrabObject.removeMovieClip();
      char.curGrabObject = null;
      this.spray.nextFrame();
      this.spray.force.id = null;
      delete this.spray.onEnterFrame;
      plugEventName = "moon_pluggedSprayer" + this.spray.num;
      char.avatar.completeEvent(plugEventName);
   }
   else
   {
      _root.manualSay(char, "I don't see any way\nto turn it off.");
   }
}
function doSpray()
{
   if(this.num != 5)
   {
      this.wait++;
      if(this.wait > 90)
      {
         this.wait = 0;
         this.isOn = !this.isOn;
         if(this.isOn)
         {
            this.force.id = "zeroGravityHit";
         }
         else
         {
            this.force.id = null;
         }
      }
   }
   if(this.isOn)
   {
      addDrop(this);
   }
}
function addDrop(sprayClip)
{
   drop = sprayClip.attachMovie("Drop", "drop" + sprayClip.getNextHighestDepth(), sprayClip.getNextHighestDepth());
   drop._x = Math.random() * 5;
   drop._y = Math.random() * 4 - 2;
   drop._xscale = drop._yscale = 50;
   drop._rotation = Math.random() * 360;
   drop.vx = 5 + Math.random() * 15;
   drop.vy = Math.random() * drop.vx / 4 - drop.vx / 8;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 15;
   this._alpha += -5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function setHamster()
{
   hamster.onRollOver = _root.useArrow;
   hamster.onRelease = function()
   {
      _root.manualSay(char, "I wonder how long\nhe's been here!");
   };
}
function Outside()
{
   gravity = 0.8;
   outside = true;
   delete airlock_exit.onRollOver;
   delete airlock_exit.onRelease;
   airlock_entrance.onRollOver = _root.useArrow;
   airlock_entrance.onRelease = function()
   {
      wall_enter.id = null;
      wall_enter.funcName = null;
      wall_exit._x = -1000;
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
      wall_exit._x = -1000;
      _root.takeClick._visible = true;
      airlock.door_exit.gotoAndPlay("open");
      airlock.pressureLight.play();
      char.clickClipTarget(airLock_mid);
      this.onEnterFrame = function()
      {
         if(char._x <= airLock_mid._x)
         {
            char.onEnterFrame = char.savedEnterFrame;
            delete this.onEnterFrame;
         }
      };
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
         sharedContent.setZeroGravity(char);
         if(sceneSetup == false)
         {
            _root.manualSay(char, "Whoa! This building\nhas no gravity!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               if(!char.avatar.checkEvent("moon_salernoEscaped") && char.avatar.checkItem(deviceNum))
               {
                  radioSquak("I can't wait to straighten Salerno out. She's been mumbling about aliens and secret codes... Frankly, it's embarrassing!");
               }
            };
            setDispenser();
            setSpray();
            sceneSetup = true;
         }
         else
         {
            _root.takeClick._visible = false;
         }
         wall_enter.id = "hit";
         wall_enter.funcName = "wallHit";
         wall_exit._x = 522;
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
         wall_exit._x = 522;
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
baseGround = 1607;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = -465;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon BioDome 1";
roomNo = 671;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var sceneSetup = false;
