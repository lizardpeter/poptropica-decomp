function init()
{
   if(!char.avatar.FunBrain_so.data.lastName)
   {
      lastName = "Unknown";
   }
   else
   {
      lastName = char.avatar.FunBrain_so.data.lastName;
   }
   if(char.avatar.checkEvent("beatSpy"))
   {
      char2.talkyText = "We're going to need a new\ndirector. I think you're\nthe agent for the job.";
      char3.talkyText = "Well done, Director " + lastName + ".";
      char6.talkyText = "That was a hair\nraising adventure!";
      char7.talkyText = "That was a close shave.";
      char8.talkyText = "I had a feeling\nthat Director D.\nwas losing it.";
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      createEmptyMovieClip("cryCheck", getNextHighestDepth());
      cryCheck.onEnterFrame = function()
      {
         if(Math.random() * 30 < 1 && !char5.engaged)
         {
            char5.action("cry");
         }
      };
      fldWelcome.text = "Director " + lastName;
   }
   else
   {
      delete char5.onEnterFrame;
      loader5.unloadClip(char5);
      cage._visible = false;
      fldWelcome.text = "Welcome, Agent " + lastName;
      if(char.avatar.checkEvent("startedSpy"))
      {
         char2.talkyText = "We're counting on\nyou, Agent " + lastName + ".";
         char3.talkyText = "Welcome to the team,\nAgent " + lastName + ".";
         char1.interaction = "chat";
      }
      else
      {
         char3.talkyText = "Welcome to the team,\nAgent " + lastName + ". Director\nD. is waiting for you.";
         char1.chatFunction1 = function()
         {
            char.avatar.completeEvent("startedSpy");
            char1.chatFunction1 = null;
            init();
         };
         char1.sayFunction = function()
         {
            char1.interaction = "chat";
            char.tracking = true;
            useTargetControl = true;
            char.targetPlayer = char1;
            char1.targeted = true;
            char1.sayFunction = null;
         };
      }
      spiesSaved = 0;
      for(i = 5; i <= 7; i++)
      {
         checkedEvent = "gotClue" + i;
         if(char.avatar.checkEvent(checkedEvent))
         {
            spiesSaved++;
         }
      }
      if(!char.avatar.checkItem(64))
      {
         char1.chatFunction3 = function()
         {
            char1.sayFunction = function()
            {
               char.avatar.completeEvent("startedSpy");
               char.avatar.getItem(64);
               _root.pickedItem = 64;
               _root.popup("getcard.swf");
               char1.q3 = "What else can\nyou tell me?";
               char1.a3 = "One of the missing\nspies was last seen\non the docks.";
               char1.chatFunction3 = null;
               char1.sayFunction = null;
            };
         };
      }
      else if(spiesSaved == 1)
      {
         char1.interaction = "phrase";
         char1.talkyText = "Well done, but\nB.A.D. still has\ntwo of our spies.";
      }
      else if(spiesSaved == 2)
      {
         char1.interaction = "phrase";
         char1.talkyText = "There's still one\nmore spy to rescue.";
      }
      else if(spiesSaved == 3)
      {
         char1.interaction = "phrase";
         char1.talkyText = "Excellent work. Now\nfind a way into the\nB.A.D. control center\nand stop that satellite!";
      }
      else
      {
         char1.q3 = "What else can\nyou tell me?";
         char1.a3 = "One of the missing\nspies was last seen\non the docks.";
      }
   }
   if(!char.avatar.checkEvent("gotClue5"))
   {
      delete char6.onEnterFrame;
      loader6.unloadClip(char6);
   }
   if(!char.avatar.checkEvent("gotClue6"))
   {
      delete char7.onEnterFrame;
      loader7.unloadClip(char7);
   }
   if(!char.avatar.checkEvent("gotClue7"))
   {
      delete char8.onEnterFrame;
      loader8.unloadClip(char8);
   }
}
function init2()
{
   if(char.avatar.checkEvent("beatSpy") && !char.avatar.checkItem(1006))
   {
      _root.takeClick._visible = true;
      createEmptyMovieClip("panCheck", getNextHighestDepth());
      panCheck.wait = 0;
      panCheck.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait == 90)
         {
            delete this.onEnterFrame;
            char2.talkyText = "You've put an end to\nDirector D. and his\nevil plans. Our hair is\nsafe, thanks to you.";
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            useTargetControl = true;
            char.targetPlayer = char2;
            char2.targeted = true;
            char2.sayFunction = function()
            {
               char.avatar.getItem(1006);
               _root.pickedItem = 1006;
               _root.popup("congrats.swf");
               char2.sayFunction = null;
               _root.takeClick._visible = false;
               char2.talkyText = "We're going to need a new\ndirector. I think you're\nthe agent for the job.";
            };
         }
         else if(this.wait == 70)
         {
            panChar = char;
         }
         else if(this.wait == 10)
         {
            panChar = char5;
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5987163, "squint", 14, 1, 1, "tailor", "directorD", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(150, 150, 0, 0, "specific", 1, null, 12025416, 4796957, "squint", 14, 1, "SS", 34, "SS", "SS", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(200, 200, 0, 0, "specific", 0, null, 9528380, 0, "squint", 19, 1, "SS", 20, "SS", "SS", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createBackPlayer();
   char4.avatar.nextFrame();
   delete char4.onRollOver;
   delete char4.onRelease;
   delete char4.onPress;
   delete char4.onEnterFrame;
   char4.npc = true;
   char4.ground = char4._y;
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5987163, "squint", 14, 1, 1, "bald", "directorD", "SS", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(100, 100, 0, 0, "specific", 1, null, 7422498, 7422498, "squint", 15, 1, 1, "agentGuy", "agent2", 1, 1, 1, 1, "agentBelt");
   char6.avatar.nextFrame();
   char7.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 0, "squint", 15, 1, 1, "34", "tux", "SS", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char8.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 15383296, "squint", 10, "beautyMark", "funGlass3", "promHair", "promDress", 1, 1, 1, "necklace", 1);
   char8.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1922;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1990;
upLimit = 0;
downLimit = 1996;
roomName = "Spy Headquarters";
roomNo = 15;
hasItems = false;
cam.onEnterFrame = function()
{
   if(char._x < this._x - 50)
   {
      this.delX = char._x - this._x;
      this.delY = char._y - this._y;
      this.radians = Math.atan(this.delY / this.delX);
      this._rotation = 180 * this.radians / 3.141592653589793;
   }
};
cam.onRollOver = _root.useArrow;
cam.onRelease = function()
{
   _root.manualSay(char, "Looks like I'm\nbeing watched.");
};
overscreen._visible = false;
btnScreen.onRollOver = _root.useArrow;
btnScreen.onRelease = function()
{
   overscreen._visible = !overscreen._visible;
};
var charMatrix = new flash.geom.Matrix();
reflectionHeight = 76;
var charBitmap = new flash.display.BitmapData(rightLimit, reflectionHeight, true, 16777215);
charMatrix.translate(0, reflectionHeight - baseGround);
this.onEnterFrame = function()
{
   charBitmap.fillRect(charBitmap.rectangle, 16777215);
   createEmptyMovieClip("charReflect", 100);
   charReflect.attachBitmap(charBitmap, 1);
   charBitmap.draw(this, charMatrix);
   charReflect._y = baseGround + reflectionHeight;
   charReflect._yscale = -100;
   charReflect._alpha = 15;
   charReflect.setMask(maskReflect);
};
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numChars = 8;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
