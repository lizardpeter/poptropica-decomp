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
            t.a3 = "Ye cannot afford\nto hire me.";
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
function init()
{
   setStart();
   if(char.avatar.checkItem(MIRROR_NUM))
   {
      mirror._visible = false;
   }
   if(char.avatar.checkItem(FEED_NUM) || char.avatar.checkEvent("trade_usedFeed"))
   {
      feed._visible = false;
   }
   if(char.avatar.checkItem(MEDALLION_NUM))
   {
      setWin();
   }
   if(!char.avatar.checkEvent("trade_usedMirror"))
   {
      tradeClip.btnStats._visible = false;
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "Why are most of your\ngoods out of stock?";
   char1.a1 = "Without trade, we\nhave no goods.";
   char1.q2 = "Why isn't there any\ntrade on this island?";
   char1.a2 = "Because Captain Crawfish\nstole everything we had!";
   char1.q3 = "Is there anything\nI can do?";
   char1.a3 = "Find a way to bring\nmerchants back to our port!";
   feed.onRollOver = mirror.onRollOver = _root.useArrow;
   feed.onRelease = mirror.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   feed.targetFunction = function()
   {
      _root.takeClick._visible = true;
      panChar = char1;
      char1._xscale = char1.charScale;
      char._xscale = -char.charScale;
      _root.manualSay(char1, "The feed costs\none Doubloon.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = char;
         _root.takeClick._visible = false;
      };
   };
   mirror.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char1._xscale = -char1.charScale;
      char._xscale = char.charScale;
      _root.manualSay(char1, "That mirror is broken, so\nI guess you can have it.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         mirror._visible = false;
         char.avatar.getItem(MIRROR_NUM);
         _root.pickedItem = MIRROR_NUM;
         _root.popup("getcard.swf");
      };
   };
}
function useDoubloon()
{
   _root.takeClick._visible = true;
   char1.interaction = "statement";
   char.talkyText = "I'd like to buy\nthe feed, please.";
   char1.onPress();
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = DOUBLOON_NUM;
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char1.giveFunction = function()
      {
         delete this.giveFunction;
         char1.interaction = "chat";
         _root.takeClick._visible = false;
         char.avatar.getItem(FEED_NUM);
         _root.pickedItem = FEED_NUM;
         _root.popup("getcard.swf");
         feed._visible = false;
         char.avatar.completeEvent("trade_usedCoin");
         char.avatar.deleteItem(DOUBLOON_NUM);
         getFunction = function()
         {
            getFunction = null;
            _root.manualSay(char1, "Nice doing business with you.");
         };
      };
   };
}
function setWin()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for helping\nus! Soon this store\nwill look like new!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 8084542, 4470824, "squint", 19, 1, 1, "skullMainOldLady", "skullMainClerk", "skullMainClerk", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   loadTrade();
}
baseGround = 498;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Stinky Tims";
roomNo = 300;
hasItems = false;
FEED_NUM = 181;
DOUBLOON_NUM = 182;
MIRROR_NUM = 183;
MEDALLION_NUM = 1013;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
