function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1]);
   _root.loadSceneChars(1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 3363413, 10066329, "squint", 1, 1, "GSrNews0", 1, "GSrNews", 1, 1, "Paper", 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   takeClick._visible = false;
   announcer.skipBtn._visible = false;
   delete char1.onRollOver;
   delete char1.onPress;
   _root.navBar._visible = false;
   timer._visible = false;
   char._xscale = -100;
   float1.onEnterFrame = function()
   {
      fPlat1._y = float1._y + 992;
      fPlat2._y = float2._y + 992;
      fPlat3._y = float3._y + 992;
      fPlat4._y = float4._y + 992;
      fPlat5._y = float5._y + 992;
   };
   startWheels();
   startFloatPlatforms();
   float5.onEnterFrame = onEF;
   runIntro();
   startTimer();
}
function init2()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      if(wait == 10)
      {
         startFloatPlatforms(1);
      }
      else if(wait == 30)
      {
         startFloatPlatforms(2);
      }
      else if(wait == 50)
      {
         startFloatPlatforms(3);
      }
      else if(wait == 70)
      {
         startFloatPlatforms(4);
      }
      else if(wait == 77)
      {
         startFloatPlatforms(5);
      }
      else if(wait > 100)
      {
         delete this.onEnterFrame;
      }
      wait++;
   };
}
function onEF()
{
   if(char.currentHit == finalHit)
   {
      char.clickClipTarget(finalHit);
      finalHit.targetFunction = function()
      {
         char._xscale = 100;
         shockBox._visible = true;
         shockBox._x = char._x;
         shockBox._y = char._y;
         shockBox._xscale = char._xscale;
         var wait = 0;
         _root.camera.scene.onEnterFrame = function()
         {
            wait++;
            if(wait > 30)
            {
               _root.popup("GameShow/kerplunkFinalTally.swf", true);
               delete _root.camera.scene.onEnterFrame;
            }
         };
         delete this.targetFunction;
      };
      delete this.onEnterFrame;
   }
}
function startWheels()
{
   var angle = 0;
   wheel1.onEnterFrame = function()
   {
      wheel1._rotation = Math.sin(angle) * 360;
      wheel2._rotation = -Math.sin(angle) * 360;
      wheel3._rotation = Math.sin(angle) * 360;
      angle += 0.005;
      if(char.currentHit.plat == "wheel1" || char.currentHit.plat == "wheel3")
      {
         char._x += Math.sin(angle + 1.5) * 8;
      }
      if(char.currentHit.plat == "wheel2")
      {
         char._x += -Math.sin(angle + 1.5) * 8;
      }
   };
}
function startFloatPlatforms(num)
{
   moveFloat(num);
}
function moveFloat(num) /*: 11 5 */
{
   var _loc2_ = randRange(-300, -600);
   var _loc3_ = randRange(0, 2);
   caurina.transitions.Tweener.addTween(this["float" + num], {_y: _loc2_, time: 2, delay: 1, transition: "easeInOutSine", onComplete: startFloatPlatforms, onCompleteParams: [num]});
}
function startCountdown() /*: 8 */
{
   countdown = true;
   light.gotoAndStop(2);
   counter = 155;
   weight.onEnterFrame = function() /*: 8 */
   {
      timer.text = Math.ceil(counter / 31);
      counter--;
      if(counter <= 0)
      {
         timer.text = 0;
         timer._visible = false;
         countdown = false;
         light.gotoAndStop(1);
         caurina.transitions.Tweener.addTween(magnet, {_y: -336, time: 2, delay: 0, transition: "easeInOutSine", onComplete: returnMagnet});
         weight.onEnterFrame = function()
         {
            if(weight._y < 975)
            {
               weight._y += 30;
            }
            else
            {
               if(!raftOn)
               {
                  raftOn = true;
                  raft.play();
                  if(char.currentHit == rPlat1 || char.currentHit == rPlat2)
                  {
                     char.airControl = false;
                     char.mouseFollow = false;
                     char.ground = baseGround;
                     char.currentHit = null;
                     char.jumping = true;
                     char.charState = "jump";
                     char.vSpeed = -85;
                     char.speed = 35;
                  }
                  else if(char.currentHit == rPlat3 || char.currentHit == rPlat4 || char.currentHit == rPlat5 || char.currentHit == rPlat6)
                  {
                     char.airControl = false;
                     char.mouseFollow = false;
                     _root.showSound("boom", char._x, char._y, 4);
                     char.ground = baseGround;
                     char.currentHit = null;
                     char.jumping = true;
                     char.charState = "jump";
                     char.avatar.gotoAndPlay("hurt");
                     char.spin = -12;
                     char.vSpeed = -25;
                     char.hurting = true;
                  }
               }
               weight._y += 30;
               weight._x -= 6;
               weight._rotation -= 4;
               if(weight._y > 1450)
               {
                  weight._y = -44;
                  timer.text = 10;
                  weight._rotation = 0;
                  weight._x = 3315;
                  raftOn = false;
                  delete this.onEnterFrame;
               }
            }
         };
      }
   };
}
function returnMagnet() /*: 6 */
{
   caurina.transitions.Tweener.addTween(magnet, {_y: 333, time: 2, delay: 1, transition: "easeInOutSine", onUpdate: function()
   {
      weight._y = magnet._y + 282;
   }});
}
function runIntro() /*: 9 */
{
   cName = char.avatar.loadName();
   char1.talkHeight = 140;
   char1._xscale = -100;
   announcer.onEnterFrame = function()
   {
      announcer._x = -_root.camera._x + 130;
      announcer._y = -_root.camera._y + 500;
   };
   shockBox._visible = true;
   var wait = 0;
   shockBox.onEnterFrame = function()
   {
      wait++;
      if(wait < 60)
      {
         shockBox._x = char._x;
         shockBox._y = char._y;
         shockBox._xscale = char._xscale;
      }
      else
      {
         shockBox._visible = false;
         delete shockBox.onEnterFrame;
      }
   };
   takeClick._visible = true;
   panChar = panTarget;
   _root.manualSay(char1, "Congratulations, " + cName + "!\nYou were our top finisher\non course one!");
   char1.sayFunction = function() /*: 9 */
   {
      _root.manualSay(char1, "Welcome to the second\ncourse and good luck!");
      char1.sayFunction = function() /*: 9 */
      {
         announcer.skipBtn._visible = true;
         caurina.transitions.Tweener.addTween(announcer.skipBtn, {_alpha: 100, time: 0.5, transition: "easeInOutSine"});
         _root.manualSay(char1, "Let's take a look at the course!");
         char1.sayFunction = function() /*: 7 */
         {
            caurina.transitions.Tweener.addTween(panTarget, {_x: 1142, _y: 783, time: 3, delay: 0.1, transition: "easeInOutSine", onComplete: intro2});
         };
      };
   };
}
function intro2() /*: 8 */
{
   _root.manualSay(char1, "First, get over the\ngiant spinning wheels!");
   char1.sayFunction = function() /*: 7 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 2974, _y: 548, time: 4, delay: 0.1, transition: "easeInOutSine", onComplete: intro3});
   };
}
function intro3() /*: 9 */
{
   _root.manualSay(char1, "Then jump on the\nbutton to start the timer\nthat drops the junk.");
   char1.sayFunction = function() /*: 8 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 3777, _y: 876, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro4});
      delete this.sayFunction;
   };
}
function intro4() /*: 9 */
{
   _root.manualSay(char1, "Before the timer runs out,\nget to the 'x' and stand there.");
   char1.sayFunction = function() /*: 8 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 4422, _y: 562, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro5});
      delete this.sayFunction;
   };
}
function intro5() /*: 9 */
{
   _root.manualSay(char1, "When the junk falls on\nthe balloon, you'll get bounced\nup to one of these flying\nplatforms.");
   char1.sayFunction = function() /*: 9 */
   {
      _root.manualSay(char1, "Then just get across all the\nplatforms and to the teleporter!");
      caurina.transitions.Tweener.addTween(panTarget, {_x: 6010, _y: 525, time: 6, delay: 0.1, transition: "easeInOutSine", onComplete: intro7});
      delete this.sayFunction;
   };
}
function intro6()
{
}
function intro7() /*: 7 */
{
   caurina.transitions.Tweener.addTween(panTarget, {_x: 164, _y: 781, time: 3, delay: 0.1, transition: "easeInOutSine", onComplete: intro8});
}
function intro8() /*: 7 */
{
   _root.manualSay(char1, "Let's Play!");
   char1.sayFunction = function() /*: 6 */
   {
      delete announcer.onEnterFrame;
      caurina.transitions.Tweener.addTween(announcer, {_x: -200, time: 2, delay: 0.1, transition: "easeInOutSine"});
      takeClick._visible = false;
      panChar = char;
      announcer.skipBtn._visible = false;
      delete this.sayFunction;
   };
}
function startTimer() /*: 5 */
{
   timer2._alpha = 0;
   timer2.onEnterFrame = function() /*: 5 */
   {
      if(char._x > 586)
      {
         timer2.onEnterFrame = function()
         {
            if(timer2._alpha < 100)
            {
               timer2._alpha += 5;
            }
            if(timer2._alpha > 100)
            {
               timer2._alpha = 100;
            }
            timer2._x = -_root.camera._x + 5;
            timer2._y = -_root.camera._y + 375;
            time++;
            var _loc4_ = Math.floor(time / 31 / 60);
            var _loc2_ = Math.floor(time / 31) - _loc4_ * 60;
            var _loc3_ = "";
            if(_loc2_ < 10)
            {
               _loc3_ = "0";
            }
            else
            {
               _loc3_ = "";
            }
            if(_loc2_ == 60)
            {
               _loc2_ = 0;
               _loc3_ = "0";
               _loc4_++;
            }
            timer2.time.text = String(_loc4_) + ":" + _loc3_ + String(_loc2_);
         };
      }
   };
}
function winCourse2()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         char.loadScene("KerplunkC3", 160, 3415, "GameShow");
         delete this.onEnterFrame;
      }
   };
}
function loseCourse2()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 200)
      {
         char.loadScene("BuenosAires", 100, 2102, "GameShow");
         delete this.onEnterFrame;
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 1109;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kerplunk 2";
roomNo = 526;
p1.plat = p2.plat = p3.plat = p4.plat = p5.plat = p6.plat = "wheel1";
p7.plat = p8.plat = p9.plat = p10.plat = p11.plat = p12.plat = "wheel2";
p13.plat = p14.plat = p15.plat = p16.plat = p17.plat = p18.plat = "wheel3";
var countdown = false;
var raftOn = false;
var clickable = true;
var time = 0;
var cName;
var char1 = announcer.char1;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.convertToBitmap(wheel1.inWheel, true);
_root.convertToBitmap(wheel2.inWheel, true);
_root.convertToBitmap(wheel3.inWheel, true);
_root.convertToBitmap(weight.inWeight, false);
butt1.onEnterFrame = function()
{
   if(char.currentHit == bPlat1)
   {
      if(this.bTop._y < 60)
      {
         this.bTop._y += 2;
         bPlat1._y += 2;
      }
      else if(!countdown)
      {
         if(clickable)
         {
            startCountdown();
            timer._visible = true;
            clickable = false;
         }
      }
   }
   else if(this.bTop._y > 38)
   {
      this.bTop._y -= 2;
      bPlat1._y -= 2;
      if(!clickable)
      {
         clickable = true;
      }
   }
};
announcer.skipBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
announcer.skipBtn.onPress = function()
{
   announcer.skipBtn._visible = false;
   delete char1.sayFunction;
   caurina.transitions.Tweener.removeTweens(announcer);
   intro7();
};
takeClick.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("loading");
};
takeClick.onPress = function()
{
};
