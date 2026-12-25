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
   b1.xspeed = 8;
   b2.xspeed = 8;
   b3.xspeed = 8;
   b1.moving = "left";
   b2.moving = "rignt";
   b3.moving = "left";
   startPlatforms();
   runIntro();
   startTimer();
}
function init2()
{
}
function startPlatforms() /*: 6 */
{
   this.onEnterFrame = function()
   {
      platCount++;
      if(platCount % 1 == 0)
      {
         _loc5_ = randRange(1, 72);
         this["f" + _loc5_].num = _loc5_;
         this["f" + _loc5_].play();
      }
      for(var _loc4_ = 1; _loc4_ < 4; _loc4_++)
      {
         _loc3_ = this["b" + _loc4_];
         if(_loc3_.moving == "left")
         {
            if(_loc3_._x > 628)
            {
               _loc3_._x -= _loc3_.xspeed;
            }
            else
            {
               _loc3_.moving = "right";
               _loc3_._x += _loc3_.xspeed;
            }
         }
         else if(_loc3_._x < 1280)
         {
            _loc3_._x += _loc3_.xspeed;
         }
         else
         {
            _loc3_.moving = "left";
            _loc3_._x -= _loc3_.xspeed;
         }
         if(_loc3_.hitTest(char))
         {
            if(char._x > _loc3_._x)
            {
               if(_loc3_.moving == "right")
               {
                  char._x = _loc3_._x + 40;
               }
            }
            else if(_loc3_.moving == "left")
            {
               char._x = _loc3_._x - 40;
            }
         }
      }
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
   };
}
function resetPlat(num)
{
   this["p" + num].id = "hit";
}
function unsetPlat(num)
{
   this["p" + num].id = "nohit";
   if(char.currentHit == this["p" + num])
   {
      char.ground = baseGround;
      char.currentHit = null;
   }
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
   _root.manualSay(char1, "Congratulations, " + cName + "!\nYou've surpassed all\nour expectations");
   char1.sayFunction = function() /*: 9 */
   {
      _root.manualSay(char1, "Welcome to the third\ncourse and good luck!");
      char1.sayFunction = function() /*: 9 */
      {
         announcer.skipBtn._visible = true;
         caurina.transitions.Tweener.addTween(announcer.skipBtn, {_alpha: 100, time: 0.5, transition: "easeInOutSine"});
         _root.manualSay(char1, "Let's take a look at the course!");
         char1.sayFunction = function() /*: 7 */
         {
            caurina.transitions.Tweener.addTween(panTarget, {_x: 895, _y: 3357, time: 3, delay: 0.1, transition: "easeInOutSine", onComplete: intro2});
         };
      };
   };
}
function intro2() /*: 9 */
{
   _root.manualSay(char1, "All you have to do\nis get to the top.");
   char1.sayFunction = function() /*: 9 */
   {
      _root.manualSay(char1, "Of course, to do that,\nyou'll have to land on the\nplatforms without falling down.");
      caurina.transitions.Tweener.addTween(panTarget, {_x: 895, _y: 531, time: 6, delay: 0.1, transition: "easeInOutSine", onComplete: intro3});
      delete this.sayFunction;
   };
}
function intro3() /*: 8 */
{
   _root.manualSay(char1, "Make it to the transporter\nand you've passed the course!");
   caurina.transitions.Tweener.addTween(panTarget, {_x: 290, _y: 537, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro7});
}
function intro7() /*: 7 */
{
   caurina.transitions.Tweener.addTween(panTarget, {_x: 41, _y: 3558, time: 3, delay: 0.1, transition: "easeInOutSine", onComplete: intro8});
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
      if(char._x > 470)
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
function winCourse3()
{
   char.avatar.completeEvent("gameshow_wonKerplunk");
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         char.loadScene("BuenosAires", 100, 2102, "GameShow");
         delete this.onEnterFrame;
      }
   };
}
function loseCourse3()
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
baseGround = 3849;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kerplunk 3";
roomNo = 526;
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
var platCount = 0;
var time = 0;
var cName;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
takeClick.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("loading");
};
takeClick.onPress = function()
{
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
