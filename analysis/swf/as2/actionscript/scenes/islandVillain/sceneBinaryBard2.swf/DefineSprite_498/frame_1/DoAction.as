function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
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
   timeEffect = _root.createEmptyMovieClip("timeEffectMC",_root.navDepth - 10);
   timeEffect.cacheAsBitmap = true;
   loader.loadClip("scenes/islandVillain/assets/timeEffect.swf",timeEffect);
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
   _root.nextFrame();
}
function init()
{
   initTimeEffect();
   finalDoor.onRollOver = _root.useArrow;
   finalDoor.onPress = function()
   {
      _root.manualSay(char,"It looks like I need\na key to get inside.");
   };
   if(!char.avatar.checkItem(diamondDrillNum))
   {
      diamondDrill.onRollOver = _root.useArrow;
      diamondDrill.onPress = function()
      {
         char.clickClipTarget(diamondDrill);
      };
   }
   else
   {
      diamondDrill._visible = false;
   }
}
function init2()
{
   savedCharEOF = char.onEnterFrame;
}
function stopTime($stop)
{
   if($stop == true)
   {
      platforms1.stop();
      platforms2.stop();
      platforms3.stop();
      platforms4.stop();
      platforms5.stop();
      platforms6.stop();
      platforms7.stop();
   }
   else
   {
      platforms1.play();
      platforms2.play();
      platforms3.play();
      platforms4.play();
      platforms5.play();
      platforms6.play();
      platforms7.play();
   }
}
function recover()
{
   recovered = true;
}
function StunChar($dir, $from)
{
   var _loc3_ = 0;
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
      char.avatar.onEnterFrame = Delegate.create(this,Recover);
   }
   else
   {
      char.hurting = true;
      char.ground = _root.camera.scene.baseGround;
      char.Static = true;
      char.avatar.onEnterFrame = Delegate.create(this,Recover);
   }
   if($dir == "right")
   {
      char.vSpeed = _loc4_;
      char.speed = _loc3_;
   }
   else
   {
      char.vSpeed = _loc4_;
      char.speed = - _loc3_;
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
baseGround = 1758;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Villain Binary Bard 2";
roomNo = 696;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var recovered = true;
var catapult1_plat = "hit";
var catapult2_plat = "hit";
var atFinalDoor = false;
var cataFired = false;
var registerHit = false;
var savedCharEOF;
_root.loadSceneChars(0);
loadSharedContent();
this.onEnterFrame = function()
{
   if(char.avatar.hit.hitTest(diamondDrill) && !char.avatar.checkItem(diamondDrillNum))
   {
      delete diamondDrill.onRollOver;
      delete diamondDrill.onRelease;
      _root.pickedItem = diamondDrillNum;
      _root.popup("getcard.swf");
      char.avatar.getItem(diamondDrillNum);
      diamondDrill._visible = false;
   }
   if(char.avatar.hit.hitTest(finalDoorArea))
   {
      atFinalDoor = true;
   }
   else
   {
      atFinalDoor = false;
   }
   hit1._x = spikes1._x = platforms1._x + platforms1.spore1._x;
   hit1._y = spikes1._y = platforms1._y + platforms1.spore1._y;
   hit1._rotation = spikes1._rotation = platforms1.spore1._rotation;
   hit2._x = spikes2._x = platforms2._x + platforms2.spore2._x;
   hit2._y = spikes2._y = platforms2._y + platforms2.spore2._y;
   hit2._rotation = spikes2._rotation = platforms2.spore2._rotation;
   hit3._x = spikes3._x = platforms2._x + platforms2.spore3._x;
   hit3._y = spikes3._y = platforms2._y + platforms2.spore3._y;
   hit3._rotation = spikes3._rotation = platforms2.spore3._rotation;
   hit4._x = spikes4._x = platforms3._x + platforms3.spore4._x;
   hit4._y = spikes4._y = platforms3._y + platforms3.spore4._y;
   hit4._rotation = spikes4._rotation = platforms3.spore4._rotation;
   hit5._x = spikes5._x = platforms3._x + platforms3.spore5._x;
   hit5._y = spikes5._y = platforms3._y + platforms3.spore5._y;
   hit5._rotation = spikes5._rotation = platforms3.spore5._rotation;
   hit6._x = spikes6._x = platforms4._x + platforms4.spore6._x;
   hit6._y = spikes6._y = platforms4._y + platforms4.spore6._y;
   hit6._rotation = spikes6._rotation = platforms4.spore6._rotation;
   hit7._x = spikes7._x = platforms4._x + platforms4.spore7._x;
   hit7._y = spikes7._y = platforms4._y + platforms4.spore7._y;
   hit7._rotation = spikes7._rotation = platforms4.spore7._rotation;
   hit8._x = spikes8._x = platforms4._x + platforms4.spore8._x;
   hit8._y = spikes8._y = platforms4._y + platforms4.spore8._y;
   hit8._rotation = spikes8._rotation = platforms4.spore8._rotation;
   hit9._x = spikes9._x = platforms5._x + platforms5.spore9._x;
   hit9._y = spikes9._y = platforms5._y + platforms5.spore9._y;
   hit9._rotation = spikes9._rotation = platforms5.spore9._rotation;
   hit10._x = spikes10._x = platforms5._x + platforms5.spore10._x;
   hit10._y = spikes10._y = platforms5._y + platforms5.spore10._y;
   hit10._rotation = spikes10._rotation = platforms5.spore10._rotation;
   hit11._x = spikes11._x = platforms6._x + platforms6.spore11._x;
   hit11._y = spikes11._y = platforms6._y + platforms6.spore11._y;
   hit11._rotation = spikes11._rotation = platforms6.spore11._rotation;
   hit12._x = spikes12._x = platforms7._x + platforms7.spore12._x;
   hit12._y = spikes12._y = platforms7._y + platforms7.spore12._y;
   hit12._rotation = spikes12._rotation = platforms7.spore12._rotation;
   var _loc4_ = 1;
   while(_loc4_ <= 12)
   {
      if(this["hit" + _loc4_]._rotation > 65 || this["hit" + _loc4_]._rotation < -65 || timeFrozen != true)
      {
         this["hit" + _loc4_].id = null;
         this["hit" + _loc4_].funcName = null;
         this["hit" + _loc4_]._alpha = 0;
      }
      else if(!char.hurting)
      {
         this["hit" + _loc4_].id = "hit";
         this["hit" + _loc4_].funcName = "platformHit";
         this["hit" + _loc4_]._alpha = 100;
         registerHit = true;
      }
      _loc4_ = _loc4_ + 1;
   }
   var _loc6_;
   if(registerHit == true && timeFrozen == false)
   {
      _loc6_ = 1;
      while(_loc6_ <= 12)
      {
         if(char.currentHit == this["hit" + _loc6_])
         {
            char.down();
         }
         _loc6_ = _loc6_ + 1;
      }
      registerHit = false;
   }
   var _loc5_ = 1;
   while(_loc5_ <= 12)
   {
      if(char.avatar.hit.hitTest(this["spikes" + _loc5_]))
      {
         if(!char.hurting && recovered == true)
         {
            char.hitChar(0,-10,0,"ouch");
            recovered = false;
            _global.setTimeout(Delegate.create(this,recover),2000);
         }
      }
      _loc5_ = _loc5_ + 1;
   }
};
