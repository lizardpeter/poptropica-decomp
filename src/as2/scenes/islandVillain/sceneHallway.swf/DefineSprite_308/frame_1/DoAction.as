function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 10066329, "squint", 131, "mustache2", 1, "mtcleveland", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
   char1.avatar.nextFrame();
   char2.createNPC(100, 0, 0, 0, "specific", 1, 1, 13806194, 4536617, "squint", 69, 1, 1, "sears6", "securityguard1", "securityguard1", 1, 1, 1, "securityguard1");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   dryer1.stop();
   dryer2.stop();
   picInsert._visible = false;
   approved._visible = false;
   skeleton._visible = false;
   if(char._x > 1241 && char._x < 2961)
   {
      char._x = 543;
   }
   if(char.avatar.checkEvent("villain_day2Start") || char.avatar.checkItem(medallionNum))
   {
      char1._visible = false;
      char2._visible = false;
      delete char1.onRollOver;
      delete char1.onPress;
      delete char2.onRollOver;
      delete char2.onPress;
      gate1.clamp.gotoAndStop(45);
      gate2.clamp.gotoAndStop(45);
      barrier1.id = "nohit";
      barrier2.id = "nohit";
   }
   else if(char.avatar.checkEvent("villain_passedSecurity"))
   {
      char2.interaction = "phrase";
      char2.talkyText = "If you know what's good\nfor you, you'll leave as\nfast as you can.";
      outsideDoor.gotoAndStop(1);
      if(char._x > 1200)
      {
         char1._x = 3145;
         char1._xscale = -100;
         char1.clickTarget(3145, 608);
      }
      setupSecondDialog();
   }
   else
   {
      char2.interaction = "chat";
      char2.q1 = "What is this place?";
      char2.a1 = "Welcome to Erewhon Prison, the\nworld’s most advanced supermax facility.\nWe’ve got the worst of the worst\ncriminals locked up inside.";
      char2.q2 = "Why did Dr. Jupiter\nask me here?";
      char2.a2 = "*sigh* I’ll let him explain.\nBut if you know what’s good for you,\nyou’ll turn around and leave right now.";
      char2.q3 = "I’m not afraid.";
      char2.a3 = "You should be.";
      outsideDoor.gotoAndStop(2);
      setupInitialConversation();
   }
   msg1._visible = false;
   msg2._visible = false;
   msg3._visible = false;
   msg4._visible = false;
   msg5._visible = false;
   belt1.track.stop();
   belt2.track.stop();
   belt3.track.stop();
   belt4.track.stop();
   belt5.track.stop();
}
function init2()
{
}
function setupSecondDialog()
{
   char1.interaction = "phrase";
   char1.talkyText = "You've already\npassed security.";
   char1.sayFunction = function()
   {
      gate1.clamp.play();
      gate2.clamp.play();
      barrier1.id = "nohit";
      barrier2.id = "nohit";
      delete this.sayFunction;
   };
}
function setupInitialConversation()
{
   char1.interaction = "chat";
   char1.q1 = "This place is amazing!";
   char1.a1 = "Everything's state of\nthe art.";
   char1.q2 = "Can I go in?";
   char1.a2 = "You'll have to\npass through the\nsecurity measures.";
   char1.q3 = "Well, let's go.";
   char1.a3 = "It's your life...";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      delete this.askFunction;
   };
   char1.chatFunction3 = function()
   {
      gate1.clamp.play();
      barrier1.id = "nohit";
      barrier2.id = "nohit";
      var wait = 0;
      this.hit.onEnterFrame = function()
      {
         wait++;
         if(wait > 30)
         {
            char.clickClipTarget(charTarget);
            charTarget.targetFunction = function()
            {
               gate1.clamp.play();
               _root.manualSay(char1, "Good luck.");
               char1.sayFunction = function()
               {
                  startPhase1();
                  delete this.sayFunction;
               };
               delete this.targetFunction;
            };
            delete this.onEnterFrame;
         }
      };
      delete this.chatFunction3;
   };
}
function startPhase1()
{
   skeleton._xscale = char._xscale;
   skeleton._yscale = char._yscale;
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 1470)
      {
         char._x += 3;
      }
      else
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         xrayLines.play();
         waitForPhase2();
      }
   };
}
function waitForPhase2()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 15)
      {
         skeleton._visible = true;
         skeleton.play();
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 30 && xrayLights._currentframe == 1)
            {
               xrayLights.gotoAndStop(2);
               msg1._visible = true;
               msg1.play();
            }
            if(wait > 60)
            {
               startPhase2();
            }
         };
      }
   };
}
function startPhase2()
{
   removeGlow();
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 1770)
      {
         char._x += 3;
      }
      else
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         lasers.gotoAndPlay(2);
         delete this.onEnterFrame;
      }
   };
}
function removeGlow() /*: 3 */
{
   var power = 4;
   char.hit.onEnterFrame = function()
   {
      if(power > 0)
      {
         power -= 0.02;
         _loc2_ = new flash.filters.GlowFilter(7979263, 1, 10, 10, power, power, false, false);
         this._parent.filters = [_loc2_];
      }
      else
      {
         this._parent.filters = [];
         delete this.onEnterFrame;
      }
   };
}
function finishPhase2()
{
   msg2._visible = true;
   msg2.play();
   waitForPhase3();
}
function waitForPhase3()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         startPhase3();
      }
   };
}
function startPhase3()
{
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 2111)
      {
         char._x += 3;
      }
      else
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         shower.runShower();
         delete this.onEnterFrame;
      }
   };
}
function waitForPhase4()
{
   msg3._visible = true;
   msg3.play();
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         startPhase4();
      }
   };
}
function startPhase4()
{
   char.action("stand");
   _root.manualSay(char, "That will wake\nyou up.");
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 2420)
      {
         char._x += 3;
      }
      else
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         dryer1.play();
         dryer2.play();
         fan1.play();
         fan2.play();
         fan3.play();
         char.action("roll");
         this.onEnterFrame = function()
         {
            char.spin = 30;
            if(char.charState == null || char.charState == "stand")
            {
               char.rolling = true;
               char.action("roll");
            }
         };
      }
   };
}
function finishPhase4()
{
   dryer1.stop();
   dryer2.stop();
   msg4._visible = true;
   msg4.play();
   waitForPhase5();
}
function waitForPhase5()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         _root.manualSay(char, "I'm not feeling\nso good...");
         startPhase5();
      }
   };
}
function startPhase5()
{
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 2719)
      {
         char._x += 3;
      }
      else
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         takePicture();
         msg5._visible = true;
         msg5.play();
         waitForPhase6();
      }
   };
}
function waitForPhase6()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         startPhase6();
      }
   };
}
function startPhase6()
{
   char.avatar.completeEvent("villain_passedSecurity");
   approved._visible = true;
   gate2.clamp.play();
   belt1.track.play();
   belt2.track.play();
   belt3.track.play();
   belt4.track.play();
   belt5.track.play();
   this.onEnterFrame = function()
   {
      if(char._x < 2889)
      {
         char._x += 3;
      }
      else
      {
         barrier2.id = "nohit";
         charTarget._x = 3098;
         charTarget._y = 607;
         char.clickClipTarget(charTarget);
         waitForFinish();
      }
   };
}
function waitForFinish()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         belt1.track.stop();
         belt2.track.stop();
         belt3.track.stop();
         belt4.track.stop();
         belt5.track.stop();
         gate2.clamp.play();
         barrier2.id = "hit";
         _root.takeClick._visible = false;
         delete this.onEnterFrame;
      }
   };
}
function takePicture()
{
   cameraFlash.play();
   picInsert._visible = true;
   var charMatrix = new flash.geom.Matrix();
   var charBitmap = new flash.display.BitmapData(mirrorMask._width, mirrorMask._height, true, 16777215);
   charMatrix.translate(200, 200);
   mirrorMask.attachBitmap(charBitmap, 1);
   mirrorMask._alpha = 100;
   mirrorMask.onEnterFrame = function()
   {
      if(char._xscale == 100)
      {
      }
      else
      {
      }
      this._xscale = char._xscale;
      charBitmap.fillRect(charBitmap.rectangle, 0);
      charBitmap.draw(this._parent.char, charMatrix);
      delete this.onEnterFrame;
   };
}
baseGround = 608;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway";
roomNo = 691;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
