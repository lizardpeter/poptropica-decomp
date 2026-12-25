function initCounter()
{
   var _loc3_ = _root.createEmptyMovieClip("ci_price", _root.getNextHighestDepth());
   _loc3_.loadMovie("popups/counter/price.swf");
   this.counter = _loc3_;
   this.onEnterFrame = waitLoad;
}
function waitLoad()
{
   if(counter.getBytesLoaded() < counter.getBytesTotal())
   {
      return;
   }
   counter._xscale = counter._yscale = 50;
   counter._y = 4;
   counter._x = 470;
   delete this.onEnterFrame;
   var _loc3_ = new flash.geom.Matrix();
   _loc3_.scale(scaleFactor, scaleFactor);
   var _loc4_ = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
   bg.attachBitmap(_loc4_, bg.getNextHighestDepth());
   _loc4_.draw(bgVector, _loc3_);
   bgVector._visible = false;
   bg._xscale = bg._yscale = 100 / scaleFactor;
   _root.loadSceneChars(2);
}
function initGame()
{
   _root.navBar._visible = false;
   _root.takeClick._visible = true;
   panChar = char1;
   btn._alpha = 0;
   turn_mc.t = 0;
   turn_mc.onEnterFrame = glow;
   lift.init(char2, this);
   lift.setHeight(20);
}
function init2()
{
   counter.nextFrame();
   throwArt();
}
function doIntro()
{
   function cont()
   {
      char2.sayFunction = startGame;
      _root.manualSay(char2, " Please – don't let\nmore than a million\ndollars of it break!");
   }
   panChar = char2;
   char2.sayFunction = cont;
   _root.manualSay(char2, "She's destroying all\nthe art we've stolen!");
}
function startGame()
{
   char1.sayFunction = char2.sayFunction = null;
   panChar = char;
   _root.takeClick._visible = false;
   initLever();
   makeArt();
   onEnterFrame = run;
}
function initLever()
{
   lever.omega = 0;
   btn.onRollOver = _root.useArrow;
   btn.onPress = function()
   {
      char.clickClipTarget(this);
      doLever();
   };
   btn.onRelease = btn.onReleaseOutside = endLever;
   btn.targetFunction = function()
   {
      char._xscale = char.charScale;
   };
}
function run()
{
   t++;
   if(bCount >= 4)
   {
      t = 0;
      bCount = 0;
      doMad();
   }
   else if(t % 65 == 0)
   {
      t = 0;
      makeArt();
   }
}
function throwArt()
{
   function myFall()
   {
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += this.vx;
      this.vy += 1;
      if(this._y >= baseGround)
      {
         doIntro();
         delete this.onEnterFrame;
         breakArt(this);
      }
   }
   var _loc2_ = this.attachMovie("Art", "a" + artDepth, artDepth++);
   _loc2_._x = char1._x - 50 * (char1._xscale / 100);
   _loc2_._y = char1._y;
   _loc2_.vx = -4 * Math.random() * (char1._xscale / 100);
   _loc2_.vy = -4;
   panChar = _loc2_;
   _loc2_.onEnterFrame = myFall;
}
function makeArt()
{
   function wait()
   {
      this._x = char1._x - 50 * (char1._xscale / 100);
      this.t++;
      if(this.t >= 5)
      {
         this.vx = -4 * Math.random() * (char1._xscale / 100);
         this.vy = -4;
         char1.avatar.gotoAndPlay("throw");
         this.onEnterFrame = doFall;
      }
   }
   if(Math.random() > 0.5)
   {
      char1._xscale = -100;
   }
   else
   {
      char1._xscale = 100;
   }
   var _loc2_ = this.attachMovie("Art", "a" + artDepth, artDepth++);
   _loc2_._x = char1._x - 50 * (char1._xscale / 100);
   _loc2_._y = char1._y;
   var _loc3_ = Math.floor(_loc2_._totalframes * Math.random()) + 1;
   if(_loc3_ % 2 == 0)
   {
      _loc3_--;
   }
   _loc2_.gotoAndStop(_loc3_);
   _loc2_.t = 0;
   _loc2_.onEnterFrame = wait;
}
function makeBomb() /*: 4 */
{
   function wait()
   {
      this._x = char1._x - 20 * (char1._xscale / 100);
      this.t++;
      if(this.t >= 5)
      {
         _loc2_ = 4 + Math.sqrt(16 + 2 * (baseGround - this._y));
         this.vx = (char._x - this._x) / _loc2_;
         this.vy = -4;
         char1.avatar.gotoAndPlay("throw");
         this.onEnterFrame = fall;
      }
   }
   function fall()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 1;
      if(this._y >= baseGround)
      {
         delete this.onEnterFrame;
         doExplode(this);
      }
   }
   _loc2_ = this.attachMovie("Bomb", "b" + artDepth, artDepth++);
   _loc2_._x = char1._x - 20 * (char1._xscale / 100);
   _loc2_._y = char1._y - char1._height / 2;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = wait;
   if(char._x > char1._x)
   {
      char1._xscale = -100;
   }
   else
   {
      char1._xscale = 100;
   }
}
function doFall()
{
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx;
   this.vy += 1;
   if(this._y >= baseGround)
   {
      breakArt(this);
   }
   else if(this.hitTest(char.avatar.hit))
   {
      bCount++;
      getArt(this);
   }
}
function breakArt(a)
{
   cost += 150000 + Math.floor(50000 * Math.random());
   counter.rollTo(cost);
   if(cost >= MAX_COST)
   {
      counter.onEnterFrame = scaleUp;
      doLose();
   }
   a.nextFrame();
   a.vy *= -0.5;
   a.omega = a.vx * Math.random();
   a.onEnterFrame = fallOff;
   char1.avatar.gotoAndPlay("laugh");
}
function doMad()
{
   function waitMad()
   {
      if(char1.charState == "stand")
      {
         makeBomb();
         this.onEnterFrame = run;
      }
   }
   char1.action("angry");
   this.onEnterFrame = waitMad;
}
function getArt(a) /*: 6 4 */
{
   function fade()
   {
      this._y += this.vy;
      this._x += this.vx;
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._alpha -= 7;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   var _loc3_ = this.createEmptyMovieClip("spark" + artDepth, artDepth++);
   _loc3_._x = a._x;
   _loc3_._y = a._y - a._height / 2;
   _loc3_.t = 0;
   _loc3_.count = 0;
   a.removeMovieClip();
   _loc3_.onEnterFrame = function()
   {
      if(this.t++ < 14)
      {
         _loc2_ = this.attachMovie("Spark", "spark" + this.count, this.count++);
         _loc3_ = 40 + 40 * Math.random();
         var t = 360 * Math.random();
         _loc2_._x = _loc3_ * Math.cos(t);
         _loc2_._y = _loc3_ * Math.sin(t);
         _loc2_.vy = _loc2_._y / 10;
         _loc2_.vx = _loc2_._x / 10;
         _loc2_._xscale = _loc2_._yscale = 50 + 60 * Math.random();
         _loc2_.onEnterFrame = fade;
      }
      else if(this.t >= 31)
      {
         this.removeMovieClip();
      }
   };
}
function doExplode(b)
{
   function doWait()
   {
      this.t++;
      if(this.t <= 10)
      {
         if(char.hurting == false && Math.abs(char._x - this._x) < 80 && Math.abs(char._y - this._y) < 80)
         {
            char.hitChar(-6, -10, -10);
            _root.showSound("ouch", char._x * scaleFactor, (char._y - 50) * scaleFactor, 2);
            if(lever.onMouseMove != null)
            {
               endLever();
            }
         }
      }
      else if(this.t >= 31)
      {
         this.removeMovieClip();
      }
   }
   var _loc3_ = this.attachMovie("Explode", "e" + artDepth, artDepth++);
   _loc3_._x = b._x;
   _loc3_._y = b._y - 14;
   b.removeMovieClip();
   _loc3_.onEnterFrame = doWait;
   _loc3_.t = 0;
}
function doLever() /*: 4 */
{
   function pull()
   {
      var _loc3_ = this._xmouse;
      var _loc2_ = this._ymouse;
      if(_loc2_ * this.lx > _loc3_ * this.ly)
      {
         this.omega += 0.8;
         if(this.omega > 24)
         {
            this.omega = 24;
         }
      }
      this.lx = _loc3_;
      this.ly = _loc2_;
   }
   function turn()
   {
      this._rotation += this.omega;
      lift.liftBy(this.omega / 18);
      this.omega *= 0.9;
      if(this.omega > 3)
      {
         turn_mc._visible = false;
      }
      else if(this.omega < 0.4)
      {
         turn_mc._visible = true;
         this.omega = 0;
      }
      if(char2._y <= char1._y)
      {
         delete this.onEnterFrame;
         doWin();
      }
   }
   lever.lx = lever._xmouse;
   lever.ly = lever._ymouse;
   Mouse.addListener(lever);
   lever.onMouseMove = pull;
   lever.onEnterFrame = turn;
}
function glow()
{
   this._alpha = 100 * Math.sin(this.t);
   this.t += 0.2;
}
function endLever()
{
   Mouse.removeListener(lever);
   delete lever.onMouseMove;
   turn_mc._visible = true;
}
function doWin()
{
   function testDist()
   {
      if(gx - char2._x > 20)
      {
         return;
      }
      char1.hitChar(-6, -10, -10);
      _root.showSound("pow", char1._x * scaleFactor, (char1._y - 50) * scaleFactor, 2);
      panChar = char1;
      this.onEnterFrame = function()
      {
         char1.targetX = char1._x;
         if(char1.charState == "stand")
         {
            delete this.onEnterFrame;
            char1.action("dizzy");
            panChar = char2;
            char2.sayFunction = doGameWin;
            _root.manualSay(char2, "Case closed.");
         }
      };
   }
   _root.takeClick._visible = true;
   lift.doStop();
   delete this.onEnterFrame;
   delete btn.onRelease;
   char1.action("stand");
   char2._y = char1._y;
   this.panChar = char2;
   char2.maxSpeed = char2.runMaxSpeed;
   char2.ground = char1._y;
   var gx = char1._x;
   char2.clickTarget(gx, char1._y);
   this.onEnterFrame = testDist;
}
function doGameWin()
{
   counter._visible = false;
   _root.popup("counter/news.swf", true);
   char.avatar.completeEvent("cf_beatBoss");
}
function closeNews()
{
   char.loadScene("WebCafe", 200, 400);
}
function doLose()
{
   if(_root.takeClick._visible == true)
   {
      return;
   }
   _root.takeClick._visible = true;
   lift.doStop();
   delete this.onEnterFrame;
   delete btn.onRelease;
   panChar = char2;
   char2.sayFunction = doGameLose;
   _root.manualSay(char2, "Aaah! We've lost\ntoo much art!");
}
function doGameLose()
{
   _root.popup("counter/lose.swf", true, false, true);
}
function init()
{
   this._xscale = this._yscale *= scaleFactor;
   initGame();
}
function fallOff()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += gravity;
   this._rotation += this.omega;
   if(this._y >= baseGround + this._height)
   {
      this.removeMovieClip();
   }
}
function scaleUp()
{
   if(this._yscale >= 75)
   {
      delete this.onEnterFrame;
   }
   var _loc2_ = this._width;
   this._xscale = this._yscale += 0.5;
   this._x -= this._width - _loc2_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 0, null, 16506823, 0, "squint", "blackWidow", "blackWidow2", 1, "blackWidow2", "blackWidow2", "SS", 1, 1, 1, "blackWidow2");
   char1.avatar.nextFrame();
   char1.Static = true;
   char1.avatar.meanEyes();
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char2.avatar.nextFrame();
   char2.Static = true;
   char2._xscale = -100;
   _root.nextFrame();
}
baseGround = 680;
scaleFactor = 0.75;
gravity = 1.5;
leftLimit = 0;
rightLimit = scaleFactor * Math.round(sizeGuide._width);
upLimit = 0;
downLimit = scaleFactor * Math.round(sizeGuide._height);
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
hasItems = false;
var MAX_COST = 1000000;
var cost = 0;
var t = 0;
var bCount = 0;
var artDepth = 100;
initCounter();
