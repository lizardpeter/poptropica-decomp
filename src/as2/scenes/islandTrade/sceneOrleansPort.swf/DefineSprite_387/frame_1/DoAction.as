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
   fg.swapDepths(getNextHighestDepth());
   setStart();
   if(char.avatar.checkEvent("trade_completedLift"))
   {
      completeLift();
   }
   if(char.avatar.checkEvent(map.eventName))
   {
      gotMap = true;
   }
   setFerns();
   setWedge();
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "It's been a long\nday of work!";
   makeTrader(char2);
   char2.q1 = "Who are you?";
   char2.a1 = "I'm a merchant.";
   char2.q2 = "What do you trade?";
   char2.a2 = "Grain, Spice, and Medicine.";
   char2.q3 = "I'd like to trade.";
   char2.a3 = "Ok.";
   char3.interaction = "phrase";
   char3.talkyText = "We used to write stories about\nCaptain Crawfish, but he\ndestroyed our printing press!";
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      this.interaction = "chat";
      this.onPress();
   };
   char3.q1 = "Why did he destroy\nthe printing press?";
   char3.a1 = "We told people there was\na way to defeat him!";
   char3.q2 = "How can Captain\nCrawfish be defeated?";
   char3.a2 = "You need a really big boat!";
   char3.q3 = "What kind of boat?";
   char3.a3 = "A warship! But no one can\nafford one of those.";
   char4.interaction = "phrase";
   char4.talkyText = "Good day. I wish you much\nsuccess and good fortune!";
   char5.interaction = "phrase";
   char5.talkyText = "I heard the map piece be hidden\nat 312 Hanging Fern Way.\nBut there's no such street here!";
   char6.interaction = "phrase";
   char6.talkyText = "Arr! I hear the treasure map\nbe hidin' in a plant bed.\nBut I've searched through\nevery flower pot here!";
   char7.interaction = "phrase";
   char7.talkyText = "Arr... mind yer manners and\nfind yer own flower pot!";
   char7.action("duck");
   char7.sayFunction = function()
   {
      this.action("duck");
   };
   char8.interaction = "phrase";
   char8.talkyText = "Behave yourself.\nWe won't stand for\nany jiggery pokery!";
}
function completeLift()
{
   lift._y = liftBottom;
   liftHit._y = liftBottom;
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for your help on\nthis hot day. Speak to my\nwife, and she can give you\na clue that will help you!";
   char4.interaction = "phrase";
   char4.talkyText = "312 is not an address,\nit's a sequence!";
}
function setWedge()
{
   wedge.tr = 20;
   wedge.onRollOver = _root.useArrow;
   wedge.onRelease = function()
   {
      char.clickClipTarget(wedgeTarget);
   };
   wedgeTarget.targetFunction = function()
   {
      char._xscale = -char.charScale;
      char.action("pointitem");
      if(wedge.tr == 0)
      {
         wedge.opened = false;
         wedge.tr = 20;
      }
      else
      {
         wedge.opened = true;
         wedge.tr = 0;
      }
      wedge.wait = 0;
      wedge.onEnterFrame = moveWedge;
   };
   lift.setMask(liftMask);
   lift.onEnterFrame = moveLift;
}
function moveLift()
{
   if(wedge.opened && char.currentHit == liftHit)
   {
      if(this._y > liftBottom)
      {
         delete this.onEnterFrame;
         char.avatar.completeEvent("trade_completedLift");
         completeLift();
         char1.onPress();
      }
      this._y = liftHit._y += 2;
   }
}
function moveWedge()
{
   this.wait++;
   if(this.wait > 10)
   {
      this.dr = this.tr - this._rotation;
      this._rotation += this.dr / 2;
      if(Math.abs(this.dr) < 1)
      {
         this._rotation = this.tr;
         delete this.onEnterFrame;
      }
   }
}
function setFerns()
{
   if(char.avatar.checkItem(999))
   {
      gotMap = true;
   }
   seq = [];
   correctSeq = [3, 1, 2];
   for(i = 1; i <= 3; i++)
   {
      fern = this["fern" + i];
      fern.vr = 0;
      fern.wait = 0;
      fern.num = i;
      fern.fldNum.text = i;
      fern.onEnterFrame = moveFern;
   }
}
function moveFern()
{
   this.ar = -this._rotation / 20;
   this.vr += this.ar;
   this.vr *= 0.9;
   this._rotation += this.vr;
   this.wait++;
   if(this.wait > 30 && this.hit.hitTest(char.avatar.hit))
   {
      this.wait = 0;
      if(char._x < this._x)
      {
         this.vr -= 6;
      }
      else
      {
         this.vr += 6;
      }
      if(!gotMap)
      {
         addSeq(this.num);
      }
   }
}
function addSeq(num)
{
   seq.push(num);
   if(seq.length >= 3)
   {
      checkSeq = seq.slice(-3);
      if(arrayCompare(checkSeq, correctSeq))
      {
         dropMap();
      }
   }
}
function dropMap()
{
   _root.takeClick._visible = true;
   gotMap = true;
   map.bx = map._x;
   map._visible = true;
   map.vy = 0;
   map.t = 0;
   map.onEnterFrame = moveMap;
}
function moveMap()
{
   this.vy += 1;
   this.vy *= 0.7;
   this.t += 0.2;
   this._x = this.bx + 10 * Math.sin(this.t);
   this._rotation = -10 * Math.sin(this.t);
   this._y += this.vy;
   if(this._y > sidewalk._y)
   {
      _root.takeClick._visible = false;
      this.onEnterFrame = function()
      {
         if(this.hit.hitTest(char.hit))
         {
            this._visible = false;
            delete this.onEnterFrame;
            char.avatar.completeEvent(this.eventName);
            if(!char.avatar.checkItem(this.item))
            {
               char.avatar.getItem(this.item);
            }
            _root.pickedItem = this.item;
            _root.popup("getcard.swf");
         }
      };
   }
}
function arrayCompare(array1, array2)
{
   count = 0;
   for(i = 0; i < array2.length; i++)
   {
      if(array1[i] == array2[i])
      {
         count++;
      }
   }
   if(count >= 3)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15764267, "open", "pPharaoh", 1, 1, "skullMerchant1", "skullMerchant1", "skullMainMerch", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 13806194, 4470824, "open", 18, "astroPrincess", 1, "skullMerchant2", "skullMerchant2", "skullNavigator", 1, "bag", 1, "skullSam");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 4470824, "squint", 14, "wrinkles", "franklin", "skullInk", "skullInk", "skullInk", 1, "quill", 1, 1);
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 13421772, "squint", "aphrodite", "skullElegantLady", 1, "skullElegantLady", "skullElegantLady", "skullElegantLady", 1, 1, "skullElegantLady", 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", "shadyCop", "skullPirate1", 1, "skullPirate1", "skullPirate1", "SS", 1, "pirateSword2", 1, "skullPirate1");
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 1, null, 16441545, 16362007, "squint", "skullPirate2", "skullPirate8", "eyePatch", "skullPirate2", "skullPirate2", "skullPirate2", 1, "pirateSword2", "skullPirate2", "skullPirate2");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 9531728, 4470824, "squint", "skullPirate3", 1, 1, "skullPirate3", "skullPirate3", "skullPirate3", 1, 1, "skullPirate3", "skullPirate3");
   char7.avatar.nextFrame();
   char8.createNPC(50, 50, 0, 0, "specific", 1, null, 16639670, 16777215, "casual", "fisherman", 1, 1, "skullMainGuard1", "skullOrleansGuard", "skullOrleansGuard", 1, "skullMainGuard1", "skullMainGuard1", 1);
   char8.avatar.nextFrame();
   loadTrade();
}
baseGround = 1550;
gravity = 1.5;
leftLimit = -sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = -sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bouffant Bay Port";
roomNo = 301;
hasItems = false;
portID = 2;
MAP_NUM = 186;
liftBottom = 1294;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
