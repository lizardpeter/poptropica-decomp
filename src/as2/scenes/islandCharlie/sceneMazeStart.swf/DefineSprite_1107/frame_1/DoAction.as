function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 7489323, "open", "wkgloop01", "wkgloop01", 1, "wkgloop01", "wkgloop01", "wkgloop01", 1, 1, "wkgloop01", 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 10701575, "casual", "mthfemwar", "astroprincess", 1, "wkveruca01", "wkveruca01", "wkveruca01", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale = -100;
   char3.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 15327059, "open", 1, "pmunster", 1, "wkviolet01", "wkviolet01", "wkviolet01", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = -100;
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7829367, "open", "wkwonka", "wkwonka", 1, "wkwonka", "wkwonka", "wkwonka", 1, 1, 1, 1);
   char6.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setTube();
   setConveyers();
   char.avatar.FunBrain_so.data.charlie_fallingIntoMaze = true;
   cane._visible = false;
   if(char.avatar.checkItem(wonkasCane))
   {
      for(i = 1; i <= 6; i++)
      {
         curChar = this["char" + i];
         curChar._visible = false;
         delete curChar.onEnterFrame;
      }
   }
   else if(char.avatar.checkEvent("charlie_startedMaze"))
   {
      setGetCane();
   }
   else
   {
      startingIntro = true;
   }
   checkNonMemberBlock();
}
function init2()
{
   if(startingIntro)
   {
      startIntro();
   }
}
function startIntro()
{
   _root.takeClick._visible = true;
   exitHit.id = null;
   char._x = 676;
   char._y = 540;
   char._xscale = -char.charScale;
   savedPanMax = _root.panMax;
   _root.panMax = 20;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 150)
      {
         delete onEnterFrame;
         _root.panMax = savedPanMax;
         _root.manualSay(char6, "Notice how all these passages\nare sloping downwards! We...");
         char6.sayFunction = function()
         {
            runAround();
         };
      }
      else if(wait == 110)
      {
         panChar = char6;
      }
      else if(wait == 30)
      {
         panChar = panTarget;
      }
   };
}
function runAround()
{
   for(i = 1; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar.maxSpeed = curChar.runMaxSpeed;
      curChar.canRun = true;
      curChar.bx = curChar._x;
   }
   wait = 0;
   onEnterFrame = function()
   {
      for(i = 1; i <= 4; i++)
      {
         curChar = this["char" + i];
         if(Math.random() < 0.2)
         {
            curChar.targetHor = true;
            curChar.targetX = curChar.bx + Math.random() * 200 - 100;
         }
      }
      wait++;
      if(wait == 60)
      {
         _root.manualSay(char6, "Wait a minute!");
         char6.sayFunction = function()
         {
            delete onEnterFrame;
            runOff();
         };
      }
      else if(wait == 10 || wait == 20 || wait == 40 || wait == 50)
      {
         char6._xscale *= -1;
      }
   };
}
function runOff()
{
   for(i = 1; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar.checkHits = true;
      curChar.targetX = 1564;
      curChar.targetHor = true;
   }
   panChar = char4;
   char6._xscale = -char6.charScale;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         char.avatar.completeEvent("charlie_startedMaze");
         endRunOff();
      }
   };
}
function endRunOff()
{
   panChar = char6;
   char6._xscale = char6.charScale;
   _root.manualSay(char6, "Hmm, look at that. Children\nmisbehaving. We'd better find them\nbefore they mess everything up.");
   char6.sayFunction = function()
   {
      panChar = char;
      _root.manualSay(char, "Which way do we go?");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         _root.manualSay(char6, "Why, the right way of course!");
         char6.sayFunction = function()
         {
            delete char6.sayFunction;
            setGetCane();
            char6.onPress();
            char6.sayFunction = function()
            {
               char6._xscale = -char6.charScale;
               _root.manualSay(char6, "Charlie, you come with me.");
               char6.sayFunction = function()
               {
                  char6._xscale = char6.charScale;
                  delete char6.sayFunction;
                  _root.takeClick._visible = false;
               };
            };
         };
      };
   };
}
function setGetCane()
{
   exitHit.id = null;
   for(i = 1; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar._visible = false;
      delete curChar.onEnterFrame;
   }
   cane._visible = true;
   cane.id = "hit";
   cane.funcName = "itemHit";
   cane.item = wonkasCane;
   cane.onRollOver = _root.useArrow;
   cane.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   cane.getItemFunction = function()
   {
      setWonkaGone();
   };
   char6.interaction = "phrase";
   char6.talkyText = "Do me a favor and fetch my cane\nand we'll see if we can't\ndo something about this.";
   onEnterFrame = function()
   {
      if(char._x > char6._x)
      {
         char6.onPress();
      }
   };
}
function setWonkaGone()
{
   exitHit.id = "hit";
   char5._visible = false;
   char6._visible = false;
   onEnterFrame = function()
   {
      if(char._x > char6._x - 200)
      {
         delete onEnterFrame;
         char.mouseFollow = false;
         useTargetControl = false;
         char.trackingClip = false;
         _root.manualSay(char, "Where'd they go?");
      }
   };
}
function setTube()
{
   tubeRight.candyBalls.onEnterFrame = addRightCandyBall;
}
function addRightCandyBall()
{
   if(Math.random() < 0.7)
   {
      return;
   }
   cb = this.attachMovie("CandyBall", "candyBall" + this.getNextHighestDepth(), this.getNextHighestDepth());
   cb.gotoAndStop(Math.ceil(Math.random() * cb._totalframes));
   cb._y = Math.random() * 30 - 15;
   cb.vx = -8 - Math.random() * 3;
   cb.onEnterFrame = moveRightCandyBall;
}
function moveRightCandyBall()
{
   this._x += this.vx;
   if(this._x < -180)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setConveyers()
{
   for(i = 1; i <= 2; i++)
   {
      conv = this["candyConveyer" + i];
      conv.radius = 138;
      if(i == 2)
      {
         conv.radius = 110;
      }
      conv.radians = 0;
      conv.vr = 0.03;
      conv.numCandies = 12;
      conv.num = i;
      conv.candies = new Array();
      for(j = 1; j <= conv.numCandies; j++)
      {
         candy = conv.attachMovie("Candy", "candy" + j, j);
         candy.gotoAndStop(j % candy._totalframes + 1);
         candy.radians = j * 2 * 3.141592653589793 / conv.numCandies;
         candy.vy = 0;
         conv.candies.push(candy);
      }
      conv.onEnterFrame = updateConveyer;
   }
}
function updateConveyer()
{
   this.radians += this.vr;
   for(i = 0; i < this.candies.length; i++)
   {
      candy = this.candies[i];
      candy._x = -this.radius * Math.cos(this.radians + candy.radians);
      candy._xscale = candy._yscale = 70 + 30 * Math.sin(this.radians + candy.radians);
      candy._alpha = 300 * Math.sin(this.radians + candy.radians);
      if(candy._alpha > 100)
      {
         candy._alpha = 100;
      }
      if(this.num == 1)
      {
         if(candy._xscale < 70 && candy._x < 0)
         {
            candy._y = -100;
            candy.vy = 0;
         }
         candy.vy += gravity;
         candy._y += candy.vy;
         if(candy._y >= 0)
         {
            candy._y = 0;
            candy.vy *= -0.5;
         }
      }
      else if(candy._xscale < 96 && candy._x > 0)
      {
         candy._y += -4;
      }
      else
      {
         candy._y = 0;
      }
   }
}
function checkNonMemberBlock()
{
   if(!_root.isActiveMember())
   {
      char._x = 676;
      char._y = 520;
      createEmptyMovieClip("nonMemberBlockClip", getNextHighestDepth());
      nonMemberBlockClip._x = 1140;
      nonMemberBlockClip._y = 539;
      nonMemberBlockClip.onEnterFrame = function()
      {
         if(char._x > this._x + 10)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            char.clickClipTarget(this);
         }
      };
      nonMemberBlockClip.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("Charlie/nonMemberBlock.swf", true);
      };
   }
}
function clearNonMemberBlock()
{
   delete nonMemberBlockClip.onEnterFrame;
}
baseGround = 1000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Maze Start";
roomNo = 721;
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
