function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   if(char.avatar.checkEvent("japan_ninjaTrained") || char.avatar.checkEvent("japan_finalTraining"))
   {
      char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
      char2.avatar.nextFrame();
      char1._visible = false;
      delete char1.onPress;
      delete char1.onRollOver;
   }
   else
   {
      char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
      char1.avatar.nextFrame();
      char1._xscale *= -1;
      char2._visible = false;
      delete char2.onPress;
      delete char2.onRollOver;
   }
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(mortarNum) || char.avatar.checkEvent("japan_fixedBridge"))
   {
      mortarClip._visible = false;
   }
   else
   {
      mortarClip.id = "hit";
      mortarClip.item = mortarNum;
      mortarClip.funcName = "itemHit";
   }
   if(char.avatar.checkEvent("japan_ninjaTrained"))
   {
      bgVector.nextFrame();
      _root.makeBackground();
      char2.interaction = "phrase";
      char2.talkyText = "Now you are ready \nto apply your ninja training. \nI can teach you no more.\nGo, ascend the fortress cliffs \nand rescue your friends!";
   }
   else if(char.avatar.checkEvent("japan_finalTraining"))
   {
      char2.interaction = "phrase";
      char2.talkyText = "You are nearly ready. \nFirst, your most important \ntask of all...";
      char2.targetFunction = function()
      {
         char2.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char2, "FIX THIS WALL!");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               char2.action("proud");
               _root.popup("Japan/fixWall.swf", true, true);
            };
         };
      };
   }
   else if(char.avatar.checkEvent("japan_wonSumo"))
   {
      char1.interaction = "chat";
      char1.q1 = "You’re the ninja master?";
      char1.a1 = "Among other things.";
      char1.q2 = "Why didn’t you tell me so earlier?";
      char1.a2 = "I was watching you. \nI needed to know \nthat you were virtuous enough \nto become my student.";
      char1.q3 = "And now you know?";
      char1.a3 = "Of course! You helped \nout all the townspeople – \nnot for a reward but because \nit was the right thing to do. \nNow your training can begin.";
      char1.chatFunction3 = function()
      {
         char1.action("proud");
         char.loadScene("NinjaTraining", 1294, 1024);
      };
      exitTraining._visible = false;
   }
   else
   {
      char1._visible = false;
      delete char1.onPress;
      delete char1.onRollOver;
      exitTraining._visible = false;
   }
}
function wallCompleted()
{
   _root.closePopup();
   char.avatar.completeEvent("japan_ninjaTrained");
   bgVector.nextFrame();
   _root.makeBackground();
   delete char2.targetFunction;
   delete char2.sayFunction;
   _root.takeClick._visible = true;
   _root.manualSay(char2, "Good work, grasshopper. \nThe wall looks pristine.");
   char2.sayFunction = function()
   {
      delete char2.sayFunction;
      _root.manualSay(char, "What ninja skill did that teach me?");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         _root.manualSay(char2, "No ninja skill – \nI just needed my wall fixed!");
         char2.sayFunction = function()
         {
            delete char2.sayFunction;
            _root.takeClick._visible = false;
            char2.talkyText = "Now you are ready \nto apply your ninja training. \nI can teach you no more.\nGo, ascend the fortress cliffs \nand rescue your friends!";
            char2.onPress();
            startPosListener();
         };
      };
   };
}
function startPosListener()
{
   this.onEnterFrame = function()
   {
      if(char._x > 1900)
      {
         delete this.onEnterFrame;
         finalMessage();
      }
   };
}
function finalMessage()
{
   char2._xscale *= -1;
   _root.takeClick._visible = true;
   char.clickClipTarget(finalMessageTarget);
   _root.manualSay(char2, "Oh, and one more thing.");
   char2.sayFunction = function()
   {
      delete char2.sayFunction;
      char._xscale *= -1;
      _root.manualSay(char, "Yes, master?");
      char.sayFunction = function()
      {
         delete char.sayFunction;
         _root.manualSay(char2, "Bring me the shogun. \nHe and I have some… \nunfinished business.");
         char2.sayFunction = function()
         {
            delete char2.sayFunction;
            _root.manualSay(char, "I will.");
            char.sayFunction = function()
            {
               delete char.sayFunction;
               _root.takeClick._visible = false;
            };
         };
      };
   };
}
function init2()
{
}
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
medalNum = 1019;
baseGround = 1530;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Basho Exterior";
roomNo = 451;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
