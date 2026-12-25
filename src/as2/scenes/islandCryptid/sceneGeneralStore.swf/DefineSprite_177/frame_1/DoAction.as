function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function init()
{
   setStart();
   setPrices();
}
function init2()
{
}
function useMoney()
{
   char1.onPress();
   char1.interaction = "chat";
   char1.q1 = "I'd like to buy\na model lighthouse.";
   char1.a1 = "I'm afraid five\ndollars isn't enough.";
   char1.q2 = "Ok, I'd like to\nbuy a rake, please.";
   char1.a2 = "With only five dollars?\nI don't think so.";
   char1.q3 = "Fine, I'll take\na sports drink.";
   char1.a3 = "A wise choice.";
   char1.askFunction3 = function()
   {
      delete this.askFunction3;
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      delete this.chatFunction3;
      _root.pickedItem = moneyNum;
      char.avatar.deleteItem(moneyNum);
      char.avatar.completeEvent("cryptid_usedMoney");
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char1.giveFunction = function()
      {
         _root.pickedItem = drinkNum;
         char.avatar.getItem(drinkNum);
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            setStart();
            _root.takeClick._visible = false;
         };
      };
   };
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Hello.";
   char1.a2 = "How can I help you?";
   char1.q3 = "Can I buy something?";
   char1.a3 = "Only if you've got cash.";
}
function setPrices()
{
   priceTextNum = 0;
   priceTextArray = ["Wow! Everything here\nis way overpriced.", "Sheesh! This stuff\nis too expensive!", "I can't believe how high the\nprices are at this store.", "Too pricey!", "You've got to\nbe kidding me."];
   for(i = 1; i <= 9; i++)
   {
      price = this["price" + i];
      price.onRollOver = _root.useArrow;
      if(i == 1)
      {
         price.onRelease = function()
         {
            _root.manualSay(char, "These sports drinks are\nprobably the cheapest thing\nin the entire store.");
         };
      }
      else
      {
         price.onRelease = sayPrice;
      }
   }
}
function sayPrice()
{
   priceText = priceTextArray[priceTextNum];
   priceTextNum++;
   if(priceTextNum >= priceTextArray.length)
   {
      priceTextNum = 0;
   }
   _root.manualSay(char, priceText);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16639670, 0, "squint", "sponsorEC2", 1, "sponsorMargo", "sponsor_KK_Bully02", "sponsorCityBoy", "skullMainOldMan", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 562;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "General Store";
roomNo = 361;
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
_root.makeBackground();
_root.loadSceneChars(1);
