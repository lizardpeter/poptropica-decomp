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
function init()
{
   setStart();
   if(char.avatar.checkEvent("trade_usedChicken"))
   {
      chicken._visible = true;
      chicken.init();
      setUsedChicken();
   }
   if(char.avatar.checkItem(DOUBLOON_NUM) || char.avatar.checkEvent("trade_usedCoin"))
   {
      char1.talkyText = "Please use my coin to\nhelp our village, then my\nwish would be granted.";
   }
   if(!char.avatar.checkEvent("trade_usedMirror"))
   {
      tradeClip.btnStats._visible = false;
   }
   else
   {
      char5._visible = false;
   }
   if(char.avatar.checkEvent("trade_gotTreasure"))
   {
      setWin();
   }
   else
   {
      char6._visible = false;
   }
}
function setStart()
{
   gravestone.onRollOver = _root.useArrow;
   gravestone.onRelease = function()
   {
      _root.manualSay(char, "''R.I.P. Governor Ridley''");
   };
   chicken._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "I made a wish, but I should\nhave saved my coin!";
   char2.interaction = "phrase";
   char2.talkyText = "The pests are eating away\nat our crops, and\nI can't feed my family!";
   char3.interaction = "phrase";
   char3.talkyText = "Governor Roland has discovered an\ninteresting document in the mansion...\nyou might want to see it.";
   char4.interaction = "phrase";
   char4.talkyText = "To a passing ship,\na flash of light\nis a welcome sight.";
   char4.avatar.gotoAndPlay("sit");
   char5.interaction = "phrase";
   char5.talkyText = "My husband was a merchant,\nbut he has been gone\nfor over a year now!";
   char5.sayFunction = function()
   {
      delete this.sayFunction;
      char5.interaction = "chat";
      char5.onPress();
   };
   char5.q1 = "Was he lost at sea?";
   char5.a1 = "He left and never returned...\nI fear for his safety.";
   char5.q2 = "Why do you think he\nhasn't come back?";
   char5.a2 = "Our island is so small and the\nocean is so big... I worry that\nhe can't find his way home!";
   char5.q3 = "Is there any\nway to find him?";
   char5.a3 = "If I only I could signal\nhim to bring him home!";
}
function useChicken()
{
   if(char._x > 680 && char._x < 3200)
   {
      _root.takeClick._visible = true;
      _root.hideSay(char2);
      char.clickClipTarget(chicken);
   }
   else
   {
      _root.manualSay(char, "What would I do\nwith a chicken here?");
   }
   chicken.targetFunction = function()
   {
      char._xscale = char.charScale;
      char.action("place");
   };
   placeFunction = function()
   {
      chicken._visible = true;
      chicken.init();
      chicken._x = chicken.bx;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 90)
         {
            delete onEnterFrame;
            getCandle();
         }
      };
   };
}
function getCandle()
{
   char2.talkyText = "How can I ever repay you?\nPlease take this special\ncandle. It's not much, but\nperhaps it can help you.";
   char2.onPress();
   char2.sayFunction = function()
   {
      delete this.sayFunction;
      setUsedChicken();
      _root.takeClick._visible = false;
      char.avatar.getItem(CANDLE_NUM);
      _root.pickedItem = CANDLE_NUM;
      _root.popup("getcard.swf");
      char.avatar.deleteItem(CHICKEN_NUM);
      char.avatar.completeEvent("trade_usedChicken");
   };
}
function setUsedChicken()
{
   char2.interaction = "phrase";
   char2.talkyText = "Thank you for helping\nwith our crops!";
}
function useMirror()
{
   if(char.avatar.checkEvent("trade_usedMirror"))
   {
      _root.manualSay(char, "I've already used the mirror.");
   }
   else if(char._x > 3600)
   {
      _root.manualSay(char, "If I want to signal a\nship, the fort tower would\nbe a better place.");
   }
   else
   {
      _root.manualSay(char, "There's no point in\nusing the mirror here.");
   }
}
function setWin()
{
   bgVector.nextFrame();
   _root.makeBackground();
   char1.interaction = "phrase";
   char1.talkyText = "You've saved our island\nand made my wish come true!";
   char3.interaction = "phrase";
   char3.talkyText = "Thank you for helping\nour island!";
   char4.interaction = "phrase";
   char4.talkyText = "Well done!";
   char6.interaction = "phrase";
   char6.talkyText = "Thank you for returning our island's\ntreasure and ridding the seas of\nCaptain Crawfish forever!";
   if(!char.avatar.checkItem(MEDALLION_NUM))
   {
      _root.takeClick._visible = true;
      char._x = 3650;
      char._y = char.ground = 920;
      init2 = function()
      {
         char6.onPress();
      };
      char6.sayFunction = function()
      {
         _root.manualSay(char6, "Now Fort Ridley can return\nto its former glory!");
         char6.sayFunction = function()
         {
            _root.manualSay(char6, "Please take this medallion\nas a token of our gratitude.");
            char6.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               char.avatar.getItem(MEDALLION_NUM);
               _root.pickedItem = MEDALLION_NUM;
               _root.popup("congrats.swf");
            };
         };
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 9531728, 4470824, "open", 19, 1, "skullMainGirl", 1, "skullMainGirl", "astroVill2", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 7489066, "squint", "fisherman", "skullMainFarmer2", "skullMainFarmer2", 1, "skullMainFarmer2", "skullMainServant", 1, "colonialRake", "skullMainFarmer2", "astroManure");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 16639670, 4470824, "squint", "curator", "scuffMarks", "skullMainLadyFarm", "skullMainHayLady", "skullMainFarmLady", "skullMainFarmLady", 1, "basket", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, null, 16506827, 7829367, "open", "greekWiseGuy", "wrinkles", "franklin", "skullMainOldLady", "skullMainOldLady", "skullMainServant", 1, 1, "skullMainOldLady", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, null, 16441545, 16362007, "open", "astroPrincess", "astroPrincess", "skullMainSadLady", 1, "skullMainSadLady", "skullMainGirl", 1, 1, "skullMainOldLady", 1);
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 10066329, "squint", "shadyCop", "wrinkles", 1, "skullMainGov", "skullMainGov", "skullMainGov", 1, "cane", 1, 1);
   char6.avatar.nextFrame();
   loadTrade();
}
baseGround = 1850;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fort Ridley Right";
roomNo = 300;
hasItems = false;
CHICKEN_NUM = 180;
CANDLE_NUM = 190;
DOUBLOON_NUM = 182;
MEDALLION_NUM = 1013;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
