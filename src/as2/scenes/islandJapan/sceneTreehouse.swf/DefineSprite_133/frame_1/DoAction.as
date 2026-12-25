function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function init()
{
   item2._visible = false;
   subExit.desc = ["Woods", 545, 636];
   if(!char.avatar.checkEvent("japan_gaveGlasses"))
   {
      char1.avatar.head.mouth.gotoAndStop("prisoner1");
      char1.avatar.head.eyes.gotoAndStop("angry");
   }
   if(char.avatar.checkItem(medalNum))
   {
      if(char.avatar.checkEvent("japan_warpToGarden"))
      {
         outsideVector.nextFrame();
         makeOutside();
         doorLight.onEnterFrame = makeRandomMotes;
         subExit.desc = ["ImperialGarden", 5422, 960];
      }
      else
      {
         doorLightFade._visible = false;
         b1._visible = false;
         b2._visible = false;
         b3._visible = false;
      }
      char1.avatar.loadPart("facial", "MTHjack");
      doEndText();
   }
   else if(!char.avatar.checkEvent("japan_enteredGarden"))
   {
      if(!char.avatar.checkEvent("japan_enteredTreehouse"))
      {
         _root.takeClick._visible = true;
         panChar = char1;
         _root.manualSay(char1, "Who’s in our Tree House?\nYou shouldn’t be here!");
         char1.sayFunction = function()
         {
            char1.avatar.head.mouth.gotoAndStop("prisoner1");
            delete this.sayFunction;
            _root.manualSay(char2, "Don’t mind my brother. He’s cranky\nbecause he lost his glasses.");
            panChar = char2;
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
               panChar = char;
               char.avatar.completeEvent("japan_enteredTreehouse");
               setInitialInteraction();
            };
         };
      }
      else if(!char.avatar.checkEvent("japan_gaveGlasses"))
      {
         setInitialInteraction();
      }
      else if(!char.avatar.checkEvent("japan_bookChat"))
      {
         char1.avatar.loadPart("facial", "MTHjack");
         doChat();
      }
      else
      {
         if(char.avatar.checkItem(gardenBookNum))
         {
            setGotBook();
         }
         else
         {
            setAllowItem();
         }
         char1.avatar.loadPart("facial", "MTHjack");
      }
      if(char.avatar.checkEvent("japan_warpToGarden"))
      {
         outsideVector.nextFrame();
         makeOutside();
         subExit.desc = ["ImperialGarden", 5422, 1701];
         doorLight.onEnterFrame = makeRandomMotes;
         setWarpGardenText();
      }
      else
      {
         doorLightFade._visible = false;
         b1._visible = false;
         b2._visible = false;
         b3._visible = false;
         subExit.desc = ["Woods", 545, 636];
      }
   }
   else
   {
      char1.avatar.loadPart("facial", "MTHjack");
      if(char.avatar.checkEvent("japan_warpToGarden"))
      {
         outsideVector.nextFrame();
         makeOutside();
         doorLight.onEnterFrame = makeRandomMotes;
         subExit.desc = ["ImperialGarden", 5422, 960];
         if(!char.avatar.checkEvent("japan_WonDragonBattle"))
         {
            char1._visible = false;
            char2._visible = false;
            setGotBook();
         }
         else
         {
            setReturnHome();
         }
      }
      else
      {
         doorLightFade._visible = false;
         b1._visible = false;
         b2._visible = false;
         b3._visible = false;
         if(!char.avatar.checkEvent("japan_WonDragonBattle"))
         {
            if(char.avatar.checkEvent("japan_enteredGarden"))
            {
               char1._visible = false;
               char2._visible = false;
            }
         }
         else
         {
            subExit.desc = ["Woods", 545, 636];
            if(!char.avatar.checkItem(medalNum))
            {
               char.avatar.deleteEvent("japan_warpToGarden");
               panChar = char2;
               _root.manualSay(char2, "There’s one more thing\nwe almost forgot.");
               char2.sayFunction = function()
               {
                  doEndText();
                  panChar = char;
                  delete this.sayFunction;
                  _root.pickedItem = medalNum;
                  char.avatar.getItem(medalNum);
                  _root.popup("congrats.swf");
               };
            }
         }
      }
   }
   if(char.avatar.checkItem(frogBookNum))
   {
      item1._visible = false;
   }
   else
   {
      item1.id = "hit";
      item1.item = frogBookNum;
      item1.funcName = "itemHit";
      item1.onRollOver = _root.useArrow;
      item1.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function makeRandomMotes()
{
   if(Math.random() < 0.5)
   {
      return;
   }
   makeMote(Math.random() * 500, 0, Math.random() * 1 - 0.5, Math.random() * 1 + 0.5);
}
function makeMote(moteX, moteY, moteVX, moteVY) /*: 5 2 1 4 3 */
{
   mote = doorLight.createEmptyMovieClip("mote" + doorLight.getNextHighestDepth(), doorLight.getNextHighestDepth());
   mote.attachBitmap(moteBitmap, 1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = Math.random() * 30 + 50;
   mote.vx = moteVX;
   mote.vy = moteVY;
   mote.onEnterFrame = moveMote;
}
function moveMote()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > 227)
   {
      this.removeMovieClip();
   }
}
function doEndText()
{
   char1.interaction = "phrase";
   char1.talkyText = "You did it!";
   char2.interaction = "phrase";
   char2.talkyText = "You did it!";
}
function setWarpGardenText()
{
   char1.interaction = "phrase";
   char1.talkyText = "We made it!";
   char2.interaction = "phrase";
   char2.talkyText = "Old Japan -- let's go explore!";
}
function useImperialBook()
{
   if(!char.avatar.checkEvent("japan_warpToGarden"))
   {
      _root.takeClick._visible = true;
      char.avatar.completeEvent("japan_warpToGarden");
      _root.manualSay(char, "I wish we could go there.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         subExit.desc = ["ImperialGarden", 5422, 1701];
         startWarp();
      };
   }
   else
   {
      _root.manualSay(char, "We are already in Japan!");
   }
}
function useFrogCreekBook()
{
   if(char.avatar.checkEvent("japan_warpToGarden"))
   {
      _root.takeClick._visible = true;
      char.avatar.deleteEvent("japan_warpToGarden");
      subExit.desc = ["Woods", 545, 636];
      _root.manualSay(char, "I wish we could go there.");
      char.avatar.completeEvent("japan_warpHome");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         startWarp();
      };
   }
   else if(char.avatar.checkItem(gardenBookNum))
   {
      _root.manualSay(char, "We are already in Frog Creek!");
   }
   else
   {
      _root.manualSay(char, "It's a book about Frog Creek.");
   }
}
function useGlasses()
{
   _root.takeClick._visible = true;
   char1.interaction = "none";
   char1.talkyText = "";
   char1.onPress();
   _root.manualSay(char, "You mean these glasses?");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = glassesNum;
      char.avatar.deleteItem(glassesNum);
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char.avatar.completeEvent("japan_gaveGlasses");
      char1.avatar.head.mouth.gotoAndStop("MTHjack");
      char1.avatar.head.eyes.gotoAndStop("open");
      char1.giveFunction = function()
      {
         delete this.giveFunction;
         panChar = char1;
         _root.manualSay(char1, "Oh – uh, thanks.");
         char1.avatar.loadPart("facial", "MTHjack");
         char1.avatar.facialFrame = "MTHjack";
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char2;
            _root.manualSay(char2, "Great! We couldn’t have gotten\nfar in Japan without those.");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char1;
               char1._xscale = -char1._xscale;
               _root.manualSay(char1, "Annie, shh!");
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.takeClick._visible = false;
                  panChar = char;
                  doChat();
               };
            };
         };
      };
   };
}
function init2()
{
   if(char.avatar.FunBrain_so.data.warpedInTreeHouse)
   {
      char.avatar.FunBrain_so.data.warpedInTreeHouse = false;
      _root.manualSay(char, "Wow! What a ride!");
   }
}
function doChat()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for returning my glasses.";
   char2.interaction = "chat";
   char2.q1 = "What is this place?";
   char2.a1 = "This is the Magic Tree house!";
   char2.q2 = "Magic, like make-believe?";
   char2.a2 = "No – real, actual magic!";
   char2.q3 = "How does it work?";
   char2.a3 = "Pick up that book and we’ll show you!";
   char2.chatFunction1 = function()
   {
      delete this.chatFunction1;
      _root.manualSay(char1, "Annie, I really don’t\nthink you should --");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
      };
   };
   char2.chatFunction2 = function()
   {
      delete this.chatFunction2;
      _root.manualSay(char1, "Oh, brother.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
      };
   };
   char2.chatFunction3 = function()
   {
      _root.takeClick._visible = true;
      delete this.chatFunction3;
      delete this.sayFunction;
      item2._visible = true;
      panChar = item2;
      pauseIt = setInterval(function()
      {
         clearInterval(pauseIt);
         char.avatar.completeEvent("japan_bookChat");
         _root.takeClick._visible = false;
         panChar = char;
         setAllowItem();
      }, 1000);
   };
}
function setGotBook()
{
   char1.interaction = "phrase";
   char1.talkyText = "Just look at it, point\nto a picture, and say...\nI wish we could go there!";
   char2.interaction = "phrase";
   char2.talkyText = "Just look at it, point\nto a picture, and say...\nI wish we could go there!";
}
function setReturnHome()
{
   char1.interaction = "phrase";
   char1.talkyText = "Let's go back home to Frog Creek!";
   char2.interaction = "phrase";
   char2.talkyText = "Use the book to go home!";
}
function setAllowItem()
{
   item2._visible = true;
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for returning my glasses.";
   char2.interaction = "phrase";
   char2.talkyText = "Just look at it, point\nto a picture, and say...\nI wish we could go there!";
   item2.id = "hit";
   item2.item = gardenBookNum;
   item2.funcName = "itemHit";
   item2.onRollOver = _root.useArrow;
   item2.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   getFunction = function()
   {
      delete getFunction;
      _root.manualSay(char2, "Just look at it and say...\nI wish we could go there!");
      char2.sayFunction = function()
      {
         _root.takeClick._visible = false;
         delete this.sayFunction;
         setGotBook();
      };
   };
}
function setInitialInteraction()
{
   char1.interaction = "phrase";
   char1.talkyText = "Who’s in our Tree House?\nYou shouldn’t be here!";
   char1.sayFunction = function()
   {
      char1.avatar.head.mouth.gotoAndStop("prisoner1");
      delete this.sayFunction;
   };
   char2.interaction = "phrase";
   char2.talkyText = "Don’t mind my brother. He’s\ncranky because he lost his glasses.";
}
function startWarp()
{
   _root.takeClick._visible = true;
   startWarpSparkle();
}
function startWarpSparkle()
{
   char.avatar.head.mouth.gotoAndPlay("ooh");
   char2.action("proud");
   outside.sx = rightLimit;
   outside.sy = downLimit / 2;
   outside.by = outside.sy;
   outside.t = 0;
   outside.onEnterFrame = function()
   {
      this.sx -= 10;
      this.t += 0.1;
      this.sy = this.by + 100 * Math.sin(this.t);
      for(i = 1; i <= 3; i++)
      {
         makeSparkle(this.sx, this.sy, Math.random() * 10 - 5, Math.random() * 10 - 5);
      }
      if(this.sx < 0)
      {
         delete this.onEnterFrame;
         startWarpSpin();
      }
      _y = 2 * Math.sin(this.t * 15);
   };
}
function makeSparkle(moteX, moteY, moteVX, moteVY) /*: 5 2 1 4 3 */
{
   mote = fg.createEmptyMovieClip("mote" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
   mote.attachBitmap(moteBitmap, 1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = Math.random() * 30 + 50;
   mote._xscale = mote._yscale = 150;
   mote.vx = moteVX;
   mote.vy = moteVY;
   mote.onEnterFrame = moveSparkle;
}
function moveSparkle()
{
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function startWarpSpin()
{
   char.action("duck");
   char1.action("laugh");
   if(char._x > char1._x)
   {
      char1._xscale = -100;
   }
   else
   {
      char1._xscale = 100;
   }
   fg.attachMovie("BlueOverlay", "blueOverlay", fg.getNextHighestDepth());
   fg.blueOverlay._alpha = -50;
   outside.createEmptyMovieClip("mc1_0", 10);
   outside.createEmptyMovieClip("mc2_0", 11);
   newBMD = new flash.display.BitmapData(outside.mc0_0._width, outside.mc0_0._height, true, 16777215);
   newBMD.draw(outside.mc0_0);
   outside.mc1_0.attachBitmap(newBMD, 1);
   outside.mc2_0.attachBitmap(newBMD, 1);
   outside.mc1_0._xscale = -100;
   outside.mc1_0._x = outside.mc0_0._width * 2;
   outside.mc2_0._x = outside.mc0_0._width * 2;
   outside.vx = 0;
   outside.onEnterFrame = function()
   {
      if(this.vx > -100)
      {
         this.vx -= 1;
      }
      else
      {
         fg.blueOverlay._alpha += 3;
         if(fg.blueOverlay._alpha > 100)
         {
            delete this.onEnterFrame;
            char.avatar.FunBrain_so.data.warpedInTreeHouse = true;
            char.loadScene("Treehouse", char._x, char._y, "Japan");
         }
      }
      this._x += this.vx;
      if(this._x < -this.mc0_0._width * 2)
      {
         this._x += this.mc0_0._width * 2;
      }
      warpBlur.blurX = Math.abs(this.vx) - 50;
      this.filters = [warpBlur];
      this.t += 1.5;
      _y = 2 * Math.sin(this.t);
   };
}
function makeOutside()
{
   _root.makeBitmap(outsideVector, this, outside, rightLimit, downLimit, true, 16777215);
   outsideVector._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", "MTHjack", "", 1, "MTHjack", "MTHjack", "jefferson", "MTHjack", 1, "MTHjack", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", "MTHjack", 1, 1, "MTHannie", "MTHannie", 2, 1, 1, "camera", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Japan Treehouse";
roomNo = 445;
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
var moteBitmap = new flash.display.BitmapData(2, 2, false, 4294967295.0);
doorLight.setMask(doorLightMask);
var warpBlur = new flash.filters.BlurFilter(0, 0, 1);
makeOutside();
_root.makeBackground();
_root.loadSceneChars(2);
