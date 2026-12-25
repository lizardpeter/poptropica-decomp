function loadTrade()
{
   this.tradeClip = _root.createEmptyMovieClip("TradeClip", _root.popupBackDepth - 13);
   this.tradeClip.loadMovie("scenes/islandTrade/tradeInterface.swf");
   _global.gTradeUser = this;
}
function makeCrew(t, id, price)
{
   if(_global.TradeGame.player.hasCrew(id) == false)
   {
      t.targetFunction = function()
      {
         if(_global.TradeGame.player.gold < price)
         {
            t.a3 = "You cannot afford\nto hire me.";
         }
         else
         {
            t.a3 = "Aye Aye, Captain!\nI'll meet you at the ship.";
            t.askFunction3 = function()
            {
               _root.TradeClip.buyCrew(id, price);
               this.talkyText = this.a3;
               this.interaction = "phrase";
            };
         }
      };
   }
   else
   {
      t._visible = false;
   }
}
function tradeReady()
{
   _root.nextFrame();
}
function tradeReady(island)
{
   island.loadCrew(this, this.isCrewLeft);
   var myInit2 = init2;
   this.init2 = function()
   {
      _root.trc("init2 called from tradeReady");
      tradeClip.visitPort();
      myInit2();
   };
}
function crewLoaded()
{
   shipNum = _global.TradeGame.player.ship.sType.id;
   shipFilters = shipLoader.filters;
   shipLoader.loadMovie("scenes/islandTrade/assets/shipSide" + shipNum + ".swf");
}
function makeTrader(t)
{
   t.interaction = "phrase";
   t.talkyText = "Let's trade!";
   t.sayFunction = function()
   {
      tradeClip.showTrade();
   };
}
function init()
{
   fg.swapDepths(getNextHighestDepth());
   cutClip.swapDepths(getNextHighestDepth());
   setStart();
   if(char.avatar.checkEvent("trade_gotTreasure"))
   {
      bgVector.gotoAndStop(3);
      _root.makeBackground();
      useShovel = function()
      {
         _root.manualSay(char, "I already got the treasure!");
      };
   }
}
function init2()
{
}
function setStart()
{
   for(i = 1; i <= numPirates; i++)
   {
      pirate = this["char" + i];
      pirate._visible = false;
   }
   shipLoader2._visible = false;
}
function useShovel()
{
   if(Math.abs(hole._x - char._x) < 200)
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(hole);
      hole.targetFunction = function()
      {
         _root.manualSay(char, "Time to start digging...");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char.action("shovel");
            showCutClip();
         };
      };
   }
   else
   {
      _root.manualSay(char, "This doesn't look\nlike the spot the treasure\nmap points to.");
   }
}
function showCutClip()
{
   cutClip._alpha = 0;
   cutClip._visible = true;
   cutClip._x = char._x;
   cutClip.onEnterFrame = function()
   {
      this._alpha += 2;
      if(this._alpha > 300)
      {
         bgVector.nextFrame();
         _root.makeBackground();
         this.onEnterFrame = function()
         {
            this._alpha -= 5;
            if(this._alpha < 0)
            {
               delete this.onEnterFrame;
               _root.manualSay(char, "Phew! Well, I think I'm going\nto need the crew's help to\nload this on the ship!");
               showPirates();
               char.sayFunction = function()
               {
                  setDialogue();
                  char1.onPress();
               };
            }
         };
      }
   };
}
function showPirates()
{
   for(i = 1; i <= numPirates; i++)
   {
      pirate = this["char" + i];
      pirate._visible = true;
   }
   shipLoader2._visible = true;
   crew0.isPlayer = true;
   crew1.isPlayer = true;
}
function setDialogue()
{
   char1.interaction = "statement";
   char.talkyText = "Captain Crawfish!!??\nBut I thought you were...";
   char.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = piratePan;
      _root.manualSay(char1, "So we meet again!");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "My good and loyal spy was watching\nthe governor, waiting for someone\nto bring him the map.");
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "You've done\nwell, my servant.");
            char1.sayFunction = function()
            {
               _root.manualSay(char2, "They played right\ninto our hands!");
               char2.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char1, "And now, it is time\nto claim my treasure!");
                  char1.sayFunction = function()
                  {
                     delete this.sayFunction;
                     startBattle();
                  };
               };
            };
         };
      };
   };
}
function startBattle()
{
   wait = 0;
   shipLoader2.by = shipLoader2._y;
   onEnterFrame = rainCannonBalls;
}
function rainCannonBalls()
{
   if(Math.random() * 10 < 1)
   {
      shipLoader2.mag = 6;
      shipLoader2.tShake = 0;
      shipLoader2.onEnterFrame = shakeShip;
   }
   _x = Math.random() * 4 - 2;
   _y = Math.random() * 4 - 2;
   wait++;
   if(wait == 30)
   {
      char1._xscale = char1.charScale;
      _root.manualSay(char1, "What's going on!!??");
   }
   else if(wait == 120)
   {
      _root.manualSay(char4, "We're under attack!\nRun for it!!!");
   }
   else if(wait == 160)
   {
      for(i = 1; i <= numPirates; i++)
      {
         pirate = this["char" + i];
         pirate.maxSpeed = 16 + Math.random() * 8;
         pirate.targetX = 5000;
      }
   }
   if(wait > 280)
   {
      delete onEnterFrame;
      for(i = 2; i <= numPirates; i++)
      {
         pirate = this["char" + i];
         delete pirate.onEnterFrame;
         pirate._visible = false;
      }
      shrinkScene();
   }
   else if(wait > 50 && Math.random() < 0.05)
   {
      addCannonBall();
   }
}
function shakeShip()
{
   this.tShake += 0.5;
   this._y = this.by + this.mag * Math.sin(this.tShake);
   this.mag *= 0.95;
}
function addCannonBall()
{
   ball = attachMovie("CannonBall", "ball" + getNextHighestDepth(), getNextHighestDepth());
   ball._x = 2200 + Math.random() * 600;
   ball._y = 300;
   ball.vx = 10 + Math.random() * 4;
   ball.vy = 16;
   ball.onEnterFrame = moveCannonBall;
}
function moveCannonBall()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      this.removeMovieClip();
   }
}
function shrinkScene()
{
   _xscale = _yscale = sceneScale * 100;
   createEmptyMovieClip("battlePan", getNextHighestDepth());
   battlePan._x = 1150;
   panChar = battlePan;
   _root.camera._x = -850;
   _root.camera._y = 0;
   shipLoader2.vy = 0;
   shipLoader2.onEnterFrame = sinkShip;
}
function sinkShip()
{
   this._x += Math.random() * 4 - 2;
   if(this.vy < 4)
   {
      this.vy += 0.2;
   }
   this._y += this.vy;
   if(Math.random() < 0.5)
   {
      makeSmoke();
   }
   if(this._y > 1800)
   {
      showBoy();
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 30)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
   }
}
function makeSmoke()
{
   smoke = smokes.attachMovie("Smoke", "smoke" + smokes.getNextHighestDepth(), smokes.getNextHighestDepth());
   smoke._x = shipLoader2._x - 800 + Math.random() * 400;
   smoke._y = shipLoader2._y - 350 + Math.random() * 100;
   smoke.vy = 0;
   smoke._rotation = Math.random() * 360;
   smoke._xscale = smoke._yscale = Math.random() * 100 + 100;
   smoke.onEnterFrame = moveSmoke;
}
function moveSmoke()
{
   this.vy -= 0.2;
   this._y += this.vy;
   this._xscale = this._yscale += 4;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function showBoy()
{
   _xscale = _yscale = 100;
   _root.camera._x = -1500;
   _root.camera._y = -400;
   if(crew0 == undefined)
   {
      showCrawfish();
      return;
   }
   panChar = crew0;
   _root.manualSay(crew0, "Take that you scallywag!!!\nDidn't I tell you I'd sink\nCaptain Crawfish someday!");
   crew0.sayFunction = function()
   {
      delete this.sayFunction;
      if(crew1 == undefined)
      {
         showCrawfish();
         return;
      }
      panChar = crew1;
      _root.manualSay(crew1, "I never did like crawfish...");
      crew1.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = char;
         _root.manualSay(char, "Good work crew! Now\nlet's load this treasure\nand get out of here!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            showCrawfish();
         };
      };
   };
}
function showCrawfish()
{
   char1._x = char1.targetX = crawfishTarget._x;
   char1._y = char1.ground = crawfishTarget._y;
   char1._xscale = char1.charScale;
   panChar = char1;
   curse = "Curse you " + char.avatar.loadName() + "!!!\nYou can't just leave me here!";
   _root.manualSay(char1, curse);
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.popup("Trade/sailAway.swf");
      char.avatar.completeEvent("trade_gotTreasure");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 5257770, "squint", "captCrawfish", "captCrawfish", "captCrawfish", "captCrawfish", "captCrawfish", "captCrawfish", 1, "captCrawfish", "captCrawfish", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5257770, "squint", 14, "shadow2", 1, "skullMainServant", "skullMainServant", "skullMainServant", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 16362007, "open", "skullPirate5", "scuffMarks", "eyePatch", "skullPirate5", "skullPirate5", "skullPirate5", 1, "pirateSword2", "1 ", "skullPirate5");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 10066329, "squint", "FLpirate3", "skullPirate8", "eyePatch", "skullPirate8", "skullPirate8", "skullPirate8", 1, 1, "skullMainFarmer2", "FLpirate3");
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 16362007, "squint", "skullPirate2", "skullPirate8", "eyePatch", "skullPirate2", "skullPirate2", "skullPirate2", 1, "pirateSword2", "skullPirate2", "skullPirate2");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   shipLoader2.loadMovie("scenes/islandTrade/assets/shipSide7.swf");
}
baseGround = 1230;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Treasure Island";
roomNo = 306;
hasItems = false;
portID = 6;
cutClip._visible = false;
numPirates = 5;
sceneScale = 0.48;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
fg.mc1_0._x += 1;
_root.loadSceneChars(numPirates);
