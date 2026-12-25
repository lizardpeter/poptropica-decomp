function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadTribalChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   sharedContent.loadPoptropolis();
}
function init()
{
   delete char.onEnterFrame;
   char._visible = false;
   flagRight.startFlag();
}
function init2()
{
   delete bg.onPress;
   delete bg.onRollOver;
   bg.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("target");
   };
   delete char.onRollOver;
   delete char.onPress;
   delete char.onMouseDown;
   delete char.onMouseUp;
   char.mouseFollow = false;
   char.airControl = false;
   sharedContent.poptropolis.showInstructions("archery");
}
function startMatch(isPractice) /*: 7 6 */
{
   if(isPractice)
   {
      gameState = "practice";
   }
   else
   {
      gameState = "competition";
   }
   if(arrowsLeft == 0)
   {
      for(_loc1_ = 0; _loc1_ < 10; _loc1_++)
      {
         arrowCont["a" + _loc1_].removeMovieClip();
      }
      aNum = 0;
      arrowsLeft = 10;
      arrowsHud.remaining.text = "x " + arrowsLeft;
   }
   setWind();
   setArrow();
   startPowerBar();
   bg.onPress = bgPress;
   caurina.transitions.Tweener.addTween(arrowsHud, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(powerMeter, {_alpha: 80, time: 0.5, delay: 0, transition: "easeInOutSine"});
}
function setWind()
{
   windGuage._alpha = 100;
   var _loc1_ = randRange(0, 100) - 50;
   windSpeed = _loc1_;
   windGuage.windSpeed.text = Math.abs(Math.ceil(windSpeed / 5));
   if(windSpeed < 0)
   {
      windGuage.flag.gotoAndStop(2);
      flagRight._xscale = -100;
      flagRight._x = 410;
   }
   else
   {
      windGuage.flag.gotoAndStop(1);
      flagRight._xscale = 100;
      flagRight._x = 408;
   }
}
function adjustWind()
{
   var _loc1_ = randRange(-1, 1);
   windSpeed += _loc1_ / 2;
   if(windSpeed > 50)
   {
      windSpeed = 50;
   }
   if(windSpeed > 50)
   {
      windSpeed = -50;
   }
   windGuage.windSpeed.text = Math.abs(Math.ceil(windSpeed / 5));
   if(windSpeed < 0)
   {
      windGuage.flag.gotoAndStop(2);
      flagRight._xscale = -100;
      flagRight._x = 410;
   }
   else
   {
      windGuage.flag.gotoAndStop(1);
      flagRight._xscale = 100;
      flagRight._x = 408;
   }
}
function bgPress()
{
   if(arrowReady == true)
   {
      if(arrowsLeft > 0)
      {
         _loc1_ = -powerMeter.bar._x;
         if(_loc1_ > 0)
         {
            _loc1_ -= 15;
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
         }
         else
         {
            _loc1_ += 15;
            if(_loc1_ > 0)
            {
               _loc1_ = 0;
            }
         }
         targetX = _xmouse + windSpeed;
         targetY = _ymouse + 5 + _loc1_;
         _loc4_ = resolveScore();
         if(_loc4_ < minValidShot)
         {
            finalScale = 15;
            fire();
         }
         else if(targetY - 5 < 265)
         {
            finalScale = 0;
            fire();
         }
         else
         {
            _loc3_ = (targetY - 265) / 200;
            _loc2_ = _loc3_ * 20 + 10;
            finalScale = _loc2_;
            fire();
         }
         arrowReady = false;
      }
   }
}
function setArrow()
{
   arrow = arrowCont.attachMovie("pArrow", "a" + aNum, arrowCont.getNextHighestDepth());
   aNum++;
   arrow._x = 670;
   arrow._y = 468;
   arrow.onEnterFrame = arrowEF;
}
function arrowEF()
{
   var _loc3_ = _xmouse - this._x;
   var _loc2_ = _ymouse - this._y;
   this._rotation = Math.atan2(_loc2_, _loc3_) * 180 / 3.141592653589793 + 20;
   adjustWind();
}
function fire() /*: 11 */
{
   arrowsLeft--;
   arrowsHud.remaining.text = "x " + arrowsLeft;
   arrow.arrow._x = -178;
   var _loc3_ = arrow._rotation * 3.141592653589793 / 180;
   var _loc5_ = Math.cos(_loc3_) * 178;
   var _loc4_ = Math.sin(_loc3_) * 178;
   arrow._x += _loc5_;
   arrow._y += _loc4_;
   arrow.yPos = arrow._y;
   arrow.xPos = arrow._x;
   arrow.onEnterFrame = function() /*: 8 */
   {
      if(this._yscale > finalScale)
      {
         this.xPos += (targetX - this.xPos) * easing;
         this.yPos += (targetY - this.yPos) * easing;
         this._x = this.xPos;
         this._y = this.yPos - 100 * Math.sin(3.141592653589793 * (1 - (finalScale - this._yscale) / (finalScale - 100)));
         this._yscale += (finalScale - 5 - this._yscale) * easing * 0.5;
         this._xscale += (finalScale * 0.2 - this._xscale) * easing * 0.5;
         this._rotation += -4;
      }
      else
      {
         this.arrow.gotoAndPlay(2);
         if(score != 0)
         {
            scoreboard._alpha = 0;
            scoreboard.points.text = score;
            if(gameState = "competition")
            {
               totalScore += score;
            }
            caurina.transitions.Tweener.removeTweens(scoreboard);
            caurina.transitions.Tweener.addTween(scoreboard, {_alpha: 100, time: 0.05, delay: 0, transition: "easeInOutSine", onComplete: removeScoreboard});
         }
         arrowReady = true;
         if(arrowsLeft > 0)
         {
            setArrow();
         }
         else
         {
            var wait = 0;
            _root.camera.scene.onEnterFrame = function()
            {
               wait++;
               if(wait > 60)
               {
                  sharedContent.poptropolis.reportScore("archery", totalScore);
                  delete _root.camera.scene.onEnterFrame;
               }
            };
            caurina.transitions.Tweener.addTween(powerMeter, {_alpha: 0, time: 0.25, delay: 0, transition: "easeInOutSine"});
            windGuage._alpha = 0;
         }
         if(finalScale == 0)
         {
            this._xscale = this._yscale = 0;
         }
         delete this.onEnterFrame;
      }
   };
}
function removeScoreboard() /*: 5 */
{
   score = 0;
   caurina.transitions.Tweener.addTween(scoreboard, {_alpha: 0, time: 0.05, delay: 1, transition: "easeInOutSine"});
   if(arrowsLeft == 0)
   {
      if(gameState == "practice")
      {
         windGuage._alpha = 0;
         sharedContent.poptropolis.showInstructions("archery");
         caurina.transitions.Tweener.addTween(powerMeter, {_alpha: 0, time: 0.25, delay: 0, transition: "easeInOutSine"});
      }
      else
      {
      }
   }
}
function resolveScore()
{
   var _loc3_ = targetX - 327;
   var _loc2_ = targetY - 236 - 5;
   var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   var _loc1_ = Math.ceil(10 - _loc4_ / minValidShot * 10);
   if(_loc1_ > 0)
   {
      score = _loc1_;
   }
   return _loc4_;
}
function startPowerBar()
{
   var pAngle = 0;
   var pSpeed = 0.07;
   var pRange = 123;
   powerMeter.onEnterFrame = function()
   {
      this.bar._x = 0 + Math.sin(pAngle) * pRange;
      pAngle += pSpeed;
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 400;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Archery";
roomNo = 642;
jerseyNum = 440;
medalNum = 1027;
loadSharedContent();
var arrowReady = true;
var arrowsLeft = 10;
var easing = 0.2;
var targetX = 0;
var targetY = 0;
var finalScale = 0;
this.createEmptyMovieClip("arrowCont", 1000);
var arrow;
var aNum = 0;
var windSpeed = 0;
var minValidShot = 55;
var score = 0;
var gameState = "";
var totalScore = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var spring = 0.01;
var targetRot = 5;
var vx = 0;
var friction = 0.95;
tree.onEnterFrame = function()
{
   var _loc2_ = targetRot - this._rotation;
   var _loc3_ = _loc2_ * spring;
   vx += _loc3_;
   vx *= friction;
   this._rotation += vx;
   this.leaf1._rotation += vx * -4;
   this.leaf2._rotation += vx * -2;
   this.leaf3._rotation += vx;
   this.leaf4._rotation += vx;
   this.leaf5._rotation += vx * 4;
   this.leaf6._rotation += vx * -4;
   this.leaf7._rotation += vx * -8;
   targetRot = randRange(-windSpeed / 10, windSpeed / 10);
};
