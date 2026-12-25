function init()
{
   if(char.avatar.checkItem(WIND_NUM))
   {
      setVendorReturn();
   }
   else
   {
      setVendor();
   }
   setHercules();
   setOlive();
   createEmptyMovieClip("checkPos", getNextHighestDepth(), getNextHighestDepth());
   checkPos.onEnterFrame = panHigh;
}
function init2()
{
   if(!char.avatar.checkEvent("myth_lostHercules"))
   {
      setLoseHercules();
   }
   else
   {
      char2._visible = false;
      char3._alpha = 0;
      char3._x = char3.targetX = statue._x;
      snake._visible = false;
   }
}
function setOlive()
{
   olive.onRollOver = _root.useArrow;
   olive.onRelease = function()
   {
      _root.athenaText = "Heed this lesson that my uncles never learned: two powers combined will defeat the power of one.";
      _root.popup("Myth/athena.swf", true, true);
   };
}
function setHercules()
{
   char3.interaction = "phrase";
   char3.talkyText = "Don't feel sorry for me.\nI got what I always wanted...\na statue on Mount Olympus!";
}
function setLoseHercules()
{
   statue._visible = false;
   char2._visible = false;
   char._xscale = -char.charScale;
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      switch(wait)
      {
         case 20:
            _root.panMax = 20;
            highCharTarget = snake;
            break;
         case 100:
            highCharTarget = char;
            break;
         case 120:
            startSnakeTalk();
            delete onEnterFrame;
            break;
      }
   };
}
function startSnakeTalk()
{
   _root.manualSay(char, "Yikes! Is that what\nI think it is!?");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char3, "It's just a pesky snake.\nI'll take care of it.");
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         highCharTarget = snakeTarget;
         char3.isChar = true;
         char3.clickClipTarget(snakeTarget);
      };
   };
   snakeTarget.targetFunction = function()
   {
      char3.action("place");
   };
   placeFunction = function()
   {
      delete placeFunction;
      showMedusa();
   };
}
function showMedusa()
{
   char3.tx = char3._x - 100;
   char3.action("hurt");
   char3.onEnterFrame = function()
   {
      this._x += (this.tx - this._x) / 4;
      if(this._x < this.tx + 0.1)
      {
         delete this.onEnterFrame;
         char3.action("stand");
         startMedusaTalk();
      }
   };
   poofClip(char2, -60);
   char2._visible = true;
   snake._visible = false;
}
function startMedusaTalk()
{
   _root.manualSay(char2, "You picked the\nwrong snake to\nmess with, buddy.");
   char2.sayFunction = function()
   {
      _root.manualSay(char3, "Medusa!? Uh oh,\nthis is not good.");
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         char2.action("angry");
         statue._alpha = 0;
         statue._visible = true;
         wait = 0;
         onEnterFrame = turnStone;
      };
   };
}
function turnStone()
{
   wait++;
   if(wait > 30)
   {
      char3._alpha -= 4;
      statue._alpha += 4;
      if(statue._alpha >= 100)
      {
         wait = 0;
         onEnterFrame = waitMore;
         char3._alpha = 0;
      }
   }
   if(wait == 20)
   {
      char3.avatar.gotoAndPlay("proud");
   }
   else if(wait == 21)
   {
      char3.avatar.head.mouth.gotoAndPlay("ooh");
   }
}
function waitMore()
{
   wait++;
   if(wait > 70)
   {
      _root.panMax = 70;
      _root.takeClick._visible = false;
      delete onEnterFrame;
      char.avatar.completeEvent("myth_lostHercules");
   }
   else if(wait == 40)
   {
      poofClip(char2, -60);
      char2._visible = false;
      highCharTarget = char;
   }
}
function poofClip(clip, dy)
{
   function doSmoke()
   {
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = this._yscale -= 4;
      if(this._xscale <= 0)
      {
         this.removeMovieClip();
      }
   }
   var _loc3_ = undefined;
   for(var _loc5_ = 0; _loc5_ < 20; _loc5_++)
   {
      _loc3_ = _root.camera.scene.attachMovie("Smoke", "s" + getNextHighestDepth(), getNextHighestDepth());
      _loc3_._xscale = 100 + 40 * Math.random();
      _loc3_._yscale = 100 + 40 * Math.random();
      _loc3_._rotation = Math.random() * 180;
      _loc3_._x = clip._x - 30 + 60 * Math.random();
      _loc3_._y = clip._y + dy + clip._height * (-0.5 + Math.random());
      _loc3_.vx = (_loc3_._x - clip._x) / 4;
      _loc3_.vy = (_loc3_._y - (clip._y + dy)) / 6;
      _loc3_._alpha = 60 + 20 * Math.random();
      _loc3_.onEnterFrame = doSmoke;
   }
}
function setVendor()
{
   char1.interaction = "phrase";
   char1.talkyText = "Get your bags\nof wind here!\nOnly one drachma!";
}
function setVendorReturn()
{
   char1.interaction = "phrase";
   char1.talkyText = "One refill, coming up!";
   char1.sayFunction = useWind;
}
function useDrachma()
{
   _root.takeClick._visible = true;
   char1.talkyText = "Thank you. Here's\nyour bag of wind!";
   char1.sayFunction = function()
   {
      setVendorReturn();
      _root.takeClick._visible = false;
      char.avatar.getItem(WIND_NUM);
      _root.pickedItem = WIND_NUM;
      _root.popup("getcard.swf");
      getFunction = function()
      {
         delete getFunction;
         useWind();
      };
      char.avatar.deleteItem(169);
   };
   char1.onPress();
}
function useWind()
{
   wait = 0;
   char.ground = baseGround;
   char.jumping = true;
   char.charState = "jump";
   char.avatar.gotoAndPlay("falling");
   char.vSpeed = -8;
   char.avatar.loadPart("overshirt", "aeolus");
   onEnterFrame = function()
   {
      wait++;
      if(wait > 75)
      {
         delete onEnterFrame;
         char.avatar.loadPart("overshirt", char.avatar.overshirtFrame);
      }
      char.vSpeed -= 1.6;
      dust = attachMovie("Dust", "dust" + getNextHighestDepth(), getNextHighestDepth());
      dust.xVel = Math.random() * 4 - 2;
      dust.yVel = 10 + Math.random() * 4;
      dust._x = char._x;
      dust._y = char._y - 50;
   };
}
function panHigh()
{
   highChar._x = highCharTarget._x;
   if(char._x < 1150 && char._y > highChar._y)
   {
      panChar = highChar;
   }
   else
   {
      panChar = char;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 14675197, 1531556, "open", "sponsorEC2", "aeolus", 1, "aeolus", "aeolus", "aeolus", 1, 1, "aeolus", "aeolus");
   char1.avatar.nextFrame();
   char1.charScale = char1._xscale = char1._yscale = 130;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16777215, 0, "squint", "medusa", "medusa1", 1, "bald", "medusa", "medusa", "medusa", 1, 1, "medusa");
   char2.avatar.nextFrame();
   char2.charScale = char2._xscale = char2._yscale = 130;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 15121533, 4470824, "squint", "hercules", "hercules", 1, "hercules", "bare", 1, 1, 1, "hercules", "hercules");
   char3.avatar.nextFrame();
   char3.charScale = char3._xscale = char3._yscale = 130;
   char3._xscale *= -1;
   _root.nextFrame();
}
baseGround = 2450;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mount Olympus 1";
roomNo = 285;
hasItems = false;
WIND_NUM = 175;
highCharTarget = char;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
