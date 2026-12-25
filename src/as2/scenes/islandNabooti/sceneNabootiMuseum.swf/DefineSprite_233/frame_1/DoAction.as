function init()
{
   if(char.avatar.checkItem(1007))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thank you for helping\nme unlock the mystery\nof the totem!";
      char2.talkyText = "I can't believe that totem\nwas actually an alien spaceship!";
      bgVector.nextFrame();
      bitmapBackground();
   }
   else if(char.avatar.checkItem(75) && char.avatar.checkItem(77) && char.avatar.checkItem(73) && char.avatar.checkItem(71) && char.avatar.checkItem(74))
   {
      char1.interaction = "phrase";
      char1.talkyText = "You've found all the jewels!\nNow they must be placed\nin the correct positions.";
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "I have a few clues\nthat should help.");
         char1.sayFunction = function()
         {
            _root.popup("nabootitotem.swf");
         };
      };
   }
   else if(char.avatar.checkItem(70))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Return to me when you\nhave found the five missing\njewels. Good luck!";
   }
   else
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.interaction = "phrase";
            char1.sayFunction = function()
            {
               char1.interaction = "chat";
               char1.q1 = "";
               char1.q2 = "Yes! I'm in!";
               char1.a2 = "Wonderful!!! Take this map to\nthe pilot outside to begin\nyour quest. Good luck!";
               char1.q3 = "No, thank you.";
               char1.a3 = "Too bad. Let me know if\nyou change your mind.";
               _root.showChat(char);
               _root.loadChat(char1);
               char1.chatFunction2 = function()
               {
                  char1.sayFunction = function()
                  {
                     char.avatar.getItem(70);
                     _root.pickedItem = 70;
                     _root.popup("getcard.swf");
                     char1.interaction = "phrase";
                     char1.talkyText = "Return to me when you\nhave found the five missing\njewels. Good luck!";
                     char1.sayFunction = null;
                  };
               };
               char1.chatFunction3 = null;
               char1.sayFunction = null;
            };
            _root.showSay(char1, "We are looking for an\nadventurer to recover\nthe remaining jewels. Would\nyou be interested?");
         };
      };
      createEmptyMovieClip("checkTotem", getNextHighestDepth());
      checkTotem.onEnterFrame = function()
      {
         if(char._x > 1270 && char._y > 850)
         {
            this.wait = 0;
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            panChar = totemTarget;
            this.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait > 60)
               {
                  delete this.onEnterFrame;
                  panChar = char;
                  _root.takeClick._visible = false;
               }
            };
         }
      };
   }
}
function winGame()
{
   bgVector.nextFrame();
   bitmapBackground();
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for helping\nme unlock the mystery\nof the totem!";
   char2.talkyText = "I can't believe that totem\nwas actually an alien spaceship!";
   _root.takeClick._visible = true;
   _root.manualSay(char1, "Amazing!!! I never would have\nguessed that the jewels\nwere of alien origin!");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Thank you for\nyour help!");
      char1.sayFunction = function()
      {
         char.avatar.deleteItem(71);
         char.avatar.deleteItem(73);
         char.avatar.deleteItem(74);
         char.avatar.deleteItem(75);
         char.avatar.deleteItem(77);
         _root.takeClick._visible = false;
         char.avatar.getItem(1007);
         _root.pickedItem = 1007;
         _root.popup("congrats.swf");
         char1.sayFunction = null;
      };
   };
}
function bitmapBackground()
{
   bgVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
   bgVector._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 7821111, 2891798, "open", 18, 1, 1, "africanLady4", "africanLady4", 1, 1, 1, "africanLady4", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 14, 1, 1, "zuluGuy1", "bare", "zuluGuy1", 1, 1, "zuluGuy1", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1126;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2030;
upLimit = 0;
downLimit = 1154;
roomName = "Nabooti Museum";
roomNo = 121;
hasItems = false;
dogon.onRollOver = ekoi.onRollOver = bambara.onRollOver = congo.onRollOver = mangbetu.onRollOver = _root.useArrow;
dogon.onRelease = function()
{
   _root.manualSay(char, "Statue of the Dogon Tribe\nMali, West Africa");
};
ekoi.onRelease = function()
{
   _root.manualSay(char, "Mask of the Ekoi Tribe\nNigeria, West Africa");
};
bambara.onRelease = function()
{
   _root.manualSay(char, "Headdress of the Bambara Tribe\nMali, West Africa");
};
congo.onRelease = function()
{
   _root.manualSay(char, "Statue of the Congo Tribe\nCongo, Central Africa");
};
mangbetu.onRelease = function()
{
   _root.manualSay(char, "Instrument of the Mangbetu Tribe\nCameroon, Central Africa");
};
bitmapBackground();
var Chars = new Array();
numChars = 2;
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
