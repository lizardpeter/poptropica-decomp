function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkEvent("returnedSunstone") && char.avatar.checkEvent("returnedVase") && char.avatar.checkEvent("returnedNotebook") && char.avatar.checkEvent("returnedDeclaration") && char.avatar.checkEvent("returnedPhonograph") && char.avatar.checkEvent("returnedGoggles") && char.avatar.checkEvent("returnedSalt") && char.avatar.checkEvent("returnedMedal") && char.avatar.checkEvent("returnedBowl") && char.avatar.checkEvent("returnedStatuette") && char.avatar.checkEvent("returnedAmulet"))
   {
      completed = true;
      redLight._visible = false;
      doorHit.desc = ["Future", 200, 3350];
      char1.avatar.mouthFrame = 9;
      char1.setParts();
      if(char.avatar.checkItem(1003))
      {
         char1.talkyText = "You did it! Time\nhas been restored!";
         char2.interaction = "phrase";
         char2.talkyText = "Thank you! The future\nis looking bright!";
      }
      else
      {
         char1.talkyText = "It appears that you've repaired\nthe past! Now travel to\nthe future to make sure!";
      }
      char1.sayFunction = function()
      {
         char1.action("proud");
      };
   }
   else if(!char.avatar.checkItem(35))
   {
      char1.talkyText = "Please help us! A malfunction\nhas mixed up the past and\nnow the future is in peril!";
      char1.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            char1.talkyText = "That printout will\nexplain everything.\nWe're counting on you!";
            char.avatar.getItem(35);
            _root.pickedItem = 35;
            _root.popup("getcard.swf");
            char1.sayFunction = null;
         };
         _root.showSay(char1, "This printout will explain\nwhat we need you to do.");
      };
      createEmptyMovieClip("griefCheck", getNextHighestDepth());
      griefCheck.onEnterFrame = function()
      {
         if(Math.random() * 31 * 2 < 1 && !char1.engaged && !completed && !pausedGame)
         {
            if(Math.random() < 0.5)
            {
               char1.action("grief");
            }
            else
            {
               char1.action("cry");
            }
         }
      };
   }
}
function startMachine()
{
   doorGlow.play();
   doorHit._visible = true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, norm, 16769649, 13787697, "open", 10, 1, 4, 42, "rat", "bartholdi", 1, 1, "apron");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 13342537, 4732712, "open", "fisherman", 1, "explorer", 44, "van", "bartholdi", 1, 1, "apron");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1275;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2000;
upLimit = 0;
downLimit = 1300;
roomName = "Pendulums Lab";
roomNo = 56;
hasItems = false;
doorHit._visible = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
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
