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
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   setKiteHolder();
   setHedge();
   if(char.avatar.checkEvent("cryptid_usedDrink"))
   {
      setUsedDrink();
   }
   else
   {
      setStart();
   }
   if(char.avatar.checkItem(moneyNum) || char.avatar.checkEvent("cryptid_usedMoney"))
   {
      money._visible = false;
   }
   else
   {
      setMoney();
   }
   if(char.avatar.checkItem(medallionNum))
   {
      setWonIsland();
   }
}
function init2()
{
}
function setMoney()
{
   money.id = "hit";
   money.item = moneyNum;
   money.funcName = "itemHit";
   money.t = 0;
   money.tSpeed = 0.4;
   money.onEnterFrame = function()
   {
      this.t += this.tSpeed;
      if(Math.random() < 0.1)
      {
         this.tSpeed = Math.random() * 0.4 + 0.4;
      }
      this._rotation = 3 * Math.sin(this.t);
   };
}
function useDrink()
{
   if(Math.abs(char._x - char1._x) < 350)
   {
      _root.takeClick._visible = true;
      char1.onPress();
      char1.interaction = "statement";
      char.talkyText = "You look thirsty.\nHave a sports drink.";
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = drinkNum;
         char.avatar.deleteItem(drinkNum);
         char.avatar.completeEvent("cryptid_usedDrink");
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            _root.manualSay(char1, "Thanks. Say, would you mind\nholding these shears while\nI take a break?");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               char1.avatar.item._visible = false;
               _root.pickedItem = shearsNum;
               char.avatar.getItem(shearsNum);
               _root.popup("getcard.swf");
               getFunction = function()
               {
                  delete getFunction;
                  delete char1.onPress;
                  delete char1.onRollOver;
                  char1.Static = true;
                  char1.clickTarget(-100);
                  _root.takeClick._visible = false;
               };
            };
         };
      };
   }
   else
   {
      _root.manualSay(char, "This is not a good place\nto use the sports drink.");
   }
}
function setUsedDrink()
{
   setStart();
   char1._visible = false;
   char3.talkyText = "The internet is exploding with\nstories about Gretchen Grimlock!";
   char4.talkyText = "Grimlock is taking down\ncryptid hunters one by one!";
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "I'm so thirsty. It's hotter\nthan the Jersey Devil's\nbreath out here!";
   char2.interaction = "chat";
   char2.q1 = "";
   char2.q2 = "Excuse me, can you tell\nme where I can find the\nHarold Mews mansion?";
   char2.a2 = "I certainly will not.\nThe gates are here to keep\nout riffraff like you!";
   char2.q3 = "When was the last time\nyou saw Harold Mews?";
   char2.a3 = "You are disturbing my precious\npoodle on her walkie-walkies.\nPlease stop or I'll have to\ncall the authorities!";
   char3.interaction = "phrase";
   char3.talkyText = "I heard Gretchen Grimlock\nis going after the reward.";
   char4.interaction = "phrase";
   char4.talkyText = "Stay away from Grimlock\nif you see her. She's\nnothing but trouble!";
   char5.targetFunction = function()
   {
      _root.manualSay(char5, "grrrrrrrrr");
      char5.avatar.mouthFrame = "pPirateGuy1";
      char5.avatar.head.mouth.gotoAndStop("pPirateGuy1");
      char5.avatar.meanEyes();
   };
}
function setWonIsland()
{
   char3.talkyText = "I can't believe you\nactually met Bigfoot!";
   char4.talkyText = "Did you get Bigfoot's autograph?";
}
function finishTrimming()
{
   _root.takeClick._visible = true;
   panChar = char2;
   char2._xscale = -char2.charScale;
   char2.avatar.meanEyes();
   char2.interaction = "phrase";
   char2.talkyText = "My Fijian hedges - ruined! You'll\nbe hearing from my attorney!";
   _root.manualSay(char2, char2.talkyText);
   char2.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = char;
      _root.manualSay(char, "Uh oh. Maybe I could put\nthe shears to better\nuse somewhere else.");
      _root.takeClick._visible = false;
   };
}
function setHedge()
{
   hedgeTarget.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "Perhaps I'll try a little\ncreative hedge sculpture\nwhile I'm here.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.pointer.gotoAndStop("target");
         _root.popup("Cryptid/trimHedge.swf", true, true);
      };
   };
}
function useShears()
{
   char.clickClipTarget(hedgeTarget);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 15382937, 10853239, "casual", "gardener", "gardener", 1, "gardener", "gardener", "gardener", 1, "gardener", 1, "gardener");
   char1.avatar.nextFrame();
   char2.createNPC(50, 50, 0, 0, "specific", 0, "undefined", 16703704, 15724007, "casual", "snootyLady", "snootyLady", "snootyLady", "snootyLady", "snootyLady", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 5257770, "squint", "fortuneHunter2", "sponsor_SelenaG", "fortuneHunter1", 1, "fortuneHunter1", "frankenstein", "fortuneHunter1", 1, 1, "PuertoRicanFarmer");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806198, 0, "squint", "pMagic1", "shadow2", "fortuneHunter2", 1, "fortuneHunter2", "pVampire_girl01", "fortuneHunter2", 1, "fortuneHunter2", "balloonPilate02");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 0, "null", 13421772, 16106580, "squint", "sponsorBarbieGGdog1", "snootyDog", "sponsorBarbieGGdog1", "bald", "sponsorBarbieGGdog2", 1, "sponsorBarbleGGdog2", 1, "snootyDog", 1);
   char5.avatar.nextFrame();
   char5._xscale = char5._yscale = char5.charScale = 75;
   char5.interaction = "none";
   _root.nextFrame();
}
baseGround = 920;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Gated Mansions";
roomNo = 363;
hasItems = false;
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
grabbingHedgeBitmap = true;
_root.popup("Cryptid/trimHedge.swf");
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char5.loadMovie("creature.swf");
createEmptyMovieClip("char5Loaader", getNextHighestDepth());
char5Loaader.onEnterFrame = function()
{
   if(char5.loadingFinished)
   {
      delete this.onEnterFrame;
      _root.loadSceneChars(4);
   }
};
