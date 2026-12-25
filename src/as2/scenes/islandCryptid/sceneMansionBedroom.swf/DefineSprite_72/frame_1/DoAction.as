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
   if(char.avatar.checkItem(kiteNum))
   {
      char.avatar.deleteItem(kiteNum);
   }
   if(char.avatar.checkEvent("cryptid_metMews"))
   {
      char1._visible = false;
      water._visible = false;
   }
   else
   {
      setStart();
   }
   setStuff();
}
function init2()
{
}
function setStuff()
{
   stuff1.onRollOver = stuff2.onRollOver = _root.useArrow;
   stuff1.onRelease = function()
   {
      _root.manualSay(char, "Thank goodness for\nmedical technology!");
   };
   stuff2.onRelease = function()
   {
      _root.manualSay(char, "No, I feel fine now.");
   };
}
function setStart()
{
   savedOnEnterFrame = char.onEnterFrame;
   delete char.onEnterFrame;
   char._xscale = -char.charScale;
   char._x = 180;
   char._y = 445;
   char.avatar._rotation = 85;
   char.avatar.foot1.inner._rotation = -50;
   char.avatar.foot2.inner._rotation = -40;
   savedMouthFrame = char.avatar.mouthFrame;
   char.avatar.mouthFrame = "sponsor_KK_Bully02";
   char.avatar.head.mouth.gotoAndStop(char.avatar.mouthFrame);
   savedBGPress = bg.onPress;
   bg.onPress = function()
   {
      _root.manualSay(char, "I feel too dehydrated\nto get up.");
   };
   water.onRollOver = _root.useArrow;
   water.onRelease = function()
   {
      drinkWater();
   };
   _root.takeClick._visible = true;
   fadeOverlay._visible = true;
   fadeOverlay._alpha = 150;
   fadeOverlay.onEnterFrame = function()
   {
      if(_root.sceneIsVisible)
      {
         if(!this.onTop)
         {
            this.onTop = true;
            this.swapDepths(getNextHighestDepth());
         }
         this._alpha -= 1;
         if(this._alpha < 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
            startDialogue();
         }
      }
   };
}
function startDialogue()
{
   _root.manualSay(char, "What happened?");
   char.sayFunction = function()
   {
      _root.manualSay(char1, "You were sabotaged by\nGretchen Grimlock. She's a\nruthless fortune hunter.");
      char1.sayFunction = function()
      {
         _root.manualSay(char, "She said she's after\nthe prize money, too.");
         char.sayFunction = function()
         {
            _root.manualSay(char1, "That's true. And she'll cheat,\nlie, and steal to get it.");
            char1.sayFunction = function()
            {
               _root.manualSay(char, "But that's not fair!");
               char.sayFunction = function()
               {
                  _root.manualSay(char1, "We have much to discuss.\nPlease join me in the foyer\nwhen you're feeling better.");
                  char1.sayFunction = function()
                  {
                     delete char1.sayFunction;
                     delete char.sayFunction;
                     delete char1.onRollOver;
                     delete char1.onPress;
                     char1.clickTarget(rightLimit + 100);
                     _root.takeClick._visible = false;
                  };
               };
            };
         };
      };
   };
}
function drinkWater()
{
   var drinkCounter = 0;
   char.avatar.completeEvent("cryptid_metMews");
   water._visible = false;
   char.avatar.newHairColor = 6927555;
   char.action("drink");
   onEnterFrame = function()
   {
      onEnterFrame = function()
      {
         if(drinkCounter >= 31)
         {
            char.avatar.newHairColor = char.avatar.hairColor;
         }
         else
         {
            drinkCounter++;
         }
         if(char.charState == null)
         {
            delete onEnterFrame;
            char.spin = 5;
            char.avatar.mouthFrame = char.avatar.FunBrain_so.data.mouthFrame = savedMouthFrame;
            char.avatar.head.mouth.gotoAndStop(char.avatar.mouthFrame);
            char.airControl = false;
            char.onEnterFrame = savedOnEnterFrame;
            bg.onPress = savedBGPress;
         }
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 13421772, "casual", "haroldMews", "haroldMews", "haroldMews", 1, "haroldMews", "haroldMews", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 520;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mews Mansion Bedroom";
roomNo = 364;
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
fadeOverlay._visible = false;
var charMatrix = new flash.geom.Matrix();
var charBitmap = new flash.display.BitmapData(mirrorMask._width, mirrorMask._height, true, 16777215);
charMatrix.translate(-mirrorMask._x, -mirrorMask._y - 90);
mirrorMask.attachBitmap(charBitmap, 1);
mirrorMask._alpha = 15;
mirrorMask.onEnterFrame = function()
{
   charBitmap.draw(this._parent, charMatrix);
};
_root.makeBackground();
_root.loadSceneChars(1);
