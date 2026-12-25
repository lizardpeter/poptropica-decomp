function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandMoon/assets/sharedContent.swf");
}
function initEyeColor()
{
   _root.trc("SO: " + _root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor);
   if(_root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor)
   {
      EyeColor(_root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor, true);
   }
   eyeColorNum = _root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor;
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
   var _loc2_ = undefined;
   if($instant == false)
   {
      _root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor = $colorNum;
      _root.trc("SO STORED: " + _root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor);
   }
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
   SuitUp();
   sharedContent.setZeroGravity(char);
   sharedContent.setZeroGravity(asteroid, asteroid._width / 2);
   setAsteroid();
   positionAsteroid();
   setTools();
   setHose();
   setDamage();
   setBobbing();
}
function init2()
{
   radioSquak("You'll need to locate the toolkit before you can repair the rocket.");
}
function setAsteroid()
{
   createEmptyMovieClip("asteroidChecker", getNextHighestDepth());
   asteroidChecker.onEnterFrame = function()
   {
      if(asteroid._x < -200 || asteroid._y < -200 || asteroid._y > downLimit + 200 || asteroid._x > rightLimit + 200 && asteroid.speed > 0)
      {
         positionAsteroid();
      }
      asteroid.speedMag = Math.sqrt(asteroid.speed * asteroid.speed + asteroid.vSpeed * asteroid.vSpeed);
      if(asteroid.speedMag > 7 && asteroid.hitClip == char)
      {
         _root.showSound("whack", asteroid._x, asteroid._y, 3);
         char.avatar.gotoAndPlay("hurt");
         char.speed += -asteroid.speedMag * Math.cos(asteroid.curRadians);
         char.vSpeed += -asteroid.speedMag * Math.sin(asteroid.curRadians);
         if(tools.targetChar)
         {
            tools.targetChar = null;
            char.curGrabObject = null;
            tools.id = "zeroGravityObject";
         }
      }
   };
}
function positionAsteroid()
{
   asteroidFrame = Math.ceil(Math.random(asteroid._totalframes));
   asteroid.gotoAndStop(asteroidFrame);
   asteroid.radius = (100 - 15 * asteroidFrame) * 0.5;
   asteroid._x = rightLimit + 1000;
   asteroid.speed = -10;
   asteroid.vSpeed = 0;
   asteroid._y = char._y + Math.random() * 200 - 100;
}
function setTools()
{
   tools._visible = false;
   toolsDoor.onRollOver = _root.useArrow;
   toolsDoor.onRelease = function()
   {
      char.speed = char.vSpeed = 0;
      char.clickClipTarget(toolsTarget);
   };
   toolsTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      delete toolsDoor.onRollOver;
      delete toolsDoor.onRelease;
      tools._visible = true;
      toolsDoor.onEnterFrame = function()
      {
         this._rotation += (-45 - this._rotation) / 8;
         if(this._rotation < -44)
         {
            delete this.onEnterFrame;
         }
      };
      tools.setMask(toolsMask);
      tools.onEnterFrame = function()
      {
         this._y += (240 - this._y) / 12;
         if(this._y < 250)
         {
            delete this.onEnterFrame;
            this.setMask(null);
            sharedContent.setZeroGravity(this, this._width / 2 - 20);
            this.onRollOver = _root.useArrow;
            this.onRelease = clickTools;
         }
      };
   };
   createEmptyMovieClip("toolsChecker", getNextHighestDepth());
   toolsChecker.onEnterFrame = function()
   {
      if(tools._x < 0 || tools._x > rightLimit || tools._y < 0 || tools._y > downLimit)
      {
         delete this.onEnterFrame;
         loseText = "You lost the toolkit! Be sure to grab hold of it to keep it from floating away.";
         _root.popup("Moon/loseScreen.swf");
      }
   };
}
function clickTools()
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
function setHose()
{
   hose.hoseLength = 0;
   hose.maxSpread = 100;
   hose.pointsArray = new Array();
   addHosePoint(1810, 350, true);
   hose.onEnterFrame = drawHose;
   showHoseLeft();
   hoseLeft.onEnterFrame = positionHUD;
}
function positionHUD()
{
   this._x = -_root.camera._x;
   this._y = -_root.camera._y;
}
function addHosePoint(px, py, dontMove) /*: 5 4 3 2 */
{
   nextDepth = hose.getNextHighestDepth();
   curPoint = hose.createEmptyMovieClip("point" + nextDepth, nextDepth);
   hose.pointsArray.push(curPoint);
   curPoint._x = curPoint.bx = px;
   curPoint._y = curPoint.by = py;
   curPoint.t = 0;
   if(!dontMove)
   {
      curPoint.onEnterFrame = moveHosePoint;
   }
   hose.hoseLength += hose.maxSpread;
   if(hose.hoseLength > maxHoseLength && !hoseOut && !fixing)
   {
      hoseOut = true;
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      loseText = "You ran out of hose!\nYou have a limited amount,\nso use it wisely.";
      _root.popup("Moon/loseScreen.swf");
   }
   showHoseLeft();
}
function doRetry()
{
   char.loadScene(_root.desc, 1843, 326, _root.island);
}
function showHoseLeft()
{
   hoseLeftAmount = Math.round((maxHoseLength - hose.hoseLength) / 100);
   if(hoseLeftAmount < 0)
   {
      hoseLeftAmount = 0;
   }
   hoseLeft.fldHoseLeft.text = hoseLeftAmount;
}
function moveHosePoint()
{
   this.t += 0.1;
   this._x = this.bx + 8 * Math.sin(this.t);
   this._y = this.by + 8 * Math.sin(this.t);
}
function drawHose()
{
   charX = char._x;
   charY = char._y - 50;
   lastIndex = this.pointsArray.length - 1;
   this.dx = charX - this.pointsArray[lastIndex]._x;
   this.dy = charY - this.pointsArray[lastIndex]._y;
   this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   if(this.d > this.maxSpread)
   {
      addHosePoint(charX, charY);
   }
   this.clear();
   this.lineStyle(12, 2236962);
   drawLine();
   this.lineStyle(8, 8947848);
   drawLine();
}
function drawLine()
{
   hose.moveTo(hose.pointsArray[0]._x, hose.pointsArray[0]._y);
   for(i = 1; i < hose.pointsArray.length; i++)
   {
      if(i == hose.pointsArray.length - 1)
      {
         midX = (hose.pointsArray[i]._x + charX) / 2;
         midY = (hose.pointsArray[i]._y + charY) / 2;
      }
      else
      {
         midX = (hose.pointsArray[i]._x + hose.pointsArray[i + 1]._x) / 2;
         midY = (hose.pointsArray[i]._y + hose.pointsArray[i + 1]._y) / 2;
      }
      hose.curveTo(hose.pointsArray[i]._x, hose.pointsArray[i]._y, midX, midY);
   }
   hose.lineTo(charX, charY);
}
function setDamage()
{
   damage.hit.onRollOver = _root.useArrow;
   damage.hit.onRelease = function()
   {
      char.clickClipTarget(damageTarget);
   };
   damageTarget.targetFunction = function()
   {
      toolsDX = this._x - tools._x;
      toolsDY = this._y - tools._y;
      toolsD = Math.sqrt(toolsDX * toolsDX + toolsDY * toolsDY);
      if(toolsD < 100)
      {
         useToolKit();
      }
      else
      {
         _root.manualSay(char, "I'll need the toolkit\nto fix this.");
      }
   };
}
function useToolKit()
{
   fixing = true;
   _root.popup("Moon/fixRocket.swf", true, true);
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.manualSay(char, "I need to seal it completely\nor it won't work.");
      fixing = false;
   };
}
function finishRepair()
{
   _root.takeClick._visible = true;
   delete _root.closePopupFunction;
   _root.closePopup();
   tools.id = null;
   delete tools.onEnterFrame;
   tools._visible = false;
   fixCrack();
}
function fixCrack()
{
   delete asteroidChecker.onEnterFrame;
   delete asteroid.onEnterFrame;
   asteroid._visible = false;
   damage.nextFrame();
   _root.manualSay(char, "There! That should\ndo the trick.");
   char.sayFunction = function()
   {
      delete char.sayFunction;
      _root.trc("radio squak calling");
      radioSquak("We're setting the ship to autopilot to take you to the Moon's orbit, so you can't screw anything else up.");
      radioStage = 1;
   };
}
function showOverlay()
{
   char.speed = char.vSpeed = char.accel = char.vAccel = 0;
   char.mouseFollow = false;
   attachMovie("Overlay", "overlay", getNextHighestDepth());
   overlay._x = -_root.camera._x;
   overlay._y = -_root.camera._y;
   overlay._alpha = 0;
   overlay.onEnterFrame = function()
   {
      this._alpha += 1;
      if(this._alpha > 150)
      {
         delete this.onEnterFrame;
         radioSquak("Ok, you're approaching lunar orbit. You'll have to fly the Lunar Lander to reach the Moon's surface.");
         radioStage = 2;
      }
   };
}
function setBobbing()
{
   _root.convertToBitmap(flame.vectorArt, false);
   bd.mc0_0.t = 0;
   bd.mc0_0.onEnterFrame = function()
   {
      this.t += 0.05;
      this._y = 8 * Math.sin(this.t) - 8;
      flame._xscale = 30 * Math.sin(this.t) + 10 * Math.sin(this.t * 12) + 70;
   };
}
function radioOver()
{
   if(radioStage == 1)
   {
      _root.manualSay(char, "Autopilot!? Now you tell me...");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         showOverlay();
      };
   }
   else if(radioStage == 2)
   {
      _root.popup("Moon/LunarLander.swf", true, false, true);
   }
   else
   {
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
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Rocket Repair";
roomNo = 0;
maxHoseLength = 2500;
toolKitNum = 1;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(0);
