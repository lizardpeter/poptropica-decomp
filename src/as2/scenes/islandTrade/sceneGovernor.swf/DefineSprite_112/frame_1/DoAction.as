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
   savedClose = _root.popupClose.btnClose.onRelease;
   setStart();
   if(char.avatar.checkEvent("trade_usedCandle"))
   {
      changeCandle();
   }
   if(char.avatar.checkEvent("trade_gotTreasure"))
   {
      char1._visible = false;
      char2._visible = false;
   }
   else if(char.avatar.checkEvent("trade_beatCrawfish"))
   {
      setBeatCrawfish();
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
   char1.interaction = "phrase";
   char1.talkyText = "I've come across an important\ndocument, but large portions of\nthe text are strangely absent.";
   char1.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   char1.sayFunction = showParchment1;
   char1.q1 = "What's on the parchment?";
   char1.a1 = "I think there are\nclues to the whereabouts\nof the treasure map!";
   char1.q2 = "What's this about treasure?";
   char1.a2 = "Our town is in possession of a\ngreat treasure, but the only\nperson who knows where\nit is buried is long gone!";
   char1.q3 = "Where do you\nthink it is?";
   char1.a3 = "This parchment might have\nthe answer, but parts of\nthe text seem to be missing!";
   char2.interaction = "phrase";
   char2.talkyText = "I serve the governor.";
}
function useCandle()
{
   _root.takeClick._visible = true;
   char1.interaction = "statement";
   char.talkyText = "I have an idea. Let's try\nlooking at the parchment\nunder this blue light.";
   char1.onPress();
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = CANDLE_NUM;
      _root.giveTarget = char;
      _root.popup("givecard.swf");
      char.giveFunction = function()
      {
         delete this.giveFunction;
         char.avatar.completeEvent("trade_usedCandle");
         char.avatar.deleteItem(CANDLE_NUM);
         changeCandle();
         char1.onPress();
      };
   };
}
function changeCandle()
{
   candle.nextFrame();
   flicker.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "Amazing! The hidden\nink is visible under\nthe blue light!";
   char1.sayFunction = showParchment2;
}
function showParchment1()
{
   _root.popup("Trade/parchment.swf", true, true);
   _root.popupClose.btnClose.onRelease = function()
   {
      delete char1.sayFunction;
      _root.takeClick._visible = false;
      char1.interaction = "chat";
      char1.onPress();
      _root.popupClose.btnClose.onRelease = savedClose;
      savedClose();
   };
}
function showParchment2()
{
   _root.popup("Trade/parchment.swf", true, true);
   _root.popupClose.btnClose.onRelease = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char1, "You may find the pieces of the\nmap, but with Captain Crawfish\ntrolling the seas, it's not\nsafe to find the treasure.");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "Find the map pieces and chase\nCaptain Crawfish from our waters,\nthen I will give you the final\nkey to uncover the treasure.");
         char1.sayFunction = function()
         {
            this.sayFunction = showParchment2;
            _root.takeClick._visible = false;
            _root.manualSay(char2, "Make haste and find\nthe map, then return\nit to the governor!");
         };
      };
      _root.popupClose.btnClose.onRelease = savedClose;
      savedClose();
   };
}
function setBeatCrawfish()
{
   delete char1.sayFunction;
   delete char1.targetFunction;
   if(char.avatar.checkEvent("trade_gotPieces"))
   {
      setShovel();
   }
   else
   {
      char1.talkyText = "You've defeated Captain Crawfish!\nNow, find all the map pieces and\nI will give you the final key!";
   }
}
function setShovel()
{
   if(!char.avatar.checkItem(SHOVEL_NUM))
   {
      char1.talkyText = "You've defeated Captain Crawfish\nand we owe you our gratitude!\nNow, take this map and special\nshovel to unbury the treasure!";
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
         delete this.targetFunction;
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.pickedItem = TREASUREMAP_NUM;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            _root.pickedItem = SHOVEL_NUM;
            _root.popup("getcard.swf");
         };
         char.avatar.getItem(TREASUREMAP_NUM);
         char.avatar.getItem(SHOVEL_NUM);
      };
   }
   else
   {
      char1.talkyText = "You've defeated Captain Crawfish\nand we owe you our gratitude!\nNow go and recover the treasure!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 10066329, "squint", "shadyCop", "wrinkles", 1, "skullMainGov", "skullMainGov", "skullMainGov", 1, "scroll", 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5257770, "squint", 14, "shadow2", 1, "skullMainServant", "skullMainServant", "skullMainServant", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   loadTrade();
}
baseGround = 515;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Governors House";
roomNo = 300;
hasItems = false;
CANDLE_NUM = 190;
SHOVEL_NUM = 189;
TREASUREMAP_NUM = 187;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
