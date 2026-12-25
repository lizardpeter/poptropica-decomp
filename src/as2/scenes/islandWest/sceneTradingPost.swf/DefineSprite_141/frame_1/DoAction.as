function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   setLamps();
   setStart();
   if(char.avatar.checkItem(oilNum) || char.avatar.checkItem(panNum) || char.avatar.checkItem(saddleNum))
   {
      setTrade();
   }
}
function init2()
{
}
function setTrade()
{
   oil._visible = true;
   pan._visible = true;
   if(char.avatar.checkItem(saddleNum))
   {
      char1.q3 = "What will you trade\nfor this saddle?";
      char1.a3 = "For that old saddle? I'd give you\neither this oil can or this\ngold pan, but that's it!";
      setTradeOptions(saddleNum, oilNum, "I'll take the oil can.", "Sure.", panNum, "I'll take the gold pan.", "Good trade.");
   }
   else if(char.avatar.checkItem(oilNum))
   {
      oil._visible = false;
      char1.q3 = "Can I trade back\nthe oil can?";
      char1.a3 = "Sure, I'll take back the oil\ncan, but only in exchange\nfor this rusty gold pan.";
      setTradeOptions(oilNum, panNum, "I'll take the gold pan.", "Good trade.", saddleNum, "I'll take the old saddle.", "Well, okay.");
   }
   else if(char.avatar.checkItem(panNum))
   {
      pan._visible = false;
      char1.q3 = "I'd like to trade\nback the gold pan.";
      char1.a3 = "You want to return this pan\nalready? Okay, but I can't\ngive you anything more\nvaluable than this oil can.";
      setTradeOptions(panNum, oilNum, "I'll take the oil can.", "Sure.", saddleNum, "I'll take the old saddle.", "Well, okay.");
   }
}
function setTradeOptions(giveItem, item1, q1, a1, item2, q2, a2)
{
   char1.askFunction3 = function()
   {
      delete char1.askFunction3;
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      _root.takeClick._visible = false;
      char1.onPress();
      char1.q1 = "";
      char1.q2 = q1;
      char1.a2 = a1;
      char1.q3 = q2;
      char1.a3 = a2;
      char1.chatFunction2 = function()
      {
         delete char1.chatFunction2;
         delete char1.chatFunction3;
         char.avatar.deleteItem(giveItem);
         char.avatar.getItem(item1);
         _root.pickedItem = item1;
         _root.popup("getcard.swf");
         setStart();
         setTrade();
      };
      char1.chatFunction3 = function()
      {
         delete char1.chatFunction2;
         delete char1.chatFunction3;
         char.avatar.deleteItem(giveItem);
         char.avatar.getItem(item2);
         _root.pickedItem = item2;
         _root.popup("getcard.swf");
         setStart();
         setTrade();
      };
   };
}
function useTradeItem()
{
   _root.manualSay(char, "If I want to trade,\nI should talk to the\nstore owner.");
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "What do you\nhave for sale?";
   char1.a1 = "Nothing for sale\nhere. All barter.";
   char1.q2 = "Can I trade for\nany of those items?";
   char1.a2 = "If'n you got something\nworth trading, I'd be happy\nto talk. Whattya got?";
   char1.q3 = "Nothing right now.";
   char1.a3 = "Come back when you\ngot something worth a darn.";
}
function gotHat()
{
   char1.a3 = "Come back when you\ngot something worth a darn.";
   delete char1.askFunction3;
   delete char1.chatFunction3;
}
function setLamps()
{
   for(i = 1; i <= 2; i++)
   {
      lamp = this["lamp" + i];
      lamp.v = 0;
      lamp.onEnterFrame = moveLamp;
   }
}
function moveLamp()
{
   this.a = -this._rotation / 20;
   this.v += this.a;
   this.v *= 0.95;
   this._rotation += this.v;
   if(this.hit.hitTest(char.avatar.hit))
   {
      this.v += -char.speed / 10;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16639670, 5382915, "squint", "wwTrader", "shadow2", 1, "wwTrader", "wwTrader", "wwTrader", 1, 1, "wwTrader", "skullCannon");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Trading Post";
roomNo = 400;
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
_root.makeBackground();
_root.loadSceneChars(1);
