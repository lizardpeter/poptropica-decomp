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
   setStart();
   if(char.avatar.checkItem(MALLET_NUM))
   {
      mallet.id = null;
      mallet._visible = false;
   }
   setDragon();
   if(char.avatar.checkEvent(mapEventName))
   {
      setWin();
      fish._visible = false;
   }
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
   char1.a2 = "Grain, Spice, and Medicine.";
   char1.q3 = "I'd like to trade.";
   char1.a3 = "Ok.";
   char2.interaction = "phrase";
   char2.talkyText = "I guess the fish\naren't biting today.";
   char2.onEnterFrame = function()
   {
      this._x = crate._x;
   };
   char2.avatar.gotoAndPlay("sit");
   char2.avatar._y -= 50;
   char2.hit._y -= 50;
   char2.avatar.foot1._rotation = char2.avatar.foot2._rotation = -30;
   char2.charScale = 150;
   aScale = 0.36;
   hookLine.onEnterFrame = function()
   {
      radians = 3.141592653589793 * (char2.avatar.item._rotation + 10) / 180;
      this._x = char2._x + char2.avatar._x + aScale * char2.avatar.item._x - 115 * Math.cos(radians);
      this._y = char2._y + char2.avatar._y + aScale * char2.avatar.item._y - 115 * Math.sin(radians);
   };
   char3.interaction = "phrase";
   char3.talkyText = "I held a piece of a treasure\nmap long ago, but the wind\ncarried it from my hands!";
   char4.interaction = "phrase";
   char4.talkyText = "Give a man a fish and\nhe will eat for a day.\nTeach a man to fish and\nhe will eat for a lifetime!";
   char5.interaction = "phrase";
   char5.talkyText = "There are a lot of fish\nin these waters, but\none of them looks like\nit swallowed something!";
}
function useMallet()
{
   char.clickClipTarget(bell);
   bell.targetFunction = ringBell;
}
function ringBell()
{
   char._xscale = char.charScale;
   if(char.avatar.checkItem(MALLET_NUM))
   {
      _root.takeClick._visible = true;
      char.action("attack");
      char.avatar.loadPart("item", "skullMallet");
      bell.mag = 4;
      bell.t = 0;
      bell.onEnterFrame = function()
      {
         this.t += 2;
         if(this.t > 25)
         {
            fg._x = this.mag * Math.sin(this.t);
            this.mag -= 0.1;
            if(this.mag <= 0)
            {
               delete this.onEnterFrame;
               fg._x = 0;
               char.avatar.loadPart("item", char.avatar.itemFrame);
            }
            if(this.t == 40)
            {
               if(!fish.caught)
               {
                  showFish();
               }
               else
               {
                  _root.takeClick._visible = false;
               }
            }
         }
      };
   }
   else
   {
      _root.manualSay(char, "I'm not going to hit\nthat with my bare hands!");
   }
}
function showFish()
{
   panChar = fish;
   fish.sx = fish._x;
   fish.sy = fish._y;
   fish.vx = 4;
   fish.vy = -22;
   fish.t = 0;
   fish.onEnterFrame = moveFish;
   for(i = 1; i <= 3; i++)
   {
      f = this["fish" + i];
      f.sx = f._x;
      f.sy = f._y;
      f.vx = 4;
      f.vy = -16 - Math.random() * 6;
      f.t = 0;
      f.onEnterFrame = moveFish;
   }
}
function moveFish()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this.t += 0.5;
   this._rotation = this.vy * 4 + 4 * Math.sin(this.t);
   if(this._y > this.sy + 100)
   {
      delete this.onEnterFrame;
      this._x = this.sx;
      this._y = this.sy;
      this._rotation = 0;
      if(this == fish)
      {
         panChar = char;
         _root.takeClick._visible = false;
      }
   }
   if(this == fish && this.hit.hitTest(hookLine.hook))
   {
      char2.action("salute");
      this.vx = 0;
      this.vy = -25;
      this.onEnterFrame = function()
      {
         this._x = hookLine._x - 8;
         this._y = hookLine._y + 260;
         this._rotation += (-90 - this._rotation) / 2;
         this.t += 0.5;
         this._rotation += 4 * Math.sin(this.t);
         if(char2.charState == null)
         {
            char2.charState = "stand";
            char2.avatar.gotoAndPlay("sit");
            panChar = char2;
            setWin();
            _root.manualSay(char2, char2.talkyText);
            char2.sayFunction = function()
            {
               _root.manualSay(char2, "Strange... there's something\nin the fish's mouth. Here,\nyou can take it as a\nreward for your help.");
               char2.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char;
                  _root.takeClick._visible = false;
                  char.avatar.completeEvent(mapEventName);
                  if(!char.avatar.checkItem(MAP_NUM))
                  {
                     char.avatar.getItem(MAP_NUM);
                  }
                  _root.pickedItem = MAP_NUM;
                  _root.popup("getcard.swf");
               };
            };
         }
      };
   }
}
function setWin()
{
   char2.talkyText = "Thanks for showing\nme where to sit.";
   fish.onEnterFrame = function()
   {
      this._x = hookLine._x - 8;
      this._y = hookLine._y + 260;
      this._rotation += (-90 - this._rotation) / 2;
      this.t += 0.5;
      this._rotation += 4 * Math.sin(this.t);
   };
   fish.caught = true;
   char5.interaction = "phrase";
   char5.talkyText = "Looks like you\ncaught that fish!";
}
function setDragon()
{
   mallet.id = null;
   tailHit.id = null;
   switchLine = 1854;
   moveAmt = 1;
   dragon.t = 0;
   dragonHit.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         this._y += moveAmt;
         dragon._y += moveAmt;
         tail._y -= moveAmt;
         tailHit._y -= moveAmt;
         mallet._y -= moveAmt;
         if(mallet._visible && mallet._y < 1868)
         {
            mallet.id = "hit";
         }
         if(this._y > switchLine)
         {
            this.id = null;
            char.currentHit = null;
            char.ground = baseGround;
            if(!this.wasHit)
            {
               this.wasHit = true;
               delete dragon.onRollOver;
               delete dragon.onRelease;
            }
         }
      }
      else
      {
         dragon.t += 0.1;
         dragon._rotation = 2 * Math.sin(dragon.t);
      }
      if(this._y > switchLine)
      {
         this.id = null;
      }
      if(tailHit._y < switchLine)
      {
         tailHit.id = "hit";
      }
   };
   dragon.onRollOver = _root.useArrow;
   dragon.onRelease = function()
   {
      if(char.charState == "stand" || char.charState == "tread")
      {
         _root.manualSay(char, "It looks a little wobbly.");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 16639670, 0, "open", "skullChinaMerch", "astroPrincess", "skullChinaMerch", "skullChinaMerch", "skullChinaMerch", "skullChinaMerch", 1, "bag", 1, "skullChinaMerch");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 10066329, "squint", "scuba", "skullChinaGuy2", 1, "skullChinaGuy2", "skullChinaGuy2", "skullChinaGuy2", 1, "fishing2", 1, "skullChinaGuy1");
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 1, null, 16639670, 16777215, "squint", "fisherman", "skullChinaGuy1", 1, "skullChinaGuy1", "skullChinaGuy1", "skullChinaGuy1", 1, 1, 1, "skullChinaGuy1");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16639670, 0, "squint", "blackWidow", "astroPrincess", 1, "skullChinaWiseLady", "skullChinaWiseWoman", "skullChinaWiseWoman", 1, 1, "skullChinaWiseLady", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, null, 16639670, 0, "squint", "skullPirate5", 1, 1, "skullChinaWorker1", "skullChinaWorker1", "skullOrleansGuard", "hayPack", 1, "skullMainHayLady", 1);
   char5.avatar.nextFrame();
   loadTrade();
}
baseGround = 1930;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Dragon Cove Port";
roomNo = 302;
hasItems = false;
portID = 3;
MALLET_NUM = 184;
MAP_NUM = 186;
mapEventName = "trade_gotPiece5";
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
