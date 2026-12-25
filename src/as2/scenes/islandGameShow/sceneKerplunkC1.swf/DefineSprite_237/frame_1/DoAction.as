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
   char1._xscale = -100;
   char._xscale = -100;
   savedCharEF = char.onEnterFrame;
   this.onEnterFrame = onEF;
   startSwingPlatform();
   startTiltPlatform();
   startSwing();
   setupKeys();
   startBarrels();
   startElectricity();
   runIntro();
   startTimer();
}
function init2()
{
   shockBox._visible = false;
}
function onEF()
{
   runDoors();
   if(char._y > 1460)
   {
      checkDoors();
   }
   if(char.currentHit == finalHit)
   {
      char.clickClipTarget(finalHit);
      finalHit.targetFunction = function()
      {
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
      };
      delete this.onEnterFrame;
   }
}
function startElectricity()
{
   var eCount = 0;
   electricity.onEnterFrame = function()
   {
      if(char.hit.hitTest(electricity.hit))
      {
         eCount++;
         delete char.onEnterFrame;
         char.avatar._rotation = randRange(-30, 30);
         char._y = 1358;
         shockBox._visible = true;
         shockBox._x = char._x;
         shockBox._y = char._y;
         shockBox._xscale = char._xscale;
         shockBox._rotation = char.avatar._rotation;
         if(eCount == 20)
         {
            eCount = 0;
            char._x = 3552;
            char._y = 1129;
            char.speed = 0;
            char.vSpeed = 0;
            char.drag = 0;
            char.spin = 0;
            char.jumping = false;
            char.avatar.gotoAndPlay("stand");
            char.avatar._rotation = 0;
            char.ground = baseGround;
            char.currentHit = null;
            char._xscale = 100;
            char.airControl = false;
            char.mouseFollow = false;
            restoreCharEF();
         }
      }
   };
}
function restoreCharEF()
{
   var wait = 0;
   char.onEnterFrame = function()
   {
      shockBox._x = char._x;
      shockBox._y = char._y;
      shockBox._xscale = char._xscale;
      shockBox._rotation = 0;
      wait++;
      if(wait > 60)
      {
         char.onEnterFrame = savedCharEF;
         shockBox._visible = false;
      }
   };
}
function startCannon()
{
   var angle = 0;
   var count = 0;
   cannon.onEnterFrame = function()
   {
      this.shooter._rotation = Math.sin(angle) * 30;
      if(!shooting)
      {
         angle -= 0.02;
      }
      count++;
      if(count % 100 == 0)
      {
         if(char._y < 500)
         {
            fire();
         }
      }
      if(count > 3000)
      {
         count = 0;
      }
   };
}
function fire() /*: 7 */
{
   shooting = true;
   cannon.shooter.play();
   gooContainer.attachMovie("Goo", "goo" + gooCount, gooContainer.getNextHighestDepth());
   var goo = gooContainer["goo" + gooCount];
   goo._x = 130;
   goo._y = 396;
   goo._rotation = cannon.shooter._rotation - 30;
   var _loc2_ = 30;
   var _loc3_ = goo._rotation * 3.141592653589793 / 180;
   var _xVel = Math.cos(_loc3_) * _loc2_;
   var _yVel = Math.sin(_loc3_) * _loc2_;
   goo.onEnterFrame = function()
   {
      var _loc3_ = goo._x + _xVel - goo._x;
      var _loc2_ = goo._y + _yVel - goo._y;
      var _loc4_ = Math.atan2(_loc2_, _loc3_);
      goo._rotation = _loc4_ * 180 / 3.141592653589793;
      goo._x += _xVel;
      goo._y += _yVel;
      _yVel += 0.5;
      if(goo._x > 305)
      {
         if(char.hitTest(goo))
         {
            if(!char.hurting)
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
               char.vSpeed = -20;
               char.speed = 20;
               char.hurting = true;
            }
         }
      }
      if(goo._x > rightLimit || goo._y > downLimit)
      {
         goo.removeMovieClip();
      }
   };
}
function runDoors()
{
   doorCounter++;
   if(doorCounter % 5 == 0)
   {
      _loc2_ = Math.ceil(Math.random() * 19);
      if(this["d" + _loc2_]._currentframe == 1)
      {
         this["d" + _loc2_].play();
      }
   }
}
function checkDoors()
{
   for(var _loc4_ = 1; _loc4_ < 20; _loc4_++)
   {
      _loc3_ = this["d" + _loc4_];
      if(_loc3_._currentframe > 42 && _loc3_._currentframe < 58)
      {
         if(char.hurting == false)
         {
            if(char.hitTest(_loc3_.hit))
            {
               doorPlat1.id = "nohit";
               doorPlat2.id = "nohit";
               doorPlat3.id = "nohit";
               doorPlat4.id = "nohit";
               char.airControl = false;
               char.mouseFollow = false;
               _root.showSound("boom", char._x, char._y, 4);
               char.ground = baseGround;
               char.currentHit = null;
               char.jumping = true;
               char.charState = "jump";
               char.avatar.gotoAndPlay("hurt");
               char.spin = -12;
               char.vSpeed = 5;
               char.hurting = true;
               doorPlat1.onEnterFrame = function()
               {
                  if(char.charState != "jump")
                  {
                     doorPlat1.id = "hit";
                     doorPlat2.id = "hit";
                     doorPlat3.id = "hit";
                     doorPlat4.id = "hit";
                     char.hurting = false;
                     delete doorPlat1.onEnterFrame;
                  }
               };
            }
         }
      }
   }
}
function startBarrels()
{
   var count = 0;
   bContainer.onEnterFrame = function()
   {
      count++;
      if(count % 120 == 0)
      {
         newBarrel(3000);
      }
      if((count - 60) % 120 == 0)
      {
         newBarrel(3354);
      }
      if(count > 3000)
      {
         count = 0;
      }
   };
}
function newBarrel(xPos) /*: 5 4 */
{
   bCounter++;
   bContainer.attachMovie("Barrel", "b" + bCounter, bContainer.getNextHighestDepth());
   var b1 = bContainer["b" + bCounter];
   b1.setMask(barrelMask);
   b1._xscale = b1._yscale = 50;
   b1._rotation = 0;
   b1.vy = 0;
   b1._y = 1519;
   b1._x = xPos;
   b1.onEnterFrame = function() /*: 4 */
   {
      if(b1._xscale < 100)
      {
         b1._xscale += 1;
         b1._yscale += 1;
         if(b1._y > 1464)
         {
            b1._y -= 1.3;
         }
      }
      else
      {
         b1.setMask(null);
         b1.onEnterFrame = function()
         {
            var _loc2_ = 2058 - b1._y;
            var _loc3_ = _loc2_ * bSpring;
            b1.vy += _loc3_;
            b1.vy *= bFriction;
            if(b1.vy > 20)
            {
               b1.vy = 20;
            }
            b1._y += b1.vy;
            if(b1._y > 2030)
            {
               b1._x += 5;
               if(b1._rotation > -10)
               {
                  b1._rotation--;
               }
            }
            else if(b1._xscale > 99)
            {
               if(!char.hurting)
               {
                  if(char.hit.hitTest(b1))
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
                     char.vSpeed = 5;
                     char.hurting = true;
                  }
               }
            }
            if(b1._x > rightLimit)
            {
               b1.removeMovieClip();
            }
         };
      }
   };
}
function setupKeys()
{
   kButt1.targY = kButt1._y;
   kButt1.vy = 0;
   kButt1.plat = kPlat1;
   kButt1.onEnterFrame = kButtEF;
   kButt2.targY = kButt2._y;
   kButt2.vy = 0;
   kButt2.plat = kPlat2;
   kButt2.onEnterFrame = kButtEF;
   kButt3.targY = kButt3._y;
   kButt3.vy = 0;
   kButt3.plat = kPlat3;
   kButt3.onEnterFrame = kButtEF;
   kButt4.targY = kButt4._y;
   kButt4.vy = 0;
   kButt4.plat = kPlat4;
   kButt4.onEnterFrame = kButtEF;
}
function kButtEF() /*: 4 */
{
   if(char.currentHit == this.plat)
   {
      if(this.inKey._y < 71)
      {
         this.inKey._y += 2;
         this.plat._y += 2;
      }
      else
      {
         this.onEnterFrame = function()
         {
            var _loc3_ = -this.inKey._y;
            var _loc2_ = _loc3_ * spring;
            this.vy += _loc2_;
            this.vy *= friction;
            this.inKey._y += this.vy;
            this.plat._y += this.vy;
            if(char.currentHit == this.plat)
            {
               char.currentHit = null;
               char.ground = baseGround;
               char.vSpeed = -40;
               char.mouseFollow = false;
            }
            if(Math.abs(_loc2_) < 0.1)
            {
               this.onEnterFrame = kButtEF;
            }
         };
      }
   }
   else if(this.inKey._y > 0)
   {
      this.inKey._y--;
      this.plat._y--;
   }
}
function startTiltPlatform() /*: 7 */
{
   var angle = 0;
   tilt1.onEnterFrame = function() /*: 7 */
   {
      this._rotation = Math.sin(angle) * 20;
      var _loc3_ = {x: tilt1.t1._x, y: tilt1.t1._y};
      tilt1.localToGlobal(_loc3_);
      tPlat1._x = _loc3_.x - _root._x - _root.camera._x;
      tPlat1._y = _loc3_.y - _root._y - _root.camera._y;
      tPlat1._rotation = this._rotation - 20;
      tPlat1.startAngle = this._rotation - 20;
      var _loc4_ = {x: tilt1.t2._x, y: tilt1.t2._y};
      tilt1.localToGlobal(_loc4_);
      tPlat2._x = _loc4_.x - _root._x - _root.camera._x;
      tPlat2._y = _loc4_.y - _root._y - _root.camera._y;
      tPlat2._rotation = this._rotation + 18;
      tPlat2.startAngle = this._rotation + 18;
      tilt3._rotation = tilt1._rotation;
      tPlat5._rotation = tPlat1._rotation;
      tPlat6._rotation = tPlat2._rotation;
      tPlat5._x = tPlat1._x + 1359;
      tPlat6._x = tPlat2._x + 1359;
      tPlat5._y = tPlat1._y;
      tPlat6._y = tPlat2._y;
      tPlat5.startAngle = tPlat1._rotation;
      tPlat6.startAngle = tPlat6._rotation;
      tilt2._rotation = tilt1._rotation;
      tPlat3._rotation = tPlat1._rotation;
      tPlat4._rotation = tPlat2._rotation;
      tPlat3._x = tPlat1._x + 679;
      tPlat4._x = tPlat2._x + 679;
      tPlat3._y = tPlat1._y;
      tPlat4._y = tPlat2._y;
      tPlat3.startAngle = tPlat1._rotation;
      tPlat4.startAngle = tPlat4._rotation;
      angle += 0.02;
   };
}
function startSwingPlatform()
{
   var angle = 0;
   swingPlatform.onEnterFrame = function()
   {
      this._y = 1110 + Math.sin(angle) * 90;
      this.gear._rotation = Math.sin(angle) * 150;
      sPlat._y = this._y - 55;
      angle += 0.04;
   };
}
function startSwing() /*: 6 */
{
   var angle = 0;
   swing.onEnterFrame = function()
   {
      this._rotation = Math.sin(angle) * 60;
      angle += 0.04;
      if(!swinging)
      {
         if(swing.hitTest(char._x + _root._x + _root.camera._x, char._y + _root._y + _root.camera._y, true))
         {
            _loc4_ = swing._x - char._x;
            _loc3_ = swing._y - char._y;
            _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
            swing.grabber._y = _loc5_;
            swinging = true;
            char.onEnterFrame = tempCharEF;
            char.airControl = false;
            char.mouseFollow = false;
         }
      }
      else if(char.charState != "jump")
      {
         swinging = false;
      }
   };
}
function tempCharEF() /*: 5 */
{
   if(swing.grabber._y < 380)
   {
      swing.grabber._y += 6;
   }
   var _loc2_ = {x: swing.grabber._x, y: swing.grabber._y};
   swing.localToGlobal(_loc2_);
   char._x = _loc2_.x - _root._x - _root.camera._x;
   char._y = _loc2_.y - _root._y - _root.camera._y;
   char.avatar._rotation = 0;
   char._rotation = swing._rotation;
   char.avatar.gotoAndStop("climbstart");
   if(char.mouseFollow)
   {
      char._rotation = 0;
      char.vSpeed = -20;
      char.onEnterFrame = savedCharEF;
   }
}
function runIntro() /*: 9 */
{
   cName = char.avatar.loadName();
   char1.talkHeight = 140;
   announcer.onEnterFrame = function()
   {
      announcer._x = -_root.camera._x + 130;
      announcer._y = -_root.camera._y + 500;
   };
   takeClick._visible = true;
   panChar = panTarget;
   _root.manualSay(char1, "A big welcome to " + cName + ",\nour third and final\ncompetitor today!");
   char1.sayFunction = function() /*: 9 */
   {
      announcer.skipBtn._visible = true;
      caurina.transitions.Tweener.addTween(announcer.skipBtn, {_alpha: 100, time: 0.5, transition: "easeInOutSine"});
      _root.manualSay(char1, "Welcome to the first course!");
      char1.sayFunction = function() /*: 8 */
      {
         _root.manualSay(char1, "As you know, the course is\ntimed. The contestant with the\nfastest time advances!");
         char1.sayFunction = function() /*: 8 */
         {
            _root.manualSay(char1, "Let's take a look at the course!");
            char1.sayFunction = function() /*: 7 */
            {
               caurina.transitions.Tweener.addTween(panTarget, {_x: 1453, _y: 1815, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro2});
            };
         };
      };
   };
}
function intro2() /*: 8 */
{
   _root.manualSay(char1, "First you run past the\nboot boxes. Don't get kicked\nor you'll end up wet!");
   char1.sayFunction = function() /*: 7 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 3408, _y: 1718, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro3});
   };
}
function intro3() /*: 9 */
{
   _root.manualSay(char1, "Then avoid the falling\nbarrels and land on the button\nto raise the ladder.");
   char1.sayFunction = function() /*: 8 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 3148, _y: 1165, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro4});
      delete this.sayFunction;
   };
}
function intro4() /*: 8 */
{
   _root.manualSay(char1, "Swing across the rope and\nmaneuver across the piano\nkeys. Don't dally!");
   caurina.transitions.Tweener.addTween(panTarget, {_x: 452, _y: 1015, time: 5, delay: 0.1, transition: "easeInOutSine", onComplete: intro5});
}
function intro5() /*: 9 */
{
   _root.manualSay(char1, "Up another ladder...");
   char1.sayFunction = function() /*: 8 */
   {
      caurina.transitions.Tweener.addTween(panTarget, {_x: 452, _y: 394, time: 2, delay: 0.1, transition: "easeInOutSine", onComplete: intro6});
      delete this.sayFunction;
   };
}
function intro6() /*: 8 */
{
   _root.manualSay(char1, "Now avoid the cannon, get\nthrough the tilting, slippery,\nplatforms and to the teleporter!");
   caurina.transitions.Tweener.addTween(panTarget, {_x: 2960, _y: 419, time: 6, delay: 0.1, transition: "easeInOutSine", onComplete: intro7});
}
function intro7() /*: 7 */
{
   caurina.transitions.Tweener.addTween(panTarget, {_x: 268, _y: 1710, time: 3, delay: 0.1, transition: "easeInOutSine", onComplete: intro8});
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
   timer._alpha = 0;
   timer.onEnterFrame = function() /*: 5 */
   {
      if(char._x > 708)
      {
         timer.onEnterFrame = function()
         {
            if(timer._alpha < 100)
            {
               timer._alpha += 5;
            }
            if(timer._alpha > 100)
            {
               timer._alpha = 100;
            }
            timer._x = -_root.camera._x + 5;
            timer._y = -_root.camera._y + 375;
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
            timer.time.text = String(_loc4_) + ":" + _loc3_ + String(_loc2_);
         };
      }
   };
}
function winCourse1()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         char.loadScene("KerplunkC2", 316, 776, "GameShow");
         delete this.onEnterFrame;
      }
   };
}
function loseCourse1()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         char.loadScene("Tokyo", 812, 1508, "GameShow");
         delete this.onEnterFrame;
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 2053;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kerplunk 1";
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.convertToBitmap(tilt1.inTilt, true);
_root.convertToBitmap(tilt2.inTilt, true);
_root.convertToBitmap(tilt3.inTilt, true);
var doorCounter = 0;
var swinging = false;
var savedCharEF;
var friction = 0.8;
var spring = 2;
var bFriction = 0.9;
var bSpring = 0.1;
var bCounter = 0;
var cannonStarted = false;
var time = 0;
var cName;
butt1.onEnterFrame = function()
{
   if(char.currentHit == bPlat1)
   {
      this.onEnterFrame = function()
      {
         if(this.bTop._y < 60)
         {
            this.bTop._y += 2;
            bPlat1._y += 2;
         }
         if(ladder1.ladder._y > -188)
         {
            gears.gear1._rotation -= 3;
            gears.gear2._rotation += 3;
            ladder1.ladder._y -= 6;
            lPlat1._y -= 6;
            lPlat2._y -= 6;
         }
         else
         {
            delete this.onEnterFrame;
         }
      };
   }
};
butt2.onEnterFrame = function()
{
   if(char.currentHit == bPlat2)
   {
      if(!cannonStarted)
      {
         cannonStarted = true;
         startCannon();
      }
      this.onEnterFrame = function()
      {
         if(this.bTop._y < 60)
         {
            this.bTop._y += 2;
            bPlat2._y += 2;
         }
         if(ladder2.ladder._y > -230)
         {
            gears2.gear1._rotation -= 3;
            gears2.gear2._rotation += 3;
            ladder2.ladder._y -= 6;
            lPlat3._y -= 6;
            lPlat4._y -= 6;
            lPlat5._y -= 6;
         }
         else
         {
            delete this.onEnterFrame;
         }
      };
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
