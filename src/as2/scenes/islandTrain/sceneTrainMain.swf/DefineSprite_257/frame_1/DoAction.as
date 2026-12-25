function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   for(var _loc3_ = _root.popupBack.getDepth() - 1; _root.getInstanceAtDepth(_loc3_) != null; _loc3_--)
   {
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip", _loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf", _loc4_);
   this.onLoadInit = function()
   {
      loader.removeListener(this);
      delete loader;
      delete this.onLoadInit;
      TrainDataClip.loadTrainChars(charList);
   };
}
function trainDataLoaded(clueMgr)
{
   this.clueManager = clueMgr;
   _root.nextFrame();
}
function addClue(id)
{
   this.clueManager.addClue(id);
}
function removeClue(id)
{
   this.clueManager.removeClue(id);
}
function clueActive(s)
{
   return this.clueManager.clueActive(s);
}
function clueFound(s)
{
   return this.clueManager.clueFound(s);
}
function loadBackdrop()
{
   createEmptyMovieClip("bdMoving", bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf", bdMoving);
}
function stopTrain()
{
   bdMoving.stopTrain();
}
function adPrep()
{
   adPrepHit1.id = adPrepHit2.id = null;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 0, "undefined", 16703704, 15127808, "open", "skullNavigator", 0, 0, "MTtownie01", "MTtownie01", "MTtownie01", 1, 0, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 13806194, 2497557, "squint", "teethGrin2", 0, "MTtownie02", "MTtownie02", "MTtownie02", "MTtownie02", 1, "briefcase01", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16441545, 7489066, "squint", "skullChinaMerch", 0, 0, "Mttownie03", "MTtownie03", "MTtownie03", 1, 0, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16441545, 6710886, "squint", "fisherman", 1, 1, "mtEdison", "mtEdison", "mtEdison", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16441545, 6710886, "squint", "fisherman", 1, 1, "mtEdison", "mtEdison", "mtEdison", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 196852667, "squint", "magician", "beardHippie", "Rich01", "Mtrich01", "Mtrich01", "MTrich01", 1, "caneDiamond", "Mtrich01", 1);
   char6.avatar.nextFrame();
   char7.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 6695936, "squint", "MTrich02", 0, 1, "Rich02", "MTrich02", "Mtrich02", 1, 0, "MTrich02", 1);
   char7.avatar.nextFrame();
   char8.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 5257770, "squint", "MTrich03", 0, "MTrich03", "Rich02", "Mtrich03", "MTrich03", 1, 0, 1, 1);
   char8.avatar.nextFrame();
   _root.blankNPC(char9);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char9);
   if(char.avatar.checkEvent("train_enteredTrain") && !char.avatar.checkItem(1021))
   {
      char.loadScene("TrainStop", 705, 238);
   }
   _root.convertToBitmap(crate_mc, false);
   _root.convertToBitmap(bag_mc, false);
   curAction = "stand";
   ancnt = 0;
   if(char.avatar.checkItem(medalNum))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I never would have suspected\nMlle. Moreau of being a thief.";
      char2.interaction = "phrase";
      char2.talkyText = "You’re the one who caught\nthat thief! Well done!";
      char3.interaction = "phrase";
      char3.talkyText = "The fair was exhausting!\nGood thing it happens\nonly every four years.";
      char6.interaction = "phrase";
      char6.talkyText = "Want to solve the mystery all\nover again? Open your island\nmap and press 'restart island'!";
      char7.interaction = "phrase";
      char7.talkyText = "My goodness, I hope my next\ntrain ride is less eventful.";
      char8.interaction = "phrase";
      char8.talkyText = "In the future, I bet we’ll\nhave flying machines that\ncan take us from DC to\nChicago in hours, not days!";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "They’re only letting very\nimportant people on the train!";
      char2.interaction = "phrase";
      char2.talkyText = "The Chicago World’s Fair sounds\nlike the most spectacular event\nin the history of the world!";
      char3.interaction = "phrase";
      char3.talkyText = "I sure wish I could afford\nto go to Chicago.";
      char6.interaction = "phrase";
      char6.talkyText = "They won’t let me on the train.\nWell, I didn’t want to go\nto the World’s Fair anyway!";
      char7.interaction = "phrase";
      char7.talkyText = "Everybody who's anybody is\non that train -- even my\nfavorite writer, Mark Twain!";
      char8.interaction = "phrase";
      char8.talkyText = "It’s a long trip to\nChicago, but it’ll be worth\nthe wait to see that Fair.";
   }
   char5._visible = false;
   if(char.avatar.checkEvent("train_pushCrateChat") && !char.avatar.checkEvent("train_pushedCrate"))
   {
      char4.interaction = "phrase";
      char4.talkyText = "Can you help me get my\nluggage on the train?";
      char4.sayFunction = function()
      {
         delete this.sayFunction;
         doStartGame();
      };
      doPushPull();
   }
   else if(!char.avatar.checkEvent("train_pushedCrate"))
   {
      char4.interaction = "chat";
      char4.q3 = "Need a hand?";
      char4.a3 = "If you could help me get my\nluggage onto the train,\nI’d be in your debt! ";
      char4.askFunction3 = function()
      {
         delete this.askFunction3;
         _root.takeClick._visible = true;
         curAction = "stand";
         char4.action(curAction);
      };
      char4.chatFunction3 = function()
      {
         delete this.chatFunction3;
         char.avatar.completeEvent("train_pushCrateChat");
         doStartGame();
      };
      doPushPull();
   }
   else
   {
      crate_mc._visible = false;
      cratehit._y = 2000;
      bag_mc._y = 1643;
      char4._visible = false;
   }
   if(char.avatar.checkItem(medalNum))
   {
      subExit.targetFunction = function()
      {
         _root.manualSay(char, "I can't get back on the train.");
      };
   }
   else if(!char.avatar.checkItem(ticketNum))
   {
      subExit.targetFunction = function()
      {
         if(!char.avatar.checkItem(ticketNum))
         {
            _root.manualSay(char, "I don't have a ticket.");
         }
         else
         {
            char.exitRoom(this);
         }
      };
   }
}
function init2()
{
}
function doStartGame()
{
   _root.takeClick._visible = false;
   _root.popup("Train/edisonsCrate.swf", true, true);
}
function doGameReset()
{
   char4.onPress = function()
   {
      curAction = "stand";
      char4.action(curAction);
      _root.manualSay(char4, "Can you help me get my\nluggage on the train?");
      char4.sayFunction = function()
      {
         delete this.sayFunction;
         doStartGame();
      };
   };
}
function getTicket()
{
   char4._visible = false;
   char5._visible = true;
   _root.manualSay(char5, "Say, how would you like to\ncome along with me to\nChicago? I’m sure I could\nuse your assistance again!");
   char5.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = ticketNum;
      char.avatar.getItem(ticketNum);
      _root.popup("getcard.swf");
      getFunction = function()
      {
         delete getFunction;
         _root.manualSay(char5, "Meet me at my cabin once\nyou board the train.");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            char5.clickTarget(2500);
            pauseIt = setInterval(function()
            {
               clearInterval(pauseIt);
               _root.takeClick._visible = false;
               hitclip._visible = false;
               char.avatar.completeEvent("train_pushedCrate");
               char5._visible = false;
            }, 1500);
         };
      };
   };
}
function finishGame(bol)
{
   if(!char.avatar.checkEvent("train_pushedCrate"))
   {
      curAction = "stand";
      char4.action(curAction);
      if(bol == true)
      {
         crate_mc._visible = false;
         cratehit._y = 2000;
         bag_mc._y = 1643;
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         getTicket();
      }
      else
      {
         _root.takeClick._visible = true;
         _root.manualSay(char4, "I could use some help getting\nmy luggage onto the train.");
         char4.sayFunction = function()
         {
            delete this.sayFunction;
            doGameReset();
            _root.takeClick._visible = false;
         };
      }
   }
   _root.pointer._alpha = 100;
   _root.savedClose();
   _root.closePopup();
}
function setMirrors()
{
   mirrorClip.mirror = mirror;
   mirrorClip.charMatrix = new flash.geom.Matrix();
   mirrorClip.charBitmap = new flash.display.BitmapData(mirrorMask._width, mirrorMask._height, true, 16777215);
   mirrorClip.charMatrix.translate(-mirrorClip._x + 10, -mirrorClip._y + 10);
   mirrorClip.attachBitmap(mirrorClip.charBitmap, 1);
   mirrorClip._alpha = 15;
   mirrorClip.setMask(mirrorMask);
   mirrorClip.onEnterFrame = function()
   {
      this.mirror._visible = false;
      this._visible = false;
      this.charBitmap.draw(this._parent, this.charMatrix);
      this.mirror._visible = true;
      this._visible = true;
   };
}
function doPushPull()
{
   this.onEnterFrame = function()
   {
      if(!char4.talking)
      {
         if(ancnt > 100)
         {
            ancnt = 0;
            if(curAction == "stand")
            {
               if(lastAction == "push")
               {
                  curAction = "pull";
               }
               else
               {
                  curAction = "push";
               }
               lastAction = "stand";
            }
            else if(curAction == "pull")
            {
               lastAction = "pull";
               curAction = "stand";
            }
            else if(curAction == "push")
            {
               lastAction = "push";
               curAction = "stand";
            }
            char4.action(curAction);
         }
         else
         {
            ancnt++;
         }
      }
   };
}
baseGround = 1795;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 484;
timesNum = 330;
lemondeNum = 331;
porterOutfitNum = 332;
suffrageNum = 333;
ticketNum = 334;
keyNum = 335;
grainyNum = 336;
lockPickNum = 337;
transformerSketchNum = 338;
telegramNum = 339;
pencilNum = 340;
scissorsNum = 341;
portersNotepadNum = 342;
transformerNum = 343;
teslasSketchNum = 344;
medalNum = 1021;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
hitclip.onRollOver = _root.useArrow;
hitclip.onRelease = function()
{
   _root.manualSay(char, "I don't have a ticket.");
};
door1_mc.onRollOver = door2_mc.onRollOver = _root.useArrow;
door1_mc.onRelease = door2_mc.onRelease = function()
{
   char.clickClipTarget(this);
   door1_mc.play();
   door2_mc.play();
   toiletHit._y = 372;
};
