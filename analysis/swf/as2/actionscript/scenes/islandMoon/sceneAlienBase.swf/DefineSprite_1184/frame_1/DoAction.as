function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandMoon/assets/sharedContent.swf");
}
function initEyeColor()
{
   cookie = char.avatar.FunBrain_so.data;
   if(cookie.userData.moonData.eyeColor)
   {
      _root.trc("SO COOKIE: " + cookie.userData.moonData.eyeColor);
      EyeColor(cookie.userData.moonData.eyeColor,true);
   }
   eyeColorNum = cookie.userData.moonData.eyeColor;
}
function radioSquak($message)
{
   radioPopup.show(playerLook,$message);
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
   char.avatar.loadPart("facial","lc_astronaut");
   char.avatar.loadPart("overshirt","lc_astronaut2");
   char.avatar.loadPart("pants","directord");
   char.avatar.loadPart("overpants",1);
   char.avatar.loadPart("marks","lc_astronaut");
   char.avatar.loadPart("pack","lc_astronaut");
}
function HelmetOn()
{
   SuitUp();
}
function HelmetOff()
{
   char.avatar.facialFrame = "lc_mic";
   char.avatar.savePartsToSO();
   char.avatar.loadPart("facial","lc_mic");
}
function EyeColor($colorNum, $instant)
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
      char.avatar.setUserField("moonData",cookie.userData.moonData);
      cookie.MOON_eyeColor = cookie.userData.moonData.eyeColor;
   }
   var _loc2_;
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
   }
   if($instant == false)
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils,1,{tint:_loc2_});
   }
   else
   {
      com.greensock.TweenLite.to(_root.camera.scene.char.avatar.head.eyes.pupils,0,{tint:_loc2_});
   }
}
function init()
{
   timeClip = this.createEmptyMovieClip("timeClip",this.getNextHighestDepth());
   portal.stop();
   portal._visible = false;
   teleport.gotoAndStop(1);
   teleport._visible = false;
   panMaxSave = _root.panMax;
   char._x = -98;
   char._y = 581;
}
function init2()
{
   char._xscale = - char.charScale;
   char1._xscale = - char1.charScale;
   char1.talkyText = "They said I was crazy, but\nI knew there was something\nhere!";
   char1.targetX = char1._x;
   char1.targetY = char1._y;
   leftExit.desc = ["AlienEntrance",640,680];
   leftExit.labelText = "GO LEFT";
   char1.followPlayer(char);
   _root.takeClick._visible = true;
   entrance.targetFunction = waitDoorPan;
   char.clickClipTarget(entrance);
}
function waitDoorPan()
{
   doWaitPan(alienDoor,function()
   {
      alienDoor.play();
   }
   ,8);
}
function alienDoorOpen()
{
   function doorDone()
   {
      _root.takeClick._visible = false;
      waitNum = 1;
      this.onEnterFrame = waitStop;
   }
   doWaitPan(char,doorDone,8);
}
function waitStop()
{
   if(char1._x < this["waitClip" + waitNum]._x)
   {
      return undefined;
   }
   freezeChar();
   char.speed = 0;
   if(waitNum == 1)
   {
      char1.sayFunction = unfreezeChar;
      doWaitPan(char1,function()
      {
         waitGround(char1,"Look at the picture. They\'ve\nbeen waiting for us.");
      }
      ,8);
   }
   else if(waitNum == 2)
   {
      doWaitPan(char1,function()
      {
         waitGround(char1,"I don\'t know if this is\nsafe… but it\'s too late\nto turn back now.");
      }
      ,8);
   }
   else if(waitNum == 3)
   {
      delete this.onEnterFrame;
      char1.sayFunction = walkToStand;
      doWaitPan(char1,function()
      {
         waitGround(char1,"There\'s a switch over there.\nGo see what it does. ");
      }
      ,8);
      switchTarget.onRollOver = _root.useArrow;
      switchTarget.onPress = doTarget;
      switchTarget.targetFunction = onSwitch;
   }
   waitNum++;
}
function walkToStand()
{
   char1.interaction = "phrase";
   char1.talkyText = "Try the switch on the right.";
   char1.following = false;
   char1.reachedTargetFunction = function()
   {
      this._xscale = - this.charScale;
      delete this.reachedTargetfunction;
   };
   char1.clickClipTarget(salernoStand);
   unfreezeChar();
}
function onSwitch()
{
   function cont()
   {
      _root.panMax = 8;
      _root.camera.scene.panChar = portal;
      phase = 0;
      charStand.targetFunction = portalTalk;
      char.runMaxSpeed = 10;
      char.clickClipTarget(charStand);
   }
   delete switchTarget.onRollOver;
   switchTarget.onPress;
   switchTarget._visible = false;
   freezeChar();
   teleportSwitch.nextFrame();
   portal._visible = true;
   shakeScreen();
   doWaitFunc(cont,16);
}
function freezeChar()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   char.targetX = char._x;
}
function unfreezeChar()
{
   doWaitPan(char,function()
   {
      _root.takeClick._visible = false;
   }
   ,12);
}
function portalTalk()
{
   if(phase == 0)
   {
      _root.camera.scene.shakeDone = true;
      char1.sayFunction = portalTalk;
      _root.manualSay(char1,"I think it\'s a portal to their world!\nI\'ve got to go through!");
   }
   else if(phase == 1)
   {
      char.sayFunction = portalTalk;
      _root.manualSay(char,"It\'s too dangerous! You\ndon\'t know what\'s on\nthe other side!");
   }
   else if(phase == 2)
   {
      _root.manualSay(char1,"I know you were supposed to\nbring me back to Earth, but I’m\nsorry, that’s not my mission.");
   }
   else if(phase == 3)
   {
      _root.manualSay(char1,"My mission is through here.");
   }
   else if(phase == 4)
   {
      teleport._visible = true;
      teleport.play();
      _root.manualSay(char,"No!");
      portal.play();
   }
   else
   {
      jumpPortal();
   }
   phase++;
}
function jumpPortal()
{
   salernoStand.onEnterFrame = catchSalerno;
   char1.clickClipTarget(portal);
   shakeScreen();
}
function catchSalerno()
{
   var _loc8_ = char1.avatar;
   _loc8_.head.eyes.gotoAndStop(2);
   _loc8_.head.mouth.gotoAndStop(2);
   var _loc6_ = portal._x - char1._x;
   var _loc5_ = portal._y - (char1._y - 50);
   var _loc7_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
   if(_loc7_ > 30)
   {
      return undefined;
   }
   var _loc3_;
   var _loc4_;
   var _loc9_;
   if(_loc7_ > 2)
   {
      delete char1.onEnterFrame;
      char1._x += _loc6_ / 4;
      char1._y += _loc5_ / 4;
   }
   else
   {
      char1._x = portal._x;
      char1._y = portal._y + 50;
      _loc3_ = _root.camera.scene;
      _loc4_ = _loc3_.attachMovie("Shimmer","shimmer",_loc3_.getNextHighestDepth());
      _loc4_._x = portal._x;
      _loc4_._y = portal._y;
      _loc4_.doStart();
      _loc9_ = _loc3_.attachMovie("CharGlow","charGlow",_loc3_.getNextHighestDepth());
      _loc9_.doStart(char1);
      delete this.onEnterFrame;
   }
}
function shimmerDone()
{
   phase = 0;
   radioSquak("What happened? I haven\'t been able to reach you. Do you have Salerno?");
}
function radioOver()
{
   if(phase == 0)
   {
      char.sayFunction = radioOver;
      _root.manualSay(char,"She\'s gone.");
   }
   else if(phase == 1)
   {
      radioSquak("*Sigh* This is a sad day for all of us. Let\'s get you home.");
   }
   else
   {
      char.avatar.completeEvent("moon_salernoTeleported");
      fadeOut();
   }
   phase++;
}
function fadeOut()
{
   freezeChar();
   var _loc3_ = this.createEmptyMovieClip("fader",this.getNextHighestDepth());
   _loc3_._x = - _root.camera._x - 200;
   _loc3_._y = - _root.camera._y - 200;
   _loc3_.beginFill(0,100);
   _loc3_.moveTo(0,0);
   _loc3_.lineTo(1040,0);
   _loc3_.lineTo(1024,880);
   _loc3_.lineTo(0,880);
   _loc3_.endFill();
   _loc3_._alpha = 0;
   this.onEnterFrame = doFade;
}
function doFade()
{
   this.fader._alpha += 2;
   if(this.fader._alpha >= 100)
   {
      delete this.onEnterFrame;
      char.loadScene("MissInterior");
   }
}
function doWaitFunc(f, waitTime)
{
   timeClip.timer = waitTime;
   timeClip.onEnterFrame = function()
   {
      if(this.timer-- <= 0)
      {
         delete this.onEnterFrame;
         f.apply(_root.camera.scene);
      }
   };
}
function waitGround(sayChar, sayText)
{
   timeClip.timer = waitTime;
   timeClip.onEnterFrame = function()
   {
      if(Math.abs(sayChar._y - sayChar.ground) < 4 && sayChar.speed == 0)
      {
         delete this.onEnterFrame;
         _root.manualSay(sayChar,sayText);
      }
   };
}
function doWaitPan(pChar, func, pMax, noFreeze)
{
   if(noFreeze != true)
   {
      freezeChar();
   }
   if(pMax != null)
   {
      _root.panMax = pMax;
   }
   this.panDone = func;
   panChar = pChar;
   timeClip.onEnterFrame = waitPan;
}
function waitPan()
{
   var _loc5_ = _root.camera._x + panChar._x - 320;
   var _loc3_;
   var _loc4_;
   if(Math.abs(_loc5_) < 20 || panChar._x < 320 && _root.camera._x > -40 || rightLimit - panChar._x < 320 && _root.camera._x + rightLimit < 680)
   {
      _loc3_ = panChar._y - 90;
      _loc4_ = _root.camera._y + _loc3_ - 240;
      if(Math.abs(_loc4_) < 20 || _loc3_ < 240 && _root.camera._y > -40 || downLimit - _loc3_ < 240 && _root.camera._y + downLimit < 520)
      {
         delete this.onEnterFrame;
         _root.panMax = _root.panMaxSave;
         _root.camera.scene.panDone();
      }
   }
}
function shakeScreen()
{
   var maxShake = 4;
   this.shakeDone = false;
   this.onEnterFrame = function()
   {
      if(this.shakeDone == true)
      {
         maxShake -= 0.05;
         if(maxShake <= 0)
         {
            delete this.onEnterFrame;
            delete this.shakeDone;
            return undefined;
         }
      }
      this._x = - maxShake + 2 * maxShake * Math.random();
      if(_root.camera._x + this._x > 0)
      {
         this._x = 0;
      }
      else if(_root.camera._x + this._x + rightLimit < 640)
      {
         this._x = 0;
      }
      this._y = - maxShake + 2 * maxShake * Math.random();
      if(_root.camera._y + this._y > 0)
      {
         this._y = 0;
      }
      else if(_root.camera._y + this._y + downLimit < 480)
      {
         this._y = 0;
      }
   };
}
function doShrink()
{
   this._xscale = this._yscale -= 1;
   if(this._xscale <= 1)
   {
      this._visible = false;
      delete this.onEnterFrame;
   }
}
function doTarget()
{
   char.clickClipTarget(this);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",0,1,13806194,4536617,"open",19,"bags",1,"sears3","lc_salerno","lc_salerno",1,1,1,1);
   char1.checkHits = true;
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Alien Base";
roomNo = 674;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var panMaxSave;
var phase;
var waitNum;
var timeClip;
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
_root.createEmptyMovieClip("dContainer",_root.getNextHighestDepth());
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
playerLook.fullLook = look;
var radioPopup = new CharacterDialog(_root.dContainer,"popups/Moon/dialog.swf");
var _eventManager = new EventManager();
radioPopup.hideWait = 3000;
_eventManager.add(_root.camera.scene.radioPopup,"RadioDialog","Complete",Delegate.create(this,radioOver));
trace("EventManager :: " + _eventManager);
var eyeColorNum;
