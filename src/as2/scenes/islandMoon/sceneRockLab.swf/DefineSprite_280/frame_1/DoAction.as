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
   if(char._x < 521)
   {
      Outside();
      HelmetOn();
   }
   else
   {
      Inside();
   }
   if(!char.avatar.checkEvent("moon_rockLabOpen"))
   {
   }
   button_angle1.onRollOver = _root.useArrow;
   button_angle1.onRelease = NextAngle;
   button_dir1.onRollOver = _root.useArrow;
   button_dir1.onRelease = NextDir;
   button_angle2.onRollOver = _root.useArrow;
   button_angle2.onRelease = NextAngle;
   button_dir2.onRollOver = _root.useArrow;
   button_dir2.onRelease = NextDir;
   button_angle3.onRollOver = _root.useArrow;
   button_angle3.onRelease = NextAngle;
   button_dir3.onRollOver = _root.useArrow;
   button_dir3.onRelease = NextDir;
   button_angle4.onRollOver = _root.useArrow;
   button_angle4.onRelease = NextAngle;
   button_dir4.onRollOver = _root.useArrow;
   button_dir4.onRelease = NextDir;
   button_angle5.onRollOver = _root.useArrow;
   button_angle5.onRelease = NextAngle;
   button_dir5.onRollOver = _root.useArrow;
   button_dir5.onRelease = NextDir;
   button_angle6.onRollOver = _root.useArrow;
   button_angle6.onRelease = NextAngle;
   button_dir6.onRollOver = _root.useArrow;
   button_dir6.onRelease = NextDir;
   button_angle7.onRollOver = _root.useArrow;
   button_angle7.onRelease = NextAngle;
   button_dir7.onRollOver = _root.useArrow;
   button_dir7.onRelease = NextDir;
   button_angle8.onRollOver = _root.useArrow;
   button_angle8.onRelease = NextAngle;
   button_dir8.onRollOver = _root.useArrow;
   button_dir8.onRelease = NextDir;
   blenderHit.onRollOver = _root.useArrow;
   blenderHit.onRelease = function()
   {
      blender.play();
   };
   stoveHit.onRollOver = _root.useArrow;
   stoveHit.onRelease = function()
   {
      stove.play();
   };
   crusherHit.onRollOver = _root.useArrow;
   crusherHit.onRelease = function()
   {
      crusher.play();
   };
   nozzleHit.onRollOver = _root.useArrow;
   nozzleHit.onRelease = function()
   {
      nozzle.play();
   };
}
function init2()
{
}
function NextAngle()
{
   if(mode == 0)
   {
      position++;
      if(position >= 1)
      {
         mode = 1;
      }
   }
   else
   {
      position--;
      if(position <= -1)
      {
         mode = 0;
      }
   }
   AngleBelts();
}
function NextDir()
{
   if(beltDir == 0)
   {
      belt1.wheels.gotoAndPlay(31);
      belt2.wheels.gotoAndPlay(31);
      belt3.wheels.gotoAndPlay(31);
      belt4.wheels.gotoAndPlay(31);
      belt5.wheels.gotoAndPlay(31);
      belt6.wheels.gotoAndPlay(31);
      belt1hit.speed = -6;
      belt2hit.speed = -6;
      belt3hit.speed = -6;
      belt4hit.speed = -6;
      belt5hit.speed = -6;
      belt6hit.speed = -6;
      beltDir = 1;
   }
   else
   {
      belt1.wheels.gotoAndPlay(1);
      belt2.wheels.gotoAndPlay(1);
      belt3.wheels.gotoAndPlay(1);
      belt4.wheels.gotoAndPlay(1);
      belt5.wheels.gotoAndPlay(1);
      belt6.wheels.gotoAndPlay(1);
      belt1hit.speed = 6;
      belt2hit.speed = 6;
      belt3hit.speed = 6;
      belt4hit.speed = 6;
      belt5hit.speed = 6;
      belt6hit.speed = 6;
      beltDir = 0;
   }
}
function AngleBelts() /*: 3 */
{
   switch(position)
   {
      case 1:
         com.greensock.TweenLite.to(leftAngle, 1, {rotation: -26.5, onUpdate: TransformBelts});
         break;
      case 0:
         com.greensock.TweenLite.to(leftAngle, 1, {rotation: 0, onUpdate: TransformBelts});
         break;
      case -1:
         com.greensock.TweenLite.to(leftAngle, 1, {rotation: 26.5, onUpdate: TransformBelts});
         break;
   }
}
function UpdateBelts()
{
}
function TransformBelts()
{
   _root.trc(leftAngle.rotation + "  :  " + leftAngle.oldRotation);
   b1matrix.translate(-b1point.x, -b1point.y);
   b1matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b1matrix.translate(b1point.x, b1point.y);
   belt1.transform.matrix = b1matrix;
   b1hitMatrix.translate(-b1hitPoint.x, -b1hitPoint.y);
   b1hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b1hitMatrix.translate(b1hitPoint.x, b1hitPoint.y);
   belt1hit.transform.matrix = b1hitMatrix;
   belt1hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   b2matrix.translate(-b2point.x, -b2point.y);
   b2matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b2matrix.translate(b2point.x, b2point.y);
   belt2.transform.matrix = b2matrix;
   b2hitMatrix.translate(-b2hitPoint.x, -b2hitPoint.y);
   b2hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b2hitMatrix.translate(b2hitPoint.x, b2hitPoint.y);
   belt2hit.transform.matrix = b2hitMatrix;
   belt2hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   b3matrix.translate(-b3point.x, -b3point.y);
   b3matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b3matrix.translate(b3point.x, b3point.y);
   belt3.transform.matrix = b3matrix;
   b3hitMatrix.translate(-b3hitPoint.x, -b3hitPoint.y);
   b3hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b3hitMatrix.translate(b3hitPoint.x, b3hitPoint.y);
   belt3hit.transform.matrix = b3hitMatrix;
   belt3hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   b4matrix.translate(-b4point.x, -b4point.y);
   b4matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b4matrix.translate(b4point.x, b4point.y);
   belt4.transform.matrix = b4matrix;
   b4hitMatrix.translate(-b4hitPoint.x, -b4hitPoint.y);
   b4hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b4hitMatrix.translate(b4hitPoint.x, b4hitPoint.y);
   belt4hit.transform.matrix = b4hitMatrix;
   belt4hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   b5matrix.translate(-b5point.x, -b5point.y);
   b5matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b5matrix.translate(b5point.x, b5point.y);
   belt5.transform.matrix = b5matrix;
   b5hitMatrix.translate(-b5hitPoint.x, -b5hitPoint.y);
   b5hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b5hitMatrix.translate(b5hitPoint.x, b5hitPoint.y);
   belt5hit.transform.matrix = b5hitMatrix;
   belt5hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   b6matrix.translate(-b6point.x, -b6point.y);
   b6matrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b6matrix.translate(b6point.x, b6point.y);
   belt6.transform.matrix = b6matrix;
   b6hitMatrix.translate(-b6hitPoint.x, -b6hitPoint.y);
   b6hitMatrix.rotate((leftAngle.rotation - leftAngle.oldRotation) * 0.017453292519943295);
   b6hitMatrix.translate(b6hitPoint.x, b6hitPoint.y);
   belt6hit.transform.matrix = b6hitMatrix;
   belt6hit._rotation += leftAngle.rotation - leftAngle.oldRotation;
   leftAngle.oldRotation = leftAngle.rotation;
}
function UseKeyCard()
{
   char.clickClipTarget(retScan);
   retScan.targetFunction = function()
   {
      if(!char.avatar.checkEvent("moon_rockLabOpen"))
      {
         char.avatar.completeEvent("moon_rockLabOpen");
         retScan.onRelease();
      }
      else
      {
         retScan.onRelease();
      }
   };
}
function Outside()
{
   outside = true;
   delete airlock_exit.onRollOver;
   delete airlock_exit.onRelease;
   airlock_entrance.onRollOver = _root.useArrow;
   airlock_entrance.onRelease = function()
   {
      char.clickClipTarget(airLock_outside);
      airLock_outside.targetFunction = function()
      {
         _root.manualSay(char, "It's locked!\nI need to use the\nretinal scan.");
      };
   };
   retScan.onRollOver = _root.useArrow;
   retScan.onRelease = function()
   {
      char.clickClipTarget(retScan);
      retScan.targetFunction = function()
      {
         _root.popup("Moon/eyeScanner.swf", true, true, true);
      };
   };
}
function AllowAccess()
{
   retScan.shine.play();
   char.clickClipTarget(airLock_entrancePoint);
   airLock_entrancePoint.targetFunction = function()
   {
      wall_enter.id = null;
      wall_enter.funcName = null;
      wall_exit.id = null;
      wall_exit.funcName = null;
      _root.takeClick._visible = true;
      airlock.door_enter.gotoAndPlay("open");
      _global.setTimeout(Delegate.create(this, EnterAirlock), 300);
   };
}
function EnterAirlock()
{
   char.clickClipTarget(airLock_mid);
   airLock_mid.targetFunction = function()
   {
      airlock.pressureLight.play();
      airlock.door_enter.gotoAndPlay("close");
      airlock.pressureLight.gotoAndPlay("repressurize");
   };
}
function Inside()
{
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
baseGround = 2192;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Rock Lab";
roomNo = 672;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var mode = 0;
var position = 0;
var beltDir = 0;
var leftAngle = {rotation: 0, oldRotation: 0};
var rightAngle = {rotation: 0, oldRotation: 0};
var useKeyCard = true;
var b1matrix = belt1.transform.matrix;
var b1point = new flash.geom.Point(-297, 0);
b1point = b1matrix.transformPoint(b1point);
var b1hitMatrix = belt1hit.transform.matrix;
var b1hitPoint = new flash.geom.Point(-297 / b1hitMatrix.a, 24 / b1hitMatrix.d);
b1hitPoint = b1hitMatrix.transformPoint(b1hitPoint);
belt1hit.speed = 6;
var b2matrix = belt2.transform.matrix;
var b2point = new flash.geom.Point(297, 0);
b2point = b2matrix.transformPoint(b2point);
var b2hitMatrix = belt2hit.transform.matrix;
var b2hitPoint = new flash.geom.Point(297 / b2hitMatrix.a, 24 / b2hitMatrix.d);
b2hitPoint = b2hitMatrix.transformPoint(b2hitPoint);
belt2hit.speed = 6;
var b3matrix = belt3.transform.matrix;
var b3point = new flash.geom.Point(-297, 0);
b3point = b3matrix.transformPoint(b3point);
var b3hitMatrix = belt3hit.transform.matrix;
var b3hitPoint = new flash.geom.Point(-297 / b3hitMatrix.a, 24 / b3hitMatrix.d);
b3hitPoint = b3hitMatrix.transformPoint(b3hitPoint);
belt3hit.speed = 6;
var b4matrix = belt4.transform.matrix;
var b4point = new flash.geom.Point(297, 0);
b4point = b4matrix.transformPoint(b4point);
var b4hitMatrix = belt4hit.transform.matrix;
var b4hitPoint = new flash.geom.Point(297 / b4hitMatrix.a, 24 / b4hitMatrix.d);
b4hitPoint = b4hitMatrix.transformPoint(b4hitPoint);
belt4hit.speed = 6;
var b5matrix = belt5.transform.matrix;
var b5point = new flash.geom.Point(-297, 0);
b5point = b5matrix.transformPoint(b5point);
var b5hitMatrix = belt5hit.transform.matrix;
var b5hitPoint = new flash.geom.Point(-297 / b5hitMatrix.a, 24 / b5hitMatrix.d);
b5hitPoint = b5hitMatrix.transformPoint(b5hitPoint);
belt5hit.speed = 6;
var b6matrix = belt6.transform.matrix;
var b6point = new flash.geom.Point(297, 0);
b6point = b6matrix.transformPoint(b6point);
var b6hitMatrix = belt6hit.transform.matrix;
var b6hitPoint = new flash.geom.Point(297 / b6hitMatrix.a, 24 / b6hitMatrix.d);
b6hitPoint = b6hitMatrix.transformPoint(b6hitPoint);
belt6hit.speed = 6;
