function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 3947580, "laugh", "MTHbonsaiWoman", "MTHbonsaiWoman", 1, "MTHbonsaiWoman", "MTHbonsaiWoman", "MTHbonsaiWoman", "MTHbonsaiWoman", 1, "MTHbonsaiWoman", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "open", "distressedMom", 1, 1, "MTHyokoAsst", "MTHyokoAsst", "MTHyokoAsst", 1, 1, "MTHyokoAsst", "MTHyokoAsst");
   char2.avatar.nextFrame();
   char2.interaction = "none";
   _root.nextFrame();
}
function init()
{
   char2._visible = false;
   if(!char.avatar.checkEvent("japan_openClosetDoor"))
   {
      setCharChat();
   }
   else if(!char.avatar.checkEvent("japan_gotKimono"))
   {
      setAllowKimono();
   }
   else if(!char.avatar.checkItem(bonsaiScissorNum))
   {
      setCharGotKimono();
   }
   else if(char.avatar.checkEvent("japan_trimmedBonsai"))
   {
      doTrimAnother();
   }
   else
   {
      setCharGameText();
   }
   if(char.avatar.checkItem(kimonoNum))
   {
      chest_mc.item1._visible = false;
      chest_mc.item2._visible = false;
      chest_mc.item3._visible = false;
   }
   else if(char.avatar.checkEvent("japan_openClosetDoor"))
   {
      chest_mc.gotoAndStop("open");
   }
}
function setCharChat()
{
   char1.interaction = "chat";
   char1.q1 = "I need a disguise! I\nmean, um, I need something\nfashionable to wear.";
   char1.a1 = "All my clothes are out of\nfashion. I don’t make much\nmoney since the samurai\ntook my husband, and old\nage took my eyesight.";
   char1.q2 = "That’s terrible. Is there\nanything I can do to help?";
   char1.a2 = "That depends. Are you a ninja\nor a master bonsai trimmer?";
   char1.q3 = "No... I’m just someone\nwho needs a kimono.";
   char1.a3 = "Of course. Well, I’ve got plenty\nof old kimonos. Take your pick.";
   char1.askFunction3 = function()
   {
      doCloseEyes();
      delete this.askFunction3;
      _root.takeClick._visible = true;
      char1.clickTarget(1200);
      panChar = chest_mc;
   };
   char1.chatFunction3 = function()
   {
      delete this.chatFunction3;
      delete this.sayFunction;
      char.avatar.completeEvent("japan_openClosetDoor");
      chest_mc.play();
      pauseIt = setInterval(function()
      {
         clearInterval(pauseIt);
         doCloseEyes();
         char1.clickTarget(770);
         _root.takeClick._visible = false;
         panChar = char;
         setAllowKimono();
      }, 1500);
   };
}
function doCloseEyes()
{
   this.onEnterFrame = function()
   {
      char1.avatar.head.eyes.gotoAndStop("laugh");
      if(char1._x < 772)
      {
         delete this.onEnterFrame;
      }
   };
}
function setAllowKimono()
{
   char1.interaction = "phrase";
   char1.talkyText = "I’ve got plenty of old\nkimonos. Take your pick!";
   chest_mc.item1.onRollOver = _root.useArrow;
   chest_mc.item2.onRollOver = _root.useArrow;
   chest_mc.item3.onRollOver = _root.useArrow;
   chest_mc.item1.onPress = chest_mc.item2.onPress = chest_mc.item3.onPress = function()
   {
      this._visible = false;
      _root.takeClick._visible = true;
      _root.pickedItem = kimonoNum;
      char.avatar.getItem(kimonoNum);
      _root.popup("getcard.swf");
      getFunction = function()
      {
         delete getFunction;
         setCharGotKimono();
         _root.takeClick._visible = false;
      };
   };
}
function setCharGotKimono()
{
   delete this.onEnterFrame;
   chest_mc.item1.enabled = false;
   chest_mc.item2.enabled = false;
   chest_mc.item3.enabled = false;
   chest_mc.gotoAndPlay("close");
   char.avatar.completeEvent("japan_gotKimono");
   char1.interaction = "phrase";
   char1.talkyText = "Did you find a kimono?";
}
function useBonsaiScissors()
{
   char1.interaction = "none";
   char1.talkyText = "";
   char1.onPress();
   _root.manualSay(char, "Would these bonsai\nscissors help you?");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char1, "I can’t see to trim the\ntrees...but maybe you could\ndo it for me! Here, just trim\nit to match the picture.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         openGame();
      };
   };
}
function setCharGameText()
{
   char1.interaction = "phrase";
   char1.talkyText = "If only I could find a way\nto get these bonsai trimmed!";
}
function finishGame(bol, myNum)
{
   if(!char.avatar.checkEvent("japan_trimmedBonsai"))
   {
      if(bol == true)
      {
         _root.takeClick._visible = true;
         char2._visible = true;
         if(char._x < char1._x)
         {
            char2.clickTarget(char._x - 60);
         }
         else
         {
            char2.clickTarget(char1._x - 100);
         }
         panChar = char2;
         _root.manualSay(char2, "Excuse me, are these bonsai for\nsale? I work for the yokozuna\nand he won’t compete unless his\ndressing room has a bonsai in it!");
         char2.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char1, "They certainly are. Only 100 yen!");
            panChar = char1;
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char2, "100 Yen! That’s highway robbery!\nWell, I have no time to haggle.");
               char2.sayFunction = function()
               {
                  delete this.sayFunction;
                  char2.avatar.loadPart("item", "bonsai" + myNum);
                  char2.clickTarget(-100);
                  pauseIt = setInterval(function()
                  {
                     clearInterval(pauseIt);
                     panChar = char;
                     _root.takeClick._visible = false;
                     char.avatar.completeEvent("japan_trimmedBonsai");
                     doTrimAnother();
                  }, 3000);
               };
            };
         };
      }
      else
      {
         char1.interaction = "phrase";
         char1.talkyText = "If only I could find a way\nto get these bonsai trimmed!";
      }
   }
   else
   {
      doTrimAnother();
   }
   _root.pointer._alpha = 100;
   _root.savedClose();
   _root.popupClose.btnClose.onRelease();
}
function init2()
{
}
baseGround = 570;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Japan Garden Hut";
roomNo = 447;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
openGame = function()
{
   _root.takeClick._visible = false;
   _root.pointer.gotoAndStop("target");
   _root.popup("Japan/trimBonsai.swf", true, true);
};
doTrimAnother = function()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for your help!";
};
fadeSpeed = 2;
floatUpSpeed = 3;
smoke_mc.onEnterFrame = function()
{
   d = this.getNextHighestDepth();
   aPuff = this.attachMovie("aPuff", "aPuff" + d, d);
   aPuff._xscale = aPuff._yscale = 40;
   aPuff._x = Math.random() * 20;
   aPuff._alpha = 70 + Math.random() * 30;
   aPuff.gotoAndPlay(Math.round(Math.random() * 20));
   aPuff.onEnterFrame = function()
   {
      this._xscale = this._yscale += Math.random() * 2;
      this._alpha -= fadeSpeed;
      this._y -= floatUpSpeed;
      this._x = this._x - Math.floor(Math.random() * 2 - 1) - Math.random() * 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
