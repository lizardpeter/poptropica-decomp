function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 16639670, 15162414, "squint", "thinking", 1, "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 16639670, 15162414, "squint", "thinking", 1, "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 15127808, "squint", "aphrodite", 0, 0, "MTfReporter", "MTfReporter", "MtfReporter", 1, "notepadPaper", 1, 1);
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 11892529, 0, "squint", 18, "mtDancer", 1, "mtDancer", "mtDancer", "mtDancer", 1, 1, "mtDancer", "mtDancer");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 11892529, 0, "squint", 18, "mtDancer", 1, "mtDancer", "mtDancer", "mtDancer", 1, 1, "mtDancer", "mtDancer");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 11892529, 0, "squint", 18, "mtDancer", 1, "mtDancer", "mtDancer", "mtDancer", 1, 1, "mtDancer", "mtDancer");
   char6.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   twirl4._visible = false;
   twirl5._visible = false;
   twirl6._visible = false;
   char4.action("veilDance");
   char5.action("veilDance");
   char6.action("veilDance");
   delete char1.onRollOver;
   delete char1.onPress;
   delete char2.onRollOver;
   delete char2.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
   delete char6.onRollOver;
   delete char6.onPress;
   if(char.avatar.checkEvent("train_totemsFell"))
   {
      totems.gotoAndStop("fallen");
      ropes._visible = false;
      char3._visible = false;
      guardsStarted = true;
      p26.id = p27.id = p28.id = p29.id = p30.id = p31.id = p32.id = p33.id = p34.id = p35.id = p36.id = p37.id = p38.id = p39.id = p40.id = p41.id = "hit";
      p1.id = p2.id = p3.id = p4.id = p5.id = p6.id = p7.id = p8.id = p9.id = p10.id = p11.id = p12.id = p13.id = p14.id = p15.id = p16.id = p17.id = p18.id = p19.id = p20.id = p21.id = p22.id = p23.id = p24.id = p25.id = p42.id = "nohit";
      this.onEnterFrame = onEF;
   }
   else if(char.avatar.checkEvent("train_mid2ChaseStarted"))
   {
      char3._visible = false;
      guardsStarted = true;
      p26.id = p27.id = p28.id = p29.id = p30.id = p31.id = p32.id = p33.id = p34.id = p35.id = p36.id = p37.id = p38.id = p39.id = p40.id = p41.id = "nohit";
      this.onEnterFrame = waitForFallEF;
   }
   else
   {
      p26.id = p27.id = p28.id = p29.id = p30.id = p31.id = p32.id = p33.id = p34.id = p35.id = p36.id = p37.id = p38.id = p39.id = p40.id = p41.id = "nohit";
      this.onEnterFrame = waitForDanceSequence;
   }
   _root.convertToBitmap(totems.t1Cont.totem1, true);
   _root.convertToBitmap(totems.t2Cont.totem2, true);
   _root.convertToBitmap(totems.t3Cont.totem1, true);
   _root.convertToBitmap(totems.t4Cont.totem2, true);
   ferrisExit.targetFunction = function()
   {
      if(!char.avatar.checkEvent("train_totemsFell"))
      {
         char.avatar.completeEvent("train_totemsFell");
      }
      char.loadScene("FerrisWheel", 3843, 4212);
   };
}
function init2()
{
}
function waitForDanceSequence()
{
   if(char._x < 5000)
   {
      _root.takeClick._visible = true;
      char.airControl = false;
      char.mouseFollow = false;
      var wait = 0;
      char.clickClipTarget(danceTarget);
      danceTarget.targetFunction = function()
      {
         panChar = char5;
         char._xscale = 100;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 30)
            {
               wait = 0;
               char4._visible = char5._visible = char6._visible = false;
               twirl4._visible = twirl5._visible = twirl6._visible = true;
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 60)
                  {
                     char4._visible = char5._visible = char6._visible = true;
                     twirl4._visible = twirl5._visible = twirl6._visible = false;
                     panChar = char;
                     char.sayFunction = function()
                     {
                        _root.takeClick._visible = false;
                     };
                     _root.manualSay(char, "Wow. Uh...\nexcuse me...");
                     this.onEnterFrame = waitForChaseSequence;
                  }
               };
            }
         };
      };
      delete this.onEnterFrame;
   }
}
function waitForChaseSequence()
{
   if(char._x < 3728)
   {
      _root.takeClick._visible = true;
      char.airControl = false;
      char.mouseFollow = false;
      char.clickClipTarget(walkTarget);
      walkTarget.targetFunction = function()
      {
         panChar = char3;
         char3.action("cry");
         this.onEnterFrame = function()
         {
            if(char3.charState == "stand")
            {
               _root.manualSay(char3, "There! Up on the ledge!");
               char3.sayFunction = function()
               {
                  _root.manualSay(char3, "Help! Guards! Help!");
                  char3.sayFunction = function()
                  {
                     guardsStarted = true;
                     walkTarget.onEnterFrame = function()
                     {
                        if(char3.charState == "stand")
                        {
                           char3.canRun = true;
                           char3.clickClipTarget(leMondeTarget);
                           char3.reachedTargetFunction = function()
                           {
                              char.avatar.completeEvent("train_mid2ChaseStarted");
                              char3._visible = false;
                              _root.takeClick._visible = false;
                              panChar = char;
                              delete this.reachedTargetFunction;
                           };
                           delete this.onEnterFrame;
                        }
                     };
                     _root.camera.scene.onEnterFrame = waitForFallEF;
                     char3.action("laugh");
                     delete this.sayFunction;
                  };
               };
               delete this.onEnterFrame;
            }
         };
      };
      delete this.onEnterFrame;
   }
}
function waitForFallEF() /*: 5 */
{
   if(char.currentHit == p21 || char.currentHit == p22 || char.currentHit == p23 || char.currentHit == p24 || char.currentHit == p25)
   {
      _root.takeClick._visible = true;
      guardsStarted = false;
      char1.canRun = true;
      char2.canRun = true;
      char.clickClipTarget(p24);
      p24.targetFunction = function()
      {
         var _loc3_ = char1.onEnterFrame;
         var _loc2_ = char2.onEnterFrame;
         delete char1.onEnterFrame;
         delete char2.onEnterFrame;
         char1._x = 2777;
         char2._x = 2960;
         char1.onEnterFrame = _loc3_;
         char2.onEnterFrame = _loc2_;
         panChar = panTarget;
         char1.clickClipTarget(guard1Target);
         char1.reachedTargetFunction = function()
         {
            guard1InPos = true;
            delete this.reachedTargetFunction;
         };
         char2.clickClipTarget(guard2Target);
         char2.reachedTargetFunction = function()
         {
            guard2InPos = true;
            delete this.reachedTargetFunction;
         };
         delete this.targetFunction;
      };
      this.onEnterFrame = function()
      {
         if(guard1InPos && guard2InPos && char1.charState == "stand" && char2.charState == "stand")
         {
            char1._xscale = -100;
            char1.action("push");
            char2._xscale = 100;
            char2.action("push");
            totems.play();
            var wait = 0;
            this.onEnterFrame = function()
            {
               wait++;
               if(wait > 55)
               {
                  _root.takeClick._visible = false;
                  p1.id = p2.id = p3.id = p4.id = p5.id = p6.id = p7.id = p8.id = p9.id = p10.id = p11.id = p12.id = p13.id = p14.id = p15.id = p16.id = p17.id = p18.id = p19.id = p20.id = p21.id = p22.id = p23.id = p24.id = p25.id = p42.id = "nohit";
                  p26.id = p27.id = p28.id = p29.id = p30.id = p31.id = p32.id = p33.id = p34.id = p35.id = p36.id = p37.id = p38.id = p39.id = p40.id = p41.id = "hit";
                  char.enemyHit(char, -2, -25, -25, "ouch");
                  char.ground = baseGround;
                  char.currentHit = null;
                  char1.action("laugh");
                  char2.action("celebrate");
                  wait = 0;
                  this.onEnterFrame = function()
                  {
                     panTarget._x -= 40;
                     wait++;
                     if(wait > 50)
                     {
                        panChar = char;
                        guardsStarted = true;
                        this.onEnterFrame = onEF;
                     }
                  };
               }
            };
         }
      };
   }
   onEF();
}
function onEF()
{
   if(guardsStarted)
   {
      char1.maxSpeed = char1.runMaxSpeed + 5;
      char2.maxSpeed = char2.runMaxSpeed;
      char1.clickTarget(char._x, baseGround);
      char2.clickTarget(char._x - 50, baseGround);
      if(char1.hit.hitTest(char.hit))
      {
         _root.popup("Train/loseScreen.swf", true, false, true);
      }
      if(char1.hit.hitTest(char.hit))
      {
         _root.popup("Train/loseScreen.swf", true, false, true);
      }
   }
}
function doRetry()
{
   char.loadScene(_root.desc, 5120, 755);
}
function doQuit()
{
   char.exitRoom(midRightExit);
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 1365;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Midway Left";
roomNo = 487;
var guard1InPos = false;
var guard2InPos = false;
var guardsStarted = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
