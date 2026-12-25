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
   setStart();
   if(char.avatar.checkEvent(mapEventName))
   {
      parrot._visible = false;
      char2._visible = false;
   }
   else if(char.avatar.checkEvent("trade_gotParrot"))
   {
      setGotParrot();
   }
   else if(char.avatar.checkEvent("trade_catchParrot"))
   {
      setScurvy();
      glideParrot();
   }
   else
   {
      setParrot();
   }
   setSmoke();
}
function init2()
{
}
function setStart()
{
   makeTrader(char1);
   char1.q1 = "Who are you?";
   char1.a1 = "I'm a merchant.";
   char1.q2 = "What do you trade?";
   char1.a2 = "Medicine, Spice, and Treasure.";
   char1.q3 = "I'd like to trade.";
   char1.a3 = "Ok.";
}
function setSmoke()
{
   ventHit.by = ventHit._y;
   ventHit.downY = 258;
   smoke.onEnterFrame = function()
   {
      if(char.currentHit == ventHit || cloggedVent)
      {
         ventHit._y += (ventHit.downY - ventHit._y) / 3;
         roof._y = ventHit._y;
      }
      else
      {
         ventHit._y += (ventHit.by - ventHit._y) / 3;
         roof._y = ventHit._y;
      }
      if(Math.random() < 0.3)
      {
         s = this.attachMovie("Smoke", "s" + this.getNextHighestDepth(), this.getNextHighestDepth());
         if(char.currentHit == ventHit || cloggedVent)
         {
            s._xscale = s._yscale = Math.random() * 5 + 5;
            s.vx = Math.random() * 4 - 2;
            s.vy = 0;
            s.fadeMe = true;
         }
         else
         {
            s._xscale = s._yscale = Math.random() * 50 + 50;
            s.vx = 0;
            s.vy = 0;
         }
         s._rotation = Math.random() * 360;
         s.onEnterFrame = moveSmoke;
      }
   };
}
function moveSmoke()
{
   this.vy += -0.1;
   if(this._y < -100)
   {
      this.vy *= 0.95;
   }
   this.vx += 0.04;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 2;
   this._rotation += 1;
   if(this.fadeMe)
   {
      this._alpha -= 2;
   }
   if(this._y < -300 || this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setParrot()
{
   char2.interaction = "phrase";
   char2.talkyText = "Away with ye! There not be\nroom here for two.";
   parrot.step = 0;
   parrot.talkyText = "Squaawk! Jump in the sea,\nthen come and find me!";
   parrot.interaction = "phrase";
   parrot.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   parrot.sayFunction = function()
   {
      parrot.fly();
   };
}
function parrotChallenge()
{
   _root.takeClick._visible = false;
   parrot._visible = false;
   parrot.step++;
   switch(parrot.step)
   {
      case 1:
         onEnterFrame = checkWater;
         break;
      case 2:
         onEnterFrame = checkVent;
         break;
      case 3:
         setScurvy();
         break;
   }
}
function checkWater()
{
   if(char.currentHit == waterHit)
   {
      delete onEnterFrame;
      parrot._x = 3835;
      parrot._y = 501;
      parrot._visible = true;
      parrot.talkyText = "Squaawk! Clog the vent,\nthen see where I went!";
   }
}
function checkVent()
{
   if(char.currentHit == ventHit)
   {
      cloggedVent = true;
      delete onEnterFrame;
      parrot._x = 5713;
      parrot._y = 640;
      parrot._visible = true;
      parrot.talkyText = "Squaawk! To the old tower go,\nand find a pirate I know!";
   }
}
function setScurvy()
{
   char2.interaction = "phrase";
   char2.targetFunction = function()
   {
      _root.takeClick._visible = true;
      this.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char2, "Return him to me, and\nye shall have a reward.");
         _root.takeClick._visible = false;
         char.avatar.completeEvent("trade_catchParrot");
         glideParrot();
      };
   };
   char2.talkyText = "Aye, me faithful\nparrot has directed ye\nto me hiding spot.";
}
function glideParrot()
{
   parrot._visible = true;
   delete parrot.onRollOver;
   delete parrot.onPress;
   parrot.gliding = true;
   parrot.glide();
   parrot._x = 3100;
   parrot._y = 130;
}
function useCracker()
{
   if(parrot.gliding)
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "Polly wanna cracker?\nCome and get it!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.deleteItem(CRACKER_NUM);
         char.avatar.completeEvent("trade_gotParrot");
         _root.takeClick._visible = false;
         setGotParrot();
      };
   }
   else
   {
      _root.manualSay(char, "The parrot would probably\nlike this, but there's no\npoint in giving it away.");
   }
}
function setGotParrot()
{
   parrot.startFollow();
   char2.interaction = "phrase";
   char2.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
      parrot.followChar = char2;
   };
   char2.talkyText = "Ye've done good...\ntake this scrap of paper\nas a token of me gratitude!";
   char2.sayFunction = function()
   {
      delete this.sayFunction;
      char2.talkyText = "Ye've done good.";
      _root.takeClick._visible = false;
      char.avatar.completeEvent(mapEventName);
      if(!char.avatar.checkItem(MAP_NUM))
      {
         char.avatar.getItem(MAP_NUM);
      }
      _root.pickedItem = MAP_NUM;
      _root.popup("getcard.swf");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 15162414, "open", "skullNavigator", "astroPrincess", 1, "skullMerchant3", "skullMerchant3", "skullNavigator", 1, "bag", 1, "skullSam");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15764267, "squint", "yogosBucks", "beardHippie", "eyePatch", "skullSam", "skullSam", "skullSam", 1, 1, "fisherman3", "skullSam");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   loadTrade();
}
baseGround = 1230;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Parrot Port";
roomNo = 303;
hasItems = false;
portID = 0;
MAP_NUM = 186;
CRACKER_NUM = 185;
mapEventName = "trade_gotPiece4";
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
