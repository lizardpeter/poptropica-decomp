function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadTribalChars(1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 14735539, 4740668, "squint", 17, "pgwarrior", "pgwarrior", 1, "bare", "pgwarrior", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   sharedContent.loadPoptropolis();
}
function init()
{
   hud._visible = false;
   savedEF = char.onEnterFrame;
   savedEF1 = char1.onEnterFrame;
   delete char.onEnterFrame;
   delete char1.onEnterFrame;
   setCharMovement();
   bg.onPress();
   hud.name1.text = char.avatar.loadName();
   hud.name2.text = "Ancient Warrior";
}
function init2()
{
   delete bg.onPress;
   delete bg.onRollOver;
   hud.roundTxt._alpha = 0;
   hud.go._alpha = 0;
   bg.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("target");
   };
   delete char.onRollOver;
   delete char.onPress;
   delete char1.onRollOver;
   delete char1.onPress;
   hud.attackBtns.gotoAndStop(1);
   hud.btn1._alpha = hud.btn2._alpha = hud.btn3._alpha = 0;
   hud.attackBtns._visible = false;
   hud.btn1.clicked = hud.btn2.clicked = hud.btn3.clicked = false;
   sharedContent.poptropolis.showInstructions("wrestling");
   char.avatar.gotoAndPlay("stand");
   hud.winner._alpha = 0;
}
function startMatch(isPractice)
{
   if(isPractice)
   {
      gameState = "Practice";
   }
   else
   {
      gameState = "Playing";
   }
   if(!initialWalkComplete)
   {
      char.onEnterFrame = savedEF;
      char1.onEnterFrame = savedEF1;
      char1.clickClipTarget(char1Target);
      char1.reachedTargetFunction = function()
      {
         delete char1.reachedTargetFunction;
         delete char1.onEnterFrame;
      };
      char.clickClipTarget(charTarget);
      charTarget.targetFunction = function()
      {
         startRound();
         delete char.onEnterFrame;
      };
   }
   else
   {
      startRound();
   }
   panChar = panTarget;
}
function startRound() /*: 6 */
{
   if(gameState == "Playing" || gameState == "Practice")
   {
      char._x = char1._x - 42;
      charTarget._x = char._x + 5;
      hud._visible = true;
      if(gameState == "Practice")
      {
         hud.roundTxt.text = "PRACTICE";
      }
      else
      {
         hud.roundTxt.text = "ROUND " + currRound;
      }
      caurina.transitions.Tweener.addTween(hud.roundTxt, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(hud.go, {_alpha: 100, time: 0, delay: 2, transition: "easeInOutSine", onComplete: startRound2});
   }
   else if(gameState == "Practice Over")
   {
      currRound = 1;
      wins = 0;
      losses = 0;
      hud.w1.gotoAndStop(1);
      hud.l1.gotoAndStop(1);
      sharedContent.poptropolis.showInstructions("wrestling");
   }
}
function startRound2() /*: 7 */
{
   char._xscale = -100;
   char1._xscale = 100;
   char.avatar.gotoAndPlay("wrestlingstart");
   char1.avatar.gotoAndPlay("wrestlingstart");
   roundInProgress = true;
   caurina.transitions.Tweener.addTween(hud.roundTxt, {_alpha: 0, time: 0.5, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(hud.go, {_alpha: 0, time: 0.5, delay: 1, transition: "easeInOutSine"});
   hud.attackBtns.gotoAndStop(1);
   hud.attackBtns._visible = true;
   var wait = getWaitNum();
   var counter = 0;
   hud.attackBtns.onEnterFrame = function() /*: 7 */
   {
      if(counter < wait)
      {
         if(counter % 3 == 0)
         {
            this.nextFrame();
         }
         counter++;
      }
      else
      {
         arrayShuffle(buttonArray);
         caurina.transitions.Tweener.addTween(hud, {_alpha: 100, time: 0, delay: 0.5, transition: "easeInOutSine", onComplete: startRound3});
         delete this.onEnterFrame;
      }
   };
}
function startRound3() /*: 7 */
{
   hud.attackBtns._visible = false;
   buttonArray[0]._y = -63;
   buttonArray[1]._y = 49;
   buttonArray[2]._y = 160;
   caurina.transitions.Tweener.addTween(hud.btn1, {_alpha: 100, time: 0.25, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(hud.btn2, {_alpha: 100, time: 0.25, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(hud.btn3, {_alpha: 100, time: 0.25, delay: 0, transition: "easeInOutSine"});
   hud.btn1.onRollOver = _root.useArrow;
   hud.btn2.onRollOver = _root.useArrow;
   hud.btn3.onRollOver = _root.useArrow;
   hud.btn1.onRelease = function()
   {
      if(hud.attackBtns._currentframe == 1)
      {
         winRound(1);
         hud.btn1.clicked = true;
      }
      else
      {
         loseRound(2);
      }
   };
   hud.btn2.onRelease = function()
   {
      if(hud.attackBtns._currentframe == 2)
      {
         winRound(3);
         hud.btn2.clicked = true;
      }
      else
      {
         loseRound(4);
      }
   };
   hud.btn3.onRelease = function()
   {
      if(hud.attackBtns._currentframe == 3)
      {
         winRound(5);
         hud.btn3.clicked = true;
      }
      else
      {
         loseRound(6);
      }
   };
   caurina.transitions.Tweener.addTween(hud, {_alpha: 100, time: 0, delay: 1, transition: "easeInOutSine", onComplete: buttonsOff});
}
function winRound(moveNum)
{
   roundInProgress = false;
   if(wins < 4)
   {
      wins++;
   }
   if(wins == 4)
   {
      _root.trc("Game Over -win");
      gameOverWin();
      gameState = "Game Over";
   }
   if(gameState == "Practice")
   {
      gameState = "Practice Over";
   }
   currRound++;
   showRound(moveNum);
}
function loseRound(moveNum)
{
   roundInProgress = false;
   if(losses < 4)
   {
      losses++;
   }
   if(losses == 4)
   {
      _root.trc("Game Over -lose");
      gameOverLose();
      gameState = "Game Over";
   }
   if(gameState == "Practice")
   {
      gameState = "Practice Over";
   }
   currRound++;
   showRound(moveNum);
}
function gameOverWin()
{
   char.avatar.completeEvent("tribal_wrestlingCompleted");
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         char.loadScene("Coliseum", 743, 1288, "Tribal");
         delete this.onEnterFrame;
      }
   };
}
function gameOverLose()
{
   _root.trc("lose");
   var wait = 0;
   this.onEnterFrame = function()
   {
      _root.trc(wait);
      wait++;
      if(wait > 90)
      {
         char.loadScene("Coliseum", 743, 1288, "Tribal");
         delete this.onEnterFrame;
      }
   };
}
function showRound(moveNum)
{
   switch(moveNum)
   {
      case 1:
         highCounter();
         break;
      case 2:
         highFail();
         break;
      case 3:
         mediumCounter();
         break;
      case 4:
         mediumFail();
         break;
      case 5:
         chargeCounter();
         break;
      case 6:
         chargeFail();
         break;
   }
}
function highCounter()
{
   char1.avatar.gotoAndPlay("pushhigh");
   var wait = 0;
   char.onEnterFrame = function()
   {
      wait++;
      if(wait > 40)
      {
         this.avatar.gotoAndPlay("duck");
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 40)
            {
               wait = 0;
               startWin("char");
               char.avatar.resetFace();
               char.avatar.head.eyes.gotoAndStop(1);
               char.avatar.gotoAndPlay("proud");
               char1.avatar.gotoAndPlay("cry");
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 50)
                  {
                     startRound();
                     delete this.onEnterFrame;
                  }
               };
            }
         };
      }
   };
}
function highFail()
{
   char1.avatar.gotoAndPlay("pushhigh");
   char.avatar.gotoAndPlay("pushmedium");
   var wait = 0;
   char1.onEnterFrame = function()
   {
      wait++;
      if(wait > 46)
      {
         char.onEnterFrame = savedEF;
         char.airControl = false;
         char.mouseFollow = false;
         _root.showSound("boom", char._x, char._y, 4);
         char.hurting = true;
         char.ground = baseGround;
         char.jumping = true;
         char.charState = "jump";
         char.avatar.gotoAndPlay("hurt");
         char.spin = -12;
         char.vSpeed = -20;
         char.speed = -40;
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 50)
            {
               wait = 0;
               startWin("char1");
               char.avatar.gotoAndPlay("cry");
               char1.avatar.gotoAndPlay("proud");
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 100)
                  {
                     char.clickClipTarget(charTarget);
                     charTarget.targetFunction = function()
                     {
                        char.avatar.gotoAndPlay("stand");
                        startRound();
                        delete charTarget.targetFunction;
                        delete char.onEnterFrame;
                     };
                     delete this.onEnterFrame;
                  }
               };
            }
         };
      }
   };
}
function mediumCounter()
{
   char1.avatar.gotoAndPlay("push");
   char.avatar.gotoAndPlay("push");
   var wait = 0;
   char1Target.onEnterFrame = function()
   {
      wait++;
      if(wait < 40)
      {
         char._x += 5;
         char1._x += 5;
      }
      else
      {
         char1.avatar.gotoAndPlay("cry");
         char.avatar.gotoAndPlay("proud");
         wait = 0;
         char1Target.onEnterFrame = function()
         {
            wait++;
            if(wait > 100)
            {
               startWin("char");
               char.onEnterFrame = savedEF;
               char1.onEnterFrame = savedEF1;
               char1.clickClipTarget(char1Target);
               char1.reachedTargetFunction = function()
               {
                  delete char1.reachedTargetFunction;
                  char1.avatar.gotoAndPlay("stand");
                  delete char1.onEnterFrame;
               };
               char.clickClipTarget(charTarget);
               charTarget.targetFunction = function()
               {
                  char._x -= 10;
                  char._xscale = -100;
                  char.charState = null;
                  char.avatar.gotoAndPlay("stand");
                  startRound();
                  delete charTarget.targetFunction;
                  delete char.onEnterFrame;
               };
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function mediumFail()
{
   char1.avatar.gotoAndPlay("push");
   char.avatar.gotoAndPlay("push");
   var wait = 0;
   char1Target.onEnterFrame = function()
   {
      wait++;
      if(wait < 40)
      {
         char._x -= 5;
         char1._x -= 5;
      }
      else
      {
         char.avatar.gotoAndPlay("cry");
         char1.avatar.gotoAndPlay("proud");
         wait = 0;
         char1Target.onEnterFrame = function()
         {
            wait++;
            if(wait > 80)
            {
               startWin("char1");
               char.onEnterFrame = savedEF;
               char1.onEnterFrame = savedEF1;
               char1.clickClipTarget(char1Target);
               char1.reachedTargetFunction = function()
               {
                  char1._xscale = 100;
                  char1.avatar.gotoAndPlay("stand");
                  delete char1.reachedTargetFunction;
                  delete char1.onEnterFrame;
               };
               char.clickClipTarget(charTarget);
               charTarget.targetFunction = function()
               {
                  delete char.onEnterFrame;
                  delete charTarget.targetFunction;
                  char.charState = null;
                  char.avatar.gotoAndPlay("stand");
                  wait = 0;
                  char.onEnterFrame = function()
                  {
                     wait++;
                     if(wait < 5)
                     {
                        if(char.avatar._currentFrame > 44)
                        {
                           char.avatar.gotoAndPlay("stand");
                        }
                     }
                     else
                     {
                        delete char.onEnterFrame;
                     }
                  };
                  startRound();
               };
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function chargeCounter()
{
   char1.avatar.gotoAndPlay("charge");
   var wait = 0;
   charge();
   char1Target.onEnterFrame = function()
   {
      wait++;
      if(wait > 35)
      {
         char.onEnterFrame = savedEF;
         char.avatar.gotoAndPlay("jump1");
         char.airControl = false;
         char.mouseFollow = false;
         char.ground = baseGround;
         char.vSpeed = -25;
         char.speed = 0;
         wait = 0;
         char1Target.onEnterFrame = function()
         {
            wait++;
            if(wait > 50)
            {
               startWin("char");
               char.avatar.gotoAndPlay("proud");
               char1.avatar.gotoAndPlay("cry");
               wait = 0;
               char1Target.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 55)
                  {
                     char.onEnterFrame = savedEF;
                     char1.onEnterFrame = savedEF1;
                     char1.gotoAndPlay("walk");
                     char1.clickClipTarget(char1Target);
                     char1.reachedTargetFunction = function()
                     {
                        delete char1.reachedTargetFunction;
                        char1.gotoAndPlay("stand");
                        char1._xscale = 100;
                        startRound();
                        delete char1.onEnterFrame;
                     };
                     char.clickClipTarget(charTarget);
                     charTarget.targetFunction = function()
                     {
                        char._xscale = -100;
                        char.gotoAndPlay("stand");
                        delete charTarget.targetFunction;
                        delete char.onEnterFrame;
                     };
                     delete this.onEnterFrame;
                  }
               };
               delete charTarget.onEnterFrame;
            }
         };
      }
   };
}
function charge()
{
   var wait = 0;
   var runSpeed = 0;
   charTarget.onEnterFrame = function()
   {
      wait++;
      if(wait > 66)
      {
         if(runSpeed > 0)
         {
            runSpeed--;
         }
      }
      else if(wait > 38)
      {
         if(runSpeed < 8)
         {
            runSpeed++;
         }
      }
      char1._x -= runSpeed;
   };
}
function chargeFail()
{
   char1.avatar.gotoAndPlay("charge");
   var wait = 0;
   charge();
   char1Target.onEnterFrame = function()
   {
      wait++;
      if(wait > 35)
      {
         char.onEnterFrame = savedEF;
         char.airControl = false;
         char.mouseFollow = false;
         _root.showSound("boom", char._x, char._y, 4);
         char.hurting = true;
         char.ground = baseGround;
         char.jumping = true;
         char.charState = "jump";
         char.avatar.gotoAndPlay("hurt");
         char.spin = -12;
         char.vSpeed = -25;
         char.speed = -3;
         wait = 0;
         char1Target.onEnterFrame = function()
         {
            wait++;
            if(wait > 60)
            {
               startWin("char1");
               char.avatar.gotoAndPlay("cry");
               char1.avatar.gotoAndPlay("proud");
               wait = 0;
               char1Target.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 55)
                  {
                     char.onEnterFrame = savedEF;
                     char1.onEnterFrame = savedEF1;
                     char1.gotoAndPlay("walk");
                     char1.clickClipTarget(char1Target);
                     char1.reachedTargetFunction = function()
                     {
                        delete char1.reachedTargetFunction;
                        char1.gotoAndPlay("stand");
                        char1._x += 15;
                        char1._xscale = 100;
                        startRound();
                        delete char1.onEnterFrame;
                     };
                     char.clickClipTarget(charTarget);
                     charTarget.targetFunction = function()
                     {
                        char._xscale = -100;
                        char.gotoAndPlay("stand");
                        delete char.onEnterFrame;
                     };
                     delete this.onEnterFrame;
                  }
               };
               delete charTarget.onEnterFrame;
            }
         };
      }
   };
}
function startWin(winner) /*: 6 5 */
{
   if(winner == "char")
   {
      hud.winner._x = -241;
   }
   else
   {
      hud.winner._x = 238;
   }
   if(wins > 0)
   {
      hud["w" + wins].gotoAndStop(2);
   }
   if(losses > 0)
   {
      hud["l" + losses].gotoAndStop(2);
   }
   hud.winner._alpha = 100;
   caurina.transitions.Tweener.addTween(hud.winner, {_alpha: 0, time: 0.5, delay: 2, transition: "easeInOutSine"});
}
function doActionEnd()
{
   if(char1.charState == null)
   {
      char1.charState = "stand";
      char1.avatar.gotoAndPlay("stand");
   }
   if(char.charState == null)
   {
      char.charState = "stand";
      char.avatar.gotoAndPlay("stand");
      char1.charState = "stand";
      char1.avatar.gotoAndPlay("stand");
   }
}
function getWaitNum()
{
   var _loc1_ = 0;
   switch(currRound)
   {
      case 1:
         _loc1_ = 90 + randRange(1, 9);
         break;
      case 2:
         _loc1_ = 75 + randRange(1, 9);
         break;
      case 3:
         _loc1_ = 60 + randRange(1, 9);
         break;
      case 4:
         _loc1_ = 45 + randRange(1, 9);
         break;
      case 5:
         _loc1_ = 30 + randRange(1, 9);
         break;
      case 6:
         _loc1_ = 30 + randRange(1, 9);
         break;
      case 7:
         _loc1_ = 30 + randRange(1, 9);
         break;
   }
   return _loc1_;
}
function setCharMovement()
{
   char._xscale = -100;
   char._yscale = 100;
   char.vSpeed = 0;
   char1.avatar.gotoAndPlay("stand");
}
function buttonsOff()
{
   hud.attackBtns._visible = false;
   for(var _loc3_ = 1; _loc3_ <= 3; _loc3_++)
   {
      _loc2_ = _root.camera.scene.hud["btn" + _loc3_];
      if(_loc2_.clicked)
      {
         caurina.transitions.Tweener.addTween(_loc2_, {_alpha: 0, time: 0.5, delay: 2, transition: "easeInOutSine", onComplete: cleanupBtns});
      }
      else
      {
         _loc2_._alpha = 0;
      }
      delete _loc2_.onRollOver;
      delete _loc2_.onRelease;
   }
   if(roundInProgress)
   {
      _loc9_ = 0;
      if(hud.attackBtns._currentframe == 1)
      {
         _loc9_ = 2;
      }
      else if(hud.attackBtns._currentframe == 2)
      {
         _loc9_ = 4;
      }
      else if(hud.attackBtns._currentframe == 3)
      {
         _loc9_ = 6;
      }
      loseRound(_loc9_);
   }
}
function cleanupBtns()
{
   hud.btn1.clicked = hud.btn2.clicked = hud.btn3.clicked = false;
}
function arrayShuffle(array_arr)
{
   for(var _loc2_ = 0; _loc2_ < array_arr.length; _loc2_++)
   {
      _loc3_ = Math.floor(Math.random() * array_arr.length);
      _loc4_ = array_arr[_loc2_];
      array_arr[_loc2_] = array_arr[_loc3_];
      array_arr[_loc3_] = _loc4_;
   }
   return array_arr;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 534;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Wrestling";
roomNo = 651;
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
var currRound = 1;
var buttonArray = [hud.btn1, hud.btn2, hud.btn3];
var wins = 0;
var losses = 0;
var roundInProgress = false;
var savedEF;
var savedEF1;
var gameState = "";
var initialWalkComplete = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
