function init()
{
   if(char.avatar.facialFrame == "chefBAD")
   {
      hatOn();
   }
   else
   {
      hatOff();
   }
   createEmptyMovieClip("talkCheck", getNextHighestDepth(), getNextHighestDepth());
   talkCheck.onEnterFrame = function()
   {
      if(!char1.engaged)
      {
         if(Math.random() * 60 < 1)
         {
            char1.avatar.head.mouth.gotoAndStop("talk");
            char1.avatar.head.eyes.pupils.gotoAndStop(2);
            char2.avatar.head.eyes.pupils.gotoAndStop(2);
         }
         if(Math.random() * 60 < 1)
         {
            char1.avatar.head.mouth.gotoAndStop(char1.avatar.mouthFrame);
            char1.avatar.head.eyes.pupils.gotoAndStop(1);
            char2.avatar.head.eyes.pupils.gotoAndStop(1);
         }
      }
      if(!char2.engaged)
      {
         if(Math.random() * 120 < 1)
         {
            char2.action("laugh");
         }
      }
   };
   if(char.avatar.checkItem(65))
   {
      char4.interaction = "phrase";
      char4.talkyText = "Congratulations!\nYou're now a chef.";
   }
   else
   {
      char4.chatFunction3 = function()
      {
         char4.sayFunction = function()
         {
            _root.manualSay(char4, "A good chef must\nhave a good memory.");
            char4.sayFunction = function()
            {
               char4.sayFunction = null;
               _root.popup("spycook.swf", true);
            };
         };
      };
   }
}
function init2()
{
   if(char.avatar.facialFrame == "chameleon" || char.avatar.overshirtFrame == "grappleTie" || char.avatar.facialFrame == "laserVision")
   {
      _root.takeClick._visible = true;
      _root.manualSay(char3, "I'm sorry, but we\ndon't allow spy gear\nin our restaurant.");
      char3.sayFunction = function()
      {
         char3.sayFunction = null;
         if(char.avatar.facialFrame == "chameleon" || char.avatar.facialFrame == "laserVision")
         {
            char.avatar.facialFrame = 1;
         }
         char.avatar.overshirtFrame = 1;
         char.avatar.overpantsFrame = 1;
         char.action("pop");
         char.avatar.setParts();
         char.avatar.savePartsToSO();
         _root.takeClick._visible = false;
      };
   }
}
function loseCook()
{
   _root.manualSay(char4, "Sorry, I don't\nthink you've got\nwhat it takes.");
}
function winCook()
{
   hatOn();
   _root.takeClick._visible = true;
   _root.manualSay(char4, "Very good!\nYou're hired!");
   char4.sayFunction = function()
   {
      char4.sayFunction = null;
      char.avatar.getItem(65);
      _root.pickedItem = 65;
      _root.popup("getcard.swf");
      getFunction = function()
      {
         getFunction = null;
         char.avatar.facialFrame = "chefBAD";
         char.action("pop");
         char.avatar.setParts();
         char.avatar.savePartsToSO();
         char4.interaction = "phrase";
         char4.talkyText = "Congratulations!\nYou're now a chef.";
         _root.takeClick._visible = false;
      };
   };
}
function hatOn()
{
   if(!isWaiter)
   {
      isWaiter = true;
      if(char.avatar.checkItem(66))
      {
         char1.talkyText = "I'm fine. Go away.";
      }
      else
      {
         char1.talkyText = "Ah, chef. Please\nfill up my glass.";
         char1.sayFunction = function()
         {
            glass._visible = false;
            char.avatar.getItem(66);
            _root.pickedItem = 66;
            _root.popup("getcard.swf");
            startCheckPos();
            char1.talkyText = "Hurry up with\nmy drink!";
            char1.sayFunction = null;
            char1.targetFunction = function()
            {
               _root.takeClick._visible = false;
            };
            getFunction = function()
            {
               char.avatar.loadPart("item", "wineglass");
               char.avatar.itemFrame = "wineglass";
               getFunction = null;
            };
         };
      }
      char2.talkyText = "I don't need\nanything, thank you.";
      char3.talkyText = "You must be\nthe new chef.";
      char5.talkyText = "Boss won't let\nme order anything.";
      char6.talkyText = "I'm not here to eat.";
   }
}
function hatOff()
{
   char1.talkyText = "You're not the chef.\nDon't bother me.";
   char2.talkyText = "Excuse me, I'm\nbusy right now.";
   char3.talkyText = "Welcome to the Bistro.";
   char5.talkyText = "Boss will only be\nserved by the chef.";
   char6.talkyText = "Boss only trusts\nthe chef.";
}
function startCheckPos()
{
   createEmptyMovieClip("checkPos", getNextHighestDepth(), getNextHighestDepth());
   checkPos.onEnterFrame = function()
   {
      if(char._x < char1._x && char._x > 900 && char._y > 600)
      {
         _root.takeClick._visible = true;
         char.tracking = true;
         useTargetControl = true;
         char.targetPlayer = char1;
         char1.targeted = true;
         char1.engaged = false;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 13200709, "squint", "rat", "mustache1", 1, "bald", "tux", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char1.avatar.meanEyes();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 11304254, 0, "squint", 18, 1, "funGlass3", "promHair", "promDress", 1, 1, 1, "necklace", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 7687718, 0, "squint", 16, 1, 1, "34", "tux", "SS", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 16046256, 5586989, "open", 14, "shadow2", "chefBAD", 35, 1, 2, 1, "voodoo", "dinerCook", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 5586989, "squint", "skiMask", 1, 1, "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent2");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char5.avatar.meanEyes();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "squint", "prisoner4", "shadow2", 1, "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent1");
   char6.avatar.nextFrame();
   char6.avatar.meanEyes();
   _root.nextFrame();
}
baseGround = 1010;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2725;
upLimit = 0;
downLimit = 1073;
roomName = "The BAD Bistro";
roomNo = 36;
hasItems = false;
Bubble.onEnterFrame = function()
{
   bubble = this.duplicateMovieClip("bubble" + getNextHighestDepth(), getNextHighestDepth());
   bubble._x += Math.random() * 40 - 20;
   bubble._y += Math.random() * 6 - 3;
   bubble._alpha = 100;
   bubble._xscale = bubble._yscale = 0;
   bubble.onEnterFrame = function()
   {
      if(this._xscale < 99)
      {
         this._xscale = this._yscale += (100 - this._xscale) / 4;
      }
      else
      {
         this.removeMovieClip();
      }
   };
};
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numChars = 6;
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
