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
   itemStartY = -21.2;
   dumbbell.startY = dumbbell._y;
   char.onEnterFrame = moveChar;
   char.charScale = char._xscale = char._yscale = 100;
   char.vSpeed = 0;
   bg.onPress();
   char.avatar.gotoAndPlay("standStart");
   currMouth = char.avatar.head.mouth._currentframe;
}
function init2()
{
   delete bg.onPress;
   delete bg.onRollOver;
   bg.onRollOver = hud.gameGrad.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("target");
   };
   delete char.onRollOver;
   delete char.onPress;
   sharedContent.poptropolis.showInstructions("powerlifting");
}
function startMatch(isPractice)
{
   if(isPractice)
   {
      gameState = "practice";
   }
   else
   {
      gameState = "competition";
   }
   setup();
}
function setup() /*: 7 */
{
   testDumbbell = true;
   if(gameState == "practice")
   {
      speed = 0.015;
      speedVariable = 90;
      speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
      counter = 2970;
      startRound();
   }
   else if(dumbbell._currentframe != currLevel)
   {
      switch(currLevel)
      {
         case 1:
            caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: dumbbellIn});
            caurina.transitions.Tweener.addTween(stand.rock, {_y: 11, time: 1, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(char, {_y: 1495, time: 1, delay: 0, transition: "easeInOutSine"});
            dumbbellTargetY = 1472;
            speed = 0.015;
            speedVariable = 90;
            speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
            counter = 2970;
            break;
         case 2:
            caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: dumbbellIn});
            caurina.transitions.Tweener.addTween(stand.rock, {_y: 3, time: 1, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(char, {_y: 1489, time: 1, delay: 0, transition: "easeInOutSine"});
            dumbbellTargetY = 1466;
            speed = 0.025;
            speedVariable = 90;
            speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
            counter = 2400;
            break;
         case 3:
            caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: dumbbellIn});
            caurina.transitions.Tweener.addTween(stand.rock, {_y: -5, time: 1, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(char, {_y: 1483, time: 1, delay: 0, transition: "easeInOutSine"});
            dumbbellTargetY = 1459;
            speed = 0.035;
            speedVariable = 90;
            speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
            counter = 1800;
            break;
         case 4:
            caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: dumbbellIn});
            caurina.transitions.Tweener.addTween(stand.rock, {_y: -11, time: 1, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(char, {_y: 1477, time: 1, delay: 0, transition: "easeInOutSine"});
            dumbbellTargetY = 1453;
            speed = 0.04;
            speedVariable = 90;
            speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
            counter = 1500;
            break;
         case 5:
            caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine", onComplete: dumbbellIn});
            caurina.transitions.Tweener.addTween(stand.rock, {_y: -17, time: 1, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(char, {_y: 1471, time: 1, delay: 0, transition: "easeInOutSine"});
            dumbbellTargetY = 1447;
            speed = 0.05;
            speedVariable = 90;
            speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
            counter = 1200;
            break;
      }
   }
   else
   {
      startRound();
   }
}
function startRound() /*: 6 */
{
   panChar = panTarget;
   caurina.transitions.Tweener.addTween(go, {_alpha: 100, time: 0.25, delay: 0.5, transition: "easeInOutSine", onComplete: startRound2});
}
function startRound2() /*: 5 */
{
   caurina.transitions.Tweener.addTween(go, {_alpha: 0, time: 0.25, delay: 1, transition: "easeInOutSine"});
}
function dumbbellIn() /*: 6 */
{
   dumbbell.startY = dumbbellTargetY;
   dumbbell._y = dumbbellTargetY;
   dumbbell.gotoAndStop(currLevel);
   caurina.transitions.Tweener.addTween(dumbbell, {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine", onComplete: startRound});
}
function startLift()
{
   char.avatar.gotoAndPlay("liftingstart");
}
function moveChar()
{
   dumbbell._y = dumbbell.startY + 15 + (itemStartY + char.avatar.weights._y) * 0.36;
   dumbbell._rotation = char.avatar.weights.dumbbell._rotation;
   char.avatar.weights._visible = false;
}
function doActionEnd()
{
   hud.target.gotoAndStop(1);
   if(char.charState == "jump")
   {
      char.charState = "stand";
      char.avatar.gotoAndPlay("standStart");
   }
   else
   {
      char.charState = "stand";
      char.avatar.gotoAndPlay("standStart");
      char.avatar.head.mouth.gotoAndStop(currMouth);
   }
}
function showCongrats() /*: 6 */
{
   caurina.transitions.Tweener.addTween(congrats, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine"});
   scoreboard.score.text = "Score = " + (currLevel - 1) * 100;
   caurina.transitions.Tweener.addTween(scoreboard, {_alpha: 100, time: 0.5, delay: 1, transition: "easeInOutSine", onComplete: showTimeBonus});
}
function showTimeBonus() /*: 7 */
{
   var currWeight = (currLevel - 1) * 100;
   var wait = 0;
   scoreboard.onEnterFrame = function() /*: 7 */
   {
      wait++;
      if(wait < 60)
      {
         scoreboard.onEnterFrame = function() /*: 7 */
         {
            if(currWeight < finalScore)
            {
               currWeight++;
               scoreboard.score.text = "Score = " + currWeight;
            }
            else
            {
               caurina.transitions.Tweener.addTween(scoreboard, {_alpha: 0, time: 0.5, delay: 3, transition: "easeInOutSine"});
               _loc1_ = undefined;
               if(currLevel < 6)
               {
                  _loc1_ = 100;
               }
               else
               {
                  _loc1_ = 0;
               }
               caurina.transitions.Tweener.addTween(more, {_alpha: _loc1_, time: 0.5, delay: 3.5, transition: "easeInOutSine", onComplete: hideCongrats});
               delete scoreboard.onEnterFrame;
            }
         };
      }
   };
}
function hideCongrats() /*: 6 */
{
   if(currLevel < 6)
   {
      caurina.transitions.Tweener.addTween(congrats, {_alpha: 0, time: 0.5, delay: 3, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(more, {_alpha: 0, time: 0.5, delay: 3, transition: "easeInOutSine", onComplete: setup});
   }
   else
   {
      caurina.transitions.Tweener.addTween(congrats, {_alpha: 0, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: gameOver});
      caurina.transitions.Tweener.addTween(more, {_alpha: 0, time: 0.5, delay: 0, transition: "easeInOutSine"});
   }
}
function runWeightLift() /*: 8 */
{
   firstFrame = char.avatar._currentframe;
   hud.target.targetFrame = firstFrame;
   caurina.transitions.Tweener.addTween(hud, {_alpha: 100, time: 1, delay: 0, transition: "easeInOutSine"});
   hud.target.onEnterFrame = moveTarget;
   hud.target.onRollOver = _root.useArrow;
   hud.target.onPress = function() /*: 7 */
   {
      this.targetFrame = char.avatar._currentframe + 4;
      this.gotoAndStop(3);
      this.greenCircle.gotoAndPlay(2);
      waitForDrop = 0;
      caurina.transitions.Tweener.removeTweens(this._parent);
      caurina.transitions.Tweener.addTween(this._parent, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: resetTarget});
   };
   hud.gameGrad.onPress = function() /*: 7 */
   {
      this._parent.target.targetFrame = char.avatar._currentframe - 4;
      if(this._parent.target.targetFrame < firstFrame)
      {
         this._parent.target.targetFrame = firstFrame;
      }
      this._parent.target.gotoAndStop(2);
      this._parent.target.redCircle.gotoAndPlay(2);
      caurina.transitions.Tweener.removeTweens(this);
      caurina.transitions.Tweener.addTween(this, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: resetTarget});
   };
}
function resetTarget()
{
   hud.target.gotoAndStop(1);
}
function moveTarget()
{
   if(char.avatar._currentframe < this.targetFrame)
   {
      char.avatar.nextFrame();
   }
   if(char.avatar._currentframe > this.targetFrame)
   {
      char.avatar.prevFrame();
   }
   this._x = centerX + Math.sin(angle) * radiusX;
   this._y = centerY + Math.cos(angle) * radiusY;
   var _loc4_ = centerX - this._x;
   var _loc2_ = centerY - this._y;
   var _loc3_ = Math.atan2(_loc2_, _loc4_);
   this._rotation = _loc3_ * 180 / 3.141592653589793;
   this.swirl._rotation -= 8;
   counter--;
   if(Math.ceil(counter / 30) < 10)
   {
      this._parent.counterText.text = "0" + Math.ceil(counter / 30);
   }
   else
   {
      this._parent.counterText.text = Math.ceil(counter / 30);
   }
   if(counter == 0)
   {
      gameOver();
   }
   if(angle > -2)
   {
      angle = -2;
      speed *= -1;
      easing = false;
      easeIn = false;
      speedEase = 0;
   }
   if(angle < -4.2)
   {
      angle = -4.2;
      speed *= -1;
      easing = false;
      easeIn = false;
      speedEase = 0;
   }
   if(!easing)
   {
      if(counter % speedVariable2 == 0)
      {
         easing = true;
         easeIn = true;
         speedVariable2 = randRange(speedVariable - speedVariable / 2, speedVariable + speedVariable / 2);
      }
   }
   else if(easeIn)
   {
      if(speed > 0)
      {
         if(speed - speedEase > 0)
         {
            speedEase += 0.004;
         }
         else
         {
            easeIn = false;
            speed *= -1;
         }
      }
      else if(speed - speedEase < 0)
      {
         speedEase -= 0.004;
      }
      else
      {
         easeIn = false;
         speed *= -1;
      }
   }
   else if(speed < 0)
   {
      if(speedEase > 0)
      {
         speedEase -= 0.004;
      }
      else
      {
         easing = false;
         easeIn = true;
      }
   }
   else if(speedEase < 0)
   {
      speedEase += 0.004;
   }
   else
   {
      easing = false;
      easeIn = true;
   }
   angle += speed - speedEase;
   waitForDrop++;
   if(waitForDrop > 45)
   {
      if(char.avatar._currentframe > firstFrame)
      {
         hud.gameGrad.onPress();
         waitForDrop = 0;
      }
      else
      {
         waitForDrop = 0;
      }
   }
}
function gameOver()
{
   delete hud.target.onEnterFrame;
   hud.target._visible = false;
   sharedContent.poptropolis.reportScore("powerlifting", finalScore);
}
function runSuccess() /*: 5 */
{
   delete hud.target.onEnterFrame;
   hud.target.targetFrame = firstFrame;
   delete hud.target.onRollOver;
   delete hud.target.onPress;
   delete hud.gameGrad.onPress;
   caurina.transitions.Tweener.addTween(hud, {_alpha: 0, time: 1, delay: 0, transition: "easeInOutSine"});
   char.avatar.gotoAndPlay("lifthighpoint");
   stars.runStars();
   finalScore = currLevel * 100 + Math.ceil(counter / 30);
   waitForWave();
}
function waitForWave()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 33)
      {
         char.charState = "stand";
         char.avatar.gotoAndPlay("wave");
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 45)
            {
               if(gameState == "practice")
               {
                  finalScore = currLevel * 100 + Math.ceil(counter / 30);
                  sharedContent.poptropolis.reportScore("powerlifting", finalScore);
               }
               else
               {
                  currLevel++;
                  showCongrats();
               }
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 1600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Weight Lift";
roomNo = 650;
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var itemStartY = 0;
var centerX = -18;
var centerY = 103;
var radiusX = 252;
var radiusY = 252;
var speed = 0.025;
var angle = -3.2;
var counter = 2970;
var currLevel = 1;
var dumbbellTargetY = 0;
var currMouth = 0;
var speedVariable = 90;
var speedVariable2 = 100;
var firstFrame = 0;
var gameState = "practice";
var waitForDrop = 0;
var finalScore = 0;
var speedEase = 0;
var easing = false;
var easeIn = false;
var testDumbbell = false;
var testCount = 0;
tester.onEnterFrame = function()
{
   if(testDumbbell)
   {
      _root.trc(testCount);
      testCount++;
      if(testCount > 90)
      {
         testDumbbell = false;
         startLift();
      }
   }
   else if(testCount != 0)
   {
      testCount = 0;
   }
};
