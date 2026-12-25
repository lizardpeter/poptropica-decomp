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
   _root.checkNPCFriend(char9);
   setStart();
   setTelescope();
   if(char.avatar.checkEvent("trade_usedFeed"))
   {
      setGaveFeed();
   }
   if(char.avatar.checkEvent("trade_usedMirror"))
   {
      setRescued();
   }
   else if(_global.TradeGame.player.hasCrew(0))
   {
      char.avatar.completeEvent("trade_usedMirror");
      setRescued();
   }
   else
   {
      tradeClip.btnStats._visible = false;
      shipLoader._visible = false;
      delete shipLoader.onEnterFrame;
      for(var _loc4_ in this)
      {
         if(this[_loc4_]._name.substr(0, 7) == "shipHit")
         {
            this[_loc4_].id = null;
            this[_loc4_]._visible = false;
         }
      }
   }
   if(char.avatar.checkItem(MEDALLION_NUM))
   {
      setWin();
   }
   if(char.avatar.checkItem(DOUBLOON_NUM) || char.avatar.checkEvent("trade_usedCoin"))
   {
      doubloon._visible = false;
      doubloon.id = null;
   }
}
function setTelescope()
{
   telescope.onRollOver = _root.useArrow;
   telescope.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   telescope.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("Trade/telescope.swf", true, true);
   };
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "I can't even afford feed\nfor my chickens anymore!\nHow can we survive?";
   char2.interaction = "chat";
   char2.q1 = "What's going on here?";
   char2.a1 = "This used to be a proud\nplace, but it was sacked\nby Captain Crawfish!";
   char2.q2 = "Who is Captain Crawfish?";
   char2.a2 = "Why, the most vile pirate\nwho ever roamed the seas!";
   char2.q3 = "Do you think Captain\nCrawfish will come back?";
   char2.a3 = "If we ever get\nanything he wants\nto steal, he will!";
   char3.interaction = "phrase";
   char3.talkyText = "If only we still had\nour treasure map...\nthen we'd have hope!";
   char4.interaction = "phrase";
   char4.talkyText = "If only someone could\nrid our waters of\nCaptain Crawfish!";
   char5.interaction = "phrase";
   char5.talkyText = "When I grow up, I'm going\nto take to the high seas\nand sink Captain Crawfish!";
   char6.interaction = "phrase";
   char6.talkyText = "If only we had a way to\nsignal the other ships! How\nI long to take to the seas!";
   char7._visible = false;
   char8._visible = false;
}
function setRescued()
{
   char7._visible = true;
   char8._visible = true;
   char7.interaction = "phrase";
   char7.talkyText = "I have found my way to my wife\nand home, thanks to you!";
   char7.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   char7.sayFunction = function()
   {
      _root.manualSay(char7, "I tried to make a living as a\nmerchant but was robbed by pirates,\nshipwrecked, and stranded!");
      this.sayFunction = function()
      {
         _root.manualSay(char7, "I offer you what's left of\nmy ship and wish you better\nluck than I have had!");
         this.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            tradeClip.btnStats._visible = true;
            tradeClip.btnStats._xscale = tradeClip.btnStats._yscale = 0;
            createEmptyMovieClip("btnMover", getNextHighestDepth());
            btnMover.onEnterFrame = function()
            {
               if(tradeClip.btnStats._xscale < 99)
               {
                  tradeClip.btnStats._xscale = tradeClip.btnStats._yscale += (100 - tradeClip.btnStats._xscale) / 4;
               }
               else
               {
                  delete this.onEnterFrame;
                  tradeClip.btnStats._xscale = tradeClip.btnStats._yscale = 100;
                  tradeClip.showHelp();
               }
            };
         };
      };
   };
   char8.interaction = "phrase";
   char8.talkyText = "Thank you for bringing\nmy husband home!";
   char5._visible = false;
   delete char5.onEnterFrame;
   char6._visible = false;
   delete char6.onEnterFrame;
   char4.interaction = "phrase";
   char4.talkyText = "I never thought we'd see a\nship in this port again!";
   if(char.avatar.FunBrain_so.data.usingMirror)
   {
      char.avatar.FunBrain_so.data.usingMirror = false;
      tradeClip.btnStats._visible = false;
      _root.takeClick._visible = true;
      panChar = char7;
      init2 = function()
      {
         char7._x = 1340;
         panChar = char7;
         wait = 0;
         onEnterFrame = function()
         {
            wait++;
            if(wait == 90)
            {
               panChar = char;
            }
            if(wait > 110)
            {
               delete onEnterFrame;
               char7.onPress();
            }
         };
      };
   }
}
function useFeed()
{
   if(char._x > 2800 && char._x < 3900)
   {
      _root.takeClick._visible = true;
      char1.interaction = "statement";
      char.talkyText = "Here, take this to\nfeed your chickens.";
      char1.onPress();
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = FEED_NUM;
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            delete this.giveFunction;
            _root.manualSay(char1, "Thank you! I have\nnothing to give in\nreturn but this chicken.");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               setGaveFeed();
               _root.takeClick._visible = false;
               char.avatar.getItem(CHICKEN_NUM);
               _root.pickedItem = CHICKEN_NUM;
               _root.popup("getcard.swf");
               char.avatar.deleteItem(FEED_NUM);
               char.avatar.completeEvent("trade_usedFeed");
            };
         };
      };
   }
   else
   {
      _root.manualSay(char, "There's no reason to\nuse the feed right here.");
   }
}
function setGaveFeed()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you, kind stranger!";
}
function useMirror()
{
   if(char.avatar.checkEvent("trade_usedMirror"))
   {
      _root.manualSay(char, "I've already used the mirror.");
   }
   else if(char._y < 750)
   {
      telescope.onRelease();
   }
   else
   {
      _root.manualSay(char, "I could use this mirror to\nsignal a ship, but I'll need\nto find a higher place.");
   }
}
function getRaft()
{
   _root.takeClick._visible = true;
   char.avatar.completeEvent("trade_usedMirror");
   char.avatar.FunBrain_so.data.usingMirror = true;
   _global.TradeGame.addCrew(0, true);
   _global.TradeGame.addCrew(1);
   createEmptyMovieClip("getRaftWait", getNextHighestDepth());
   getRaftWait.wait = 0;
   getRaftWait.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 150)
      {
         delete this.onEnterFrame;
         char.loadScene("TradeMain", 1900, 1500);
      }
   };
}
function setWin()
{
   char2.interaction = "phrase";
   char2.talkyText = "You've saved us\nfrom Captain Crawfish!";
   char3.interaction = "phrase";
   char3.talkyText = "With the treasure you brought\nwe can rebuild our port!";
   char4.interaction = "phrase";
   char4.talkyText = "You're a hero to us all!";
   char7.interaction = "phrase";
   char7.talkyText = "The seas are safe again,\nand it's all thanks to you!";
   delete char7.targetFunction;
   delete char7.sayFunction;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16703704, 4470824, "squint", "fisherman", "skullMainFarmer1", 1, "skullMainFarmer1", "skullMainFarmer2", "skullMainServant", 1, 1, 1, "sponsorAstro2");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 9531728, 4470824, "squint", 19, "scuffMarks", 1, "skullMainHayLady", "skullMainHayLady", "skullMainHayLady", "hayPack", 1, "skullMainHayLady", 1);
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 1, null, 16639670, 10066329, "squint", "astroKing", "skullMainOldMan", "franklin", "skullMainOldMan", "skullMainOldMan", "skullMainOldMan", 1, 1, 1, "astroPes1");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 5257770, "casual", 14, 1, 1, "skullMainGuard1", "skullMainGuard1", "skullMainGuard1", 1, "skullMainGuard1", "skullMainGuard1", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "open", "fisherman", 1, 1, "skullMainBoy", "skullMainBoy", "astroManure", 1, 1, 1, "FLpirate3");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 16777215, "casual", "fisherman3", "fisherman2", 1, "fisherman3", "fisherman3", "astroManure", 1, 1, "fisherman3", "astroCurrator");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", 5, "shadow2", 1, "skullMainMerchant", "skullMainMerch", "skullMainMerch", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char7._xscale *= -1;
   char8.createNPC(0, 0, 0, 0, "specific", 0, null, 16441545, 16362007, "open", "curator", "astroPrincess", "skullMainSadLady", 1, "skullMainSadLady", "skullMainGirl", 1, 1, "skullMainOldLady", 1);
   char8.avatar.nextFrame();
   _root.blankNPC(char9);
   loadTrade();
}
baseGround = 1700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 300;
hasItems = false;
portID = 5;
FEED_NUM = 181;
CHICKEN_NUM = 180;
DOUBLOON_NUM = 182;
MEDALLION_NUM = 1013;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
