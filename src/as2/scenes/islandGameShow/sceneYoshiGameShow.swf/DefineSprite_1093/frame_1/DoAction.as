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
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16039230, 16777215, 1, 1, 1, "GSyoshiHost", 1, "GSyoshiHost", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.navBar._visible = false;
   yoshiExit._visible = false;
   _root.navBar._visible = false;
   char1.interaction = "phrase";
   startPantsFrame = char.avatar.pantsFrame;
   startShirtFrame = char.avatar.shirtFrame;
   startOverpantsFrame = char.avatar.overpantsFrame;
   startFacialFrame = char.avatar.facialFrame;
   startOvershirtFrame = char.avatar.overshirtFrame;
   startPackFrame = char.avatar.packFrame;
   char1.talkHeight = 140;
   if(char.avatar.FunBrain_so.data.yoshi3)
   {
      if(char.avatar.FunBrain_so.data.yoshi3 == 1)
      {
         comingFromYoshi3 = true;
      }
      else if(char.avatar.FunBrain_so.data.yoshi3 == 2)
      {
         comingFromYoshi3 = true;
      }
      else
      {
         comingFromYoshi3 = false;
      }
   }
   if(comingFromYoshi3)
   {
      if(char.avatar.FunBrain_so.data.yoshi3 == 1)
      {
         winTask(3);
         char.avatar.FunBrain_so.data.yoshi3 = 3;
      }
      else if(char.avatar.FunBrain_so.data.yoshi3 == 2)
      {
         loseTask(3);
         char.avatar.FunBrain_so.data.yoshi3 = 3;
      }
   }
   else
   {
      char.avatar.pantsFrame = "GSdiaper";
      char.avatar.shirtFrame = "GSdiaper";
      char.avatar.overpantsFrame = "GSdiaper";
      char.avatar.overshirtFrame = 1;
      char.avatar.facialFrame = "GSdiaper";
      char.avatar.packFrame = 1;
      char.avatar.item._visible = false;
      char.avatar.setParts();
      setupIntroduction();
   }
}
function init2()
{
}
function setupIntroduction() /*: 9 */
{
   _root.takeClick._visible = true;
   panChar = panTarget;
   char._xscale = -100;
   wait = 0;
   this.onEnterFrame = function() /*: 9 */
   {
      wait++;
      if(wait > 30)
      {
         _root.manualSay(char1, "Welcome to Mr. Yoshi's\nSuper Terrific Challenge!");
         char1.sayFunction = function() /*: 8 */
         {
            _root.manualSay(char1, "Our host is the always\ncharming, MR. YOSHI!");
            char1.sayFunction = function() /*: 7 */
            {
               caurina.transitions.Tweener.addTween(panTarget, {_x: 1340, _y: 570, time: 0.7, delay: 0.1, transition: "easeInOutSine"});
               caurina.transitions.Tweener.addTween(panTarget, {_x: 1338, _y: 1226, time: 0.7, delay: 3, transition: "easeInOutSine", onComplete: intro2});
            };
         };
         delete this.onEnterFrame;
      }
   };
}
function intro2()
{
   _root.manualSay(char1, "As you know, you will be given\nthree tasks to complete.");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "If Mr. Yoshi is amused\nafter each task, you\nwin the game!");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "If Mr. Yoshi is not amused\nafter any task, you will be\ndismissed from the show.");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "Let's get started!");
            char1.sayFunction = function()
            {
               _root.manualSay(char, "Uh, isn't this costume\na little strange?");
               char.sayFunction = function()
               {
                  _root.manualSay(char1, "Absolutely, but then,\nso is Mr. Yoshi!\nLet's go!");
                  char1.sayFunction = function()
                  {
                     _root.takeClick._visible = false;
                     _root.popup("GameShow/yoshiTask1.swf", true);
                     delete char1.sayFunction;
                  };
               };
            };
         };
      };
   };
}
function launchPopup()
{
   _root.popup("GameShow/yoshiTask2.swf", true);
}
function winTask(task) /*: 12 11 */
{
   char._xscale = -100;
   passedTask = task;
   panChar = panTarget;
   _root.trc("PASSED GAME");
   wait = 0;
   var waitTarget = 0;
   switch(passedTask)
   {
      case 1:
         waitTarget = 30;
         break;
      case 2:
         waitTarget = 60;
         break;
      case 3:
         waitTarget = 0;
         break;
   }
   this.onEnterFrame = function() /*: 11 */
   {
      wait++;
      if(wait > waitTarget)
      {
         _root.closePopup();
         _root.takeClick._visible = true;
         _root.manualSay(char1, "Well done! Let's see\nif Mr. Yoshi is amused!");
         char1.sayFunction = function() /*: 9 */
         {
            caurina.transitions.Tweener.addTween(panTarget, {_x: 1340, _y: 570, time: 0.7, delay: 0.1, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(panTarget, {_alpha: 0, time: 0, delay: 4.5, transition: "easeInOutSine", onComplete: yoshiAmused});
            caurina.transitions.Tweener.addTween(panTarget, {_x: 1338, _y: 1226, time: 0.7, delay: 7, transition: "easeInOutSine", onStart: changeCostume, onComplete: winTask_part2});
            delete char1.sayFunction;
         };
         delete this.onEnterFrame;
      }
   };
}
function changeCostume()
{
   if(passedTask == 1)
   {
      char.avatar.pantsFrame = startPantsFrame;
      char.avatar.shirtFrame = startShirtFrame;
      char.avatar.overpantsFrame = startOverpantsFrame;
      char.avatar.facialFrame = startFacialFrame;
      char.avatar.overshirtFrame = startOvershirtFrame;
      char.avatar.pantsFrame = "pRooster2";
      char.avatar.shirtFrame = "pRooster2";
      char.avatar.facialFrame = "pRooster2";
      char.avatar.overshirtFrame = 1;
      char.avatar.packFrame = 1;
      char.avatar.item._visible = false;
      char.avatar.setParts();
   }
   if(passedTask == 2)
   {
      char.avatar.pantsFrame = startPantsFrame;
      char.avatar.shirtFrame = startShirtFrame;
      char.avatar.overpantsFrame = startOverpantsFrame;
      char.avatar.facialFrame = startFacialFrame;
      char.avatar.overshirtFrame = startOvershirtFrame;
      char.avatar.overshirtFrame = "GSbowlingBall";
      char.avatar.facialFrame = 1;
      char.avatar.packFrame = 1;
      char.avatar.item._visible = false;
      char.avatar.setParts();
   }
}
function winTask_part2()
{
   yoshi.head.gotoAndStop(1);
   tv.yoshi.head.gotoAndStop(1);
   sign.word2.gotoAndStop(1);
   sign.word1.gotoAndStop(1);
   switch(passedTask)
   {
      case 1:
         _root.manualSay(char1, "Congratulations!\nAre you ready for task #2?");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "Well, yeah, but seriously,\nwhat's up with these costumes?");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "Mr. Yoshi loves to make\npeople do outrageous things!");
               char1.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  _root.popup("GameShow/yoshiTask2.swf", true);
                  delete char1.sayFunction;
               };
            };
         };
         break;
      case 2:
         _root.manualSay(char1, "Congratulations!\nAre you ready for task #3?");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "How do you move in\nthis thing?");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "You look great!\nLet's go!");
               char1.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  char.loadScene("YoshiTask3", 851, 1189, "GameShow");
                  delete char1.sayFunction;
               };
            };
         };
         break;
      case 3:
         char.avatar.completeEvent("gameshow_passedYoshi");
         _root.manualSay(char1, "Well done, you've\nwon Mr. Yoshi's Super\nTerrific Challenge!");
         char1.talkyText = "Well done, you've\nwon Mr. Yoshi's Super\nTerrific Challenge!";
         yoshiExit._visible = true;
         blossoms.runBlossoms();
         _root.trc("WON GAME THREE");
         _root.navBar._visible = true;
         break;
   }
}
function loseTask(task) /*: 11 10 */
{
   panChar = panTarget;
   _root.trc("LOST GAME");
   wait = 0;
   var waitTarget = 0;
   switch(task)
   {
      case 1:
         waitTarget = 30;
         break;
      case 2:
         waitTarget = 60;
         break;
      case 3:
         waitTarget = 0;
         break;
   }
   this.onEnterFrame = function() /*: 10 */
   {
      wait++;
      if(wait > waitTarget)
      {
         _root.closePopup();
         _root.takeClick._visible = true;
         _root.manualSay(char1, "Interesting! Let's see\nif Mr. Yoshi is amused!");
         char1.sayFunction = function() /*: 8 */
         {
            caurina.transitions.Tweener.addTween(panTarget, {_x: 1340, _y: 570, time: 0.7, delay: 0.1, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(panTarget, {_alpha: 0, time: 0, delay: 4.5, transition: "easeInOutSine", onComplete: yoshiNotAmused});
            caurina.transitions.Tweener.addTween(panTarget, {_x: 1338, _y: 1226, time: 0.7, delay: 7, transition: "easeInOutSine", onComplete: loseTask_part2});
         };
         delete this.onEnterFrame;
      }
   };
}
function loseTask_part2()
{
   _root.manualSay(char1, "Well, you gave it\na shot! Goodbye.");
   char1.sayFunction = function()
   {
      char.loadScene("Tokyo", 812, 1508, "GameShow");
   };
}
function yoshiAmused()
{
   yoshi.head.gotoAndStop(3);
   tv.yoshi.head.gotoAndStop(3);
   sign.word2.gotoAndStop(2);
}
function yoshiNotAmused()
{
   yoshi.head.gotoAndStop(2);
   tv.yoshi.head.gotoAndStop(2);
   sign.word1.gotoAndStop(2);
   sign.word2.gotoAndStop(2);
}
baseGround = 1306;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Yoshi Game Show";
roomNo = 518;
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
var passedTask;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var startPantsFrame;
var startShirtFrame;
var startOverpantsFrame;
var startPantsFrame;
var startFacialFrame;
var startOvershirtFrame;
var comingFromYoshi3 = false;
yoshi.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
yoshi.onRelease = function()
{
   var wait = 0;
   yoshi.head.gotoAndStop(2);
   tv.yoshi.head.gotoAndStop(2);
   sign.word1.gotoAndStop(2);
   sign.word2.gotoAndStop(2);
   yoshi.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         yoshi.head.gotoAndStop(1);
         tv.yoshi.head.gotoAndStop(1);
         sign.word1.gotoAndStop(1);
         sign.word2.gotoAndStop(1);
         delete this.onEnterFrame;
      }
   };
};
