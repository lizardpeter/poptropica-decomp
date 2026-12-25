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
   char1.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 4536617, "open", 19, "bags", "lc_astronaut", "sears3", "lc_salerno", "lc_salerno", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   keyCard._visible = keyCardAnimation._visible = false;
   initEyeColor();
   sharedContent.setZeroGravity(char);
   sharedContent.setZeroGravity(char1);
   char.vSpeed = -2;
   char1.speed = char1.vSpeed = 0;
   char1.accel = char1.vAccel = 0;
   if(char.avatar.checkEvent("moon_salernoEscaped"))
   {
      setEmpty();
      if(!char.avatar.checkItem(keyCardNum))
      {
         showKeyCard();
      }
   }
   else if(!char.avatar.checkItem(deviceNum))
   {
      setEmpty();
   }
   else
   {
      setFindSalerno();
   }
}
function init2()
{
}
function setEmpty()
{
   char1._visible = false;
   delete char1.onEnterFrame;
}
function setFindSalerno()
{
   char1.onPress = function()
   {
      delete char1.onRollOver;
      delete char1.onPress;
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.speed = char.vSpeed = 0;
      char.clickClipTarget(talkTarget);
   };
   talkTarget.targetFunction = function()
   {
      char.speed = char.vSpeed = 0;
      char.accel = char.vAccel = 0;
      char._xscale = -char.charScale;
      char.turn = 0;
      char.avatar._rotation = 0;
      _root.manualSay(char, "Come on out, Salerno.\nI'm here to take you home.");
      char.sayFunction = function()
      {
         useTargetControl = true;
         char1.clickClipTarget(salernoTarget);
      };
   };
   salernoTarget.targetFunction = function()
   {
      char1.speed = char1.vSpeed = 0;
      char1.accel = char1.vAccel = 0;
      char1._xscale = char1.charScale;
      char1.turn = 0;
      char1.avatar._rotation = 0;
      startDialogue();
   };
   light = char1.avatar.body.createEmptyMovieClip("light", 100);
   light._x = 20;
   light._y = 20;
   light._xscale = light._yscale = 300;
   light.loadMovie("scenes/islandMoon/assets/flashingLight.swf");
}
function startDialogue()
{
   panChar = char1;
   _root.manualSay(char1, "I can't go yet. Not when\nI'm so close to finding the\nlast alien structure!");
   char1.sayFunction = function()
   {
      _root.manualSay(char, "How can you be sure that\nthey were built by aliens?");
      char.sayFunction = function()
      {
         _root.manualSay(char1, "Carbon dating showed the artifacts\nto be older than the moon itself.\nThey were *placed* here!");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "There must be another explanation.");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "They're radioactive. If only I had\nthe Geiger counter, I would have\nfound the last one by now.");
               char1.sayFunction = function()
               {
                  _root.manualSay(char, "I really think you\nshould come with me.");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char1, "Never!");
                     char1.sayFunction = function()
                     {
                        delete this.sayFunction;
                        useTargetControl = true;
                        char1.clickClipTarget(doorTarget);
                        doorTarget.targetFunction = function()
                        {
                           delete this.targetFunction;
                           openDoor();
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function openDoor()
{
   doors.play();
   delete char1.onEnterFrame;
   wait = 0;
   keyCardAnimation._visible = true;
   keyCardAnimation.play();
   onEnterFrame = function()
   {
      char1.speed += 0.4;
      char1.vSpeed += -0.5;
      char1._x += char1.speed;
      char1._y += char1.vSpeed;
      char1.avatar._rotation += 5;
      char.speed += 0.15;
      char.vSpeed += -0.02;
      wait++;
      this._x = 2 * Math.sin(wait / 1.5);
      if(wait > 155)
      {
         delete onEnterFrame;
         doors.play();
         this._x = 0;
         keyCardAnimation.play();
      }
      else if(wait == 30)
      {
         char.avatar.head.mouth.gotoAndStop("ooh");
         char.clickClipTarget(escapeTarget);
      }
   };
   escapeTarget.targetFunction = function()
   {
      _root.manualSay(char, "She got away!");
      char.avatar.completeEvent("moon_salernoEscaped");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         radioSquak("What are you waiting for? Get after her!");
      };
   };
}
function showKeyCard()
{
   _root.takeClick._visible = false;
   panChar = char;
   keyCard._visible = true;
   keyCard.onRollOver = _root.useArrow;
   keyCard.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   keyCard.onEnterFrame = function()
   {
      if(this.hit.hitTest(char.avatar.hit))
      {
         delete this.onEnterFrame;
         this._visible = false;
         this._visible = false;
         char.avatar.getItem(keyCardNum);
         _root.pickedItem = keyCardNum;
         _root.popup("getcard.swf");
      }
   };
}
baseGround = 500;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moon Biodome 2";
roomNo = 671;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
