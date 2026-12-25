function init()
{
   planeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "FLY";
   };
   planeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   planeHit.targetFunction = function()
   {
      _root.popup("nabootimap.swf", false);
   };
   if(char.avatar.checkItem(85))
   {
      char2.interaction = "phrase";
      char2.talkyText = "I've got the photos\nI need, but you're\nwelcome to take more!";
      char2.sayFunction = function()
      {
         _root.popup("nabootisafari.swf", false);
      };
   }
   else
   {
      char2.targetFunction = function()
      {
         char2.sayFunction = null;
         char2.chatFunction3 = function()
         {
            char2.sayFunction = function()
            {
               if(char.avatar.checkItem(83))
               {
                  _root.manualSay(char2, "Come on, I'll take\nyou to a good spot!");
                  char2.sayFunction = function()
                  {
                     _root.popup("nabootisafari.swf", false);
                     char2.sayFunction = null;
                  };
               }
               else
               {
                  _root.manualSay(char2, "But you'll need\na camera before\nyou can help.");
                  char2.sayFunction = null;
               }
            };
         };
      };
   }
}
function win()
{
   _root.takeClick._visible = true;
   _root.manualSay(char2, "Wow! These photos\nlook great!");
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "I wish I had\nmoney to pay you.");
      char2.sayFunction = function()
      {
         _root.manualSay(char2, "But perhaps you'd\nbe interested in\nmy old work hat.");
         char2.sayFunction = function()
         {
            char.avatar.getItem(85);
            _root.pickedItem = 85;
            _root.popup("getcard.swf");
            char2.interaction = "phrase";
            char2.talkyText = "I've got the photos\nI need, but you're\nwelcome to take more!";
            char2.targetFunction = null;
            char2.sayFunction = function()
            {
               _root.popup("nabootisafari.swf", false);
            };
            _root.takeClick._visible = false;
         };
      };
   };
}
function lose()
{
   _root.manualSay(char2, "Hmm, that's not quite\nwhat I had in mind.");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "open", "greekWiseGuy", "goat4", 1, "swaziGuy2", "sponsorCTC", "sponsorCTCguy", 1, 1, "swaziGuy1", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 853;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2683;
upLimit = 0;
downLimit = 900;
roomName = "Safari";
roomNo = 129;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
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
