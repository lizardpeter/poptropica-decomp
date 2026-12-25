function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initTimeEffect()
{
   function movieLoaded(mc)
   {
      loader.removeListener(listener);
      delete loader;
      delete this.onLoadInit;
      timeEffect.effect._visible = false;
      if(_root.camera.scene.char.avatar.itemFrame != "sv_watch")
      {
         timeEffect.stopWatch._visible = false;
      }
   }
   var loader = new MovieClipLoader();
   var listener = new Object();
   loader.addListener(listener);
   listener.onLoadInit = movieLoaded;
   timeEffect = _root.createEmptyMovieClip("timeEffectMC", _root.navDepth - 10);
   timeEffect.cacheAsBitmap = true;
   loader.loadClip("scenes/islandVillain/assets/timeEffect.swf", timeEffect);
}
function readyStopWatch()
{
   timeEffect.stopWatch._visible = true;
}
function stowStopWatch()
{
   timeEffect.stopWatch._visible = false;
}
function stopWatchEffect($on)
{
   _root.trc("Stopping time: " + $on);
   if($on == true)
   {
      timeEffect.effect._visible = true;
      timeEffect.stopWatch.gotoAndPlay("start");
      timeFrozen = true;
      coolDown = true;
      _root.trc("STcd: " + coolDown);
   }
   else
   {
      timeEffect.effect._visible = false;
      timeEffect.stopWatch.gotoAndPlay("in");
      timeFrozen = false;
   }
   stopTime($on);
}
function resetStopWatch()
{
   _root.trc("RESET TIME");
   coolDown = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 15121823, 5982515, 1, 14, "mordred", 1, "mordred", "mordred", "mordred", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 15121823, 5982515, 1, 14, "mordred", 1, "mordred", "mordred", "mordred", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale = -100;
   char2._visible = false;
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("villain_mordredGone"))
   {
      char1.onPress = function()
      {
         _root.manualSay(char1, "I can't escape this room!\nThe door seems to\nhave a mind of its own!");
         char1.action("grief");
         talkedToMordred = true;
      };
      char1.interaction = "none";
      char1.avatar.foot1._x = -30;
      char1.avatar.foot2._x = -70;
      char1.avatar.foot1._y = 60;
      char1.avatar.foot2._y = 50;
      char1.avatar.foot1._rotation = 70;
      char1.avatar.foot2._rotation = 70;
      char1.avatar._y = char1.avatarStartY -= 30;
      char1.talkHeight = 150;
   }
   else
   {
      char1._visible = false;
   }
   door1wall.id = null;
   door2wall.id = null;
   door3wall.id = null;
   door4wall.id = null;
   mPaintinClick.onRollOver = _root.useArrow;
   mPaintinClick.onPress = function()
   {
      _root.manualSay(char, "I think this was\nwhen Mordred started to\nfall into madness.");
   };
   entranceDoor.onRollOver = _root.exitClickRollOver;
   entranceDoor.onPress = function()
   {
      char.clickClipTarget(entranceDoor);
      entranceDoor.targetFunction = function()
      {
         sharedContent.startWakeEffect();
      };
   };
   initTimeEffect();
}
function init2()
{
}
function activateMerlin()
{
   merlin.damp = 0.8;
   merlin._visible = true;
   if(!timeFrozen)
   {
      merlin.onEnterFrame = merlin.savedEOF;
   }
   merlinActive = true;
   merlinAttacking = false;
   _global.setTimeout(Delegate.create(this, merlinAttack), 2500);
}
function merlinAttack()
{
   _root.trc("Merlin Attack!");
   if(merlinActive)
   {
      merlin.damp = 1;
      merlinAttacking = true;
      _global.setTimeout(Delegate.create(this, activateMerlin), 1000);
   }
}
function activateMouse()
{
   mouseHiding = false;
   mouse._visible = true;
   mouseActive = true;
   mouse.targ = char;
   _global.setTimeout(Delegate.create(this, hideMouse), 2000);
}
function hideMouse()
{
   mouseHiding = true;
   if(Math.abs(hole1._x - mouse._x) > Math.abs(hole2._x - mouse._x))
   {
      mouse.targ = hole1;
   }
   else
   {
      mouse.targ = hole2;
   }
   if(mouseActive == true)
   {
      _global.setTimeout(Delegate.create(this, activateMouse), 3000);
   }
}
function stopTime($stop)
{
   if($stop == true)
   {
      door1.stop();
      door2.stop();
      door3.stop();
      door4.stop();
      if(merlinActive || progress3 == true)
      {
         delete merlin.onEnterFrame;
      }
      if(mouseActive || progress4 == true)
      {
         delete mouse.onEnterFrame;
      }
      if(!char.avatar.checkEvent("villain_mordredGone") && door1_open == true)
      {
         timeEffect.stopWatch.stop();
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char1._visible = false;
         delete char1.onPress;
         char2._visible = true;
         delete char1.sayFunction;
         _root.hideSay(char1.targetPlayer);
         _root.hideSay(char1);
         panChar = char2;
         _root.manualSay(char2, "Brilliant!\nFrozen time will allow\nme to slip through!");
         char2.sayFunction = function()
         {
            delete char2.sayFunction;
            panChar = char;
            char2.canRun = true;
            char2.clickClipTarget(mordredPoint1);
            char2.reachedTargetFunction = function()
            {
               char.avatar.completeEvent("villain_mordredGone");
               char2._visible = false;
               _root.takeClick._visible = false;
               timeEffect.stopWatch.play();
            };
         };
      }
   }
   else
   {
      if(merlinActive == true || progress3 == true)
      {
         merlin.onEnterFrame = merlin.savedEOF;
      }
      if(mouseActive == true || progress4 == true)
      {
         mouse.onEnterFrame = mouse.savedEOF;
      }
      if(door1_shut == false)
      {
         door1.play();
      }
      if(door2_shut == false)
      {
         door2.play();
      }
      if(door3_shut == false)
      {
         door3.play();
      }
   }
}
function checkCollisions()
{
   for(var _loc5_ = 1; _loc5_ <= 3; _loc5_++)
   {
      if(char.hitTest(this["door" + _loc5_ + "hit"]) && this["progress" + _loc5_] == false)
      {
         if(stunned == false && this["door" + _loc5_ + "_open"] == false)
         {
            StunChar();
            if(talkedToMordred == true && mordredCommented == false && timeFrozen == false)
            {
               mordredCommented = true;
               _root.manualSay(char1, "You see,\nI already tried that.");
               char1.sayFunction = function()
               {
                  delete char1.sayFunction;
                  _root.manualSay(char1, "If only there was a\nway to slow it down!");
                  _global.setTimeout(Delegate.create(this, resetMordred), 4000);
               };
            }
         }
      }
   }
   if(char.avatar.hit.hitTest(merlin.body) && merlinActive == true && char._y > 280 && timeFrozen == false)
   {
      StunChar();
   }
   if(char.avatar.hit.hitTest(mouse) && mouseActive == true && mouseHiding == false && timeFrozen == false)
   {
      StunChar();
   }
   mousePlat._x = mouse._x;
   mousePlat._y = mouse._y - 35;
   if(timeFrozen == true && mouse._visible == true)
   {
      mousePlat.id = "hit";
   }
   else
   {
      mousePlat.id = null;
   }
   for(var _loc4_ = 1; _loc4_ <= 4; _loc4_++)
   {
      if(char.hitTest(this["progressHit" + _loc4_]) && this["progress" + _loc4_] == false)
      {
         _root.trc("Progress " + _loc4_);
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char._xscale = 100;
         this["progress" + _loc4_] = true;
         panChar = this["doorCam" + _loc4_];
         if(door1_shut == false)
         {
            _global.setTimeout(Delegate.create(this, checkDoor), 1000);
         }
         else
         {
            _global.setTimeout(Delegate.create(this, resumeProgress), 2000);
         }
         this["door" + _loc4_ + "_shut"] = true;
         this["door" + _loc4_].play();
         this["event" + _loc4_].play();
         this["door" + _loc4_ + "wall"].id = "hit";
         stopWatchEffect(false);
         if(_loc4_ == 3)
         {
            merlinActive = false;
         }
         if(_loc4_ == 4)
         {
            mouseActive = false;
            redEye.play();
         }
      }
   }
}
function resetMordred()
{
   mordredCommented = false;
}
function checkDoor()
{
   char.clickClipTarget(charPoint1);
   _global.setTimeout(Delegate.create(this, commentOnDoor), 2500);
}
function commentOnDoor()
{
   char.clickClipTarget(null);
   _root.manualSay(char, "Well...\nLooks like there's\nno going back.");
   char.sayFunction = function()
   {
      resumeProgress();
   };
}
function resumeProgress()
{
   _root.takeClick._visible = false;
   panChar = char;
}
function StunChar($dir, $from)
{
   _root.trc("STUN!");
   var _loc3_ = 10;
   var _loc4_ = -6;
   char.action("hurt");
   stunned = true;
   if(char.jumping == false && char.charState != "jump")
   {
      char.jumping = true;
      char.charState = "jump";
      char.hurting = true;
      char.ground = _root.camera.scene.baseGround;
      char.Static = true;
      char.avatar.onEnterFrame = Delegate.create(this, Recover);
   }
   else
   {
      char.hurting = true;
      char.ground = _root.camera.scene.baseGround;
      char.Static = true;
      char.avatar.onEnterFrame = Delegate.create(this, Recover);
   }
   if($dir == "right")
   {
      char.vSpeed = _loc4_;
      char.speed = _loc3_;
   }
   else
   {
      char.vSpeed = _loc4_;
      char.speed = -_loc3_;
   }
}
function Recover()
{
   UpdateCoords(char);
   if(char.hurting == false)
   {
      char.speed = 0;
      char.avatar.onEnterFrame = null;
   }
   stunned = false;
}
function UpdateCoords($char)
{
   $char.targetX = $char._x;
   $char.targetY = $char._y;
   $char.Static = true;
}
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
var enableStopWatch = true;
var timeFrozen = false;
var coolDown = false;
var timeEffect;
var keyListener = new Object();
keyListener.onKeyDown = function()
{
   if(Key.getCode() == 32)
   {
      _root.trc(coolDown);
      if(timeFrozen == false && coolDown == false && timeEffect.stopWatch._visible == true)
      {
         stopWatchEffect(true);
      }
   }
};
Key.addListener(keyListener);
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Villain Binary Bard 1";
roomNo = 696;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
loadSharedContent();
var useStopwatch = true;
var progress = false;
var door1_open = false;
var door2_open = false;
var door3_open = false;
var door4_open = false;
var door1_shut = false;
var door2_shut = false;
var door3_shut = false;
var door4_shut = false;
var progress1 = false;
var progress2 = false;
var progress3 = false;
var progress4 = false;
var stunned = false;
var talkedToMordred = false;
var mordredCommented = false;
var mordredInScene = true;
var merlinActive = false;
merlin._visible = false;
var mouseActive = false;
mouse._visible = false;
var mouseHiding = false;
this.onEnterFrame = checkCollisions;
