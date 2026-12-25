function init()
{
   if(char.avatar.packFrame == "sponsorSpace")
   {
      char.avatar.packFrame = 1;
      char.avatar.setParts();
      char.flying = false;
   }
   if(char.avatar.facialFrame == "sponsorFLoops")
   {
      char.avatar.facialFrame = "sponsorFLoops2";
      char.avatar.setParts();
   }
   canCry = true;
   if(char.avatar.checkEvent("usedPotion"))
   {
      bubbles.nextFrame();
      usedPotion = true;
      char2.interaction = "phrase";
      char2.talkyText = "Thanks for your help! The fishing\nindustry is back in business!";
      delete booga.onEnterFrame;
      booga._visible = false;
      boogaWall.id = null;
   }
   if(char.avatar.checkItem(1002))
   {
      delete char1.onEnterFrame;
      delete char4.onEnterFrame;
      loader1.unloadClip(char1);
      loader4.unloadClip(char4);
      char3._x = 550;
      char3.targetX = 550;
      char3.Static = false;
      char3.maxLeft = 450;
      char3.maxRight = 650;
      char3.talkyText = "It's good to be\nback. Thanks again!";
   }
   else if(char.avatar.checkEvent("savedBoy"))
   {
      char3.followPlayer(char);
      char4.followPlayer(char3);
      char1.avatar.mouthFrame = 6;
      char1.avatar.setParts();
      canCry = false;
      char1.interaction = "phrase";
      char1.talkyText = "You've saved my son! Thank you!\nThank you! Thank you!";
      char1.sayFunction = function()
      {
         char3.following = false;
         char4.following = false;
         char1.sayFunction = null;
         char3.sayFunction = function()
         {
            item = 1002;
            char.avatar.getItem(item);
            _root.pickedItem = item;
            _root.popup("congrats.swf");
            char3.sayFunction = null;
            char3.talkyText = "Thanks again!";
            char1.talkyText = "Thank you for\nsaving my son!";
            char4.talkyText = "Well, back to\nschool I guess.";
            _root.takeClick._visible = false;
         };
         _root.showSay(char3, "Well done my friend! Here,\ntake this gold medallion.");
      };
      this.createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x < 858)
         {
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            char.targetPlayer = char1;
            useTargetControl = true;
            char1.targeted = true;
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      delete char3.onEnterFrame;
      delete char4.onEnterFrame;
      loader3.unloadClip(char3);
      loader4.unloadClip(char4);
   }
   if(char.avatar.checkItem(11))
   {
      char5.talkyText = "You'll look like a native\nislander with that skirt!";
   }
   else
   {
      char5.sayFunction = function()
      {
         item = 11;
         char.avatar.getItem(item);
         _root.pickedItem = item;
         _root.popup("getcard.swf");
         char5.talkyText = "You'll look like a native\nislander with that skirt!";
         char5.sayFunction = null;
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, norm, 14194002, 5912084, "open", 2, 1, 1, 40, "distressedMom", "distressedMom", 1, "distressedMom");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(100, 200, 0, 0, "specific", 1, norm, 16768401, 10319646, "squint", "fisherman", "beardShort1", 1, "fisherman", "fisherman", "fisherman", 1, "fisherman");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, norm, 14851698, 14803425, "squint", "oldExplorer", "beardLong", 1, "oldExplorer", "explorer", "explorer", "explorer", "oldExplorer");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, norm, 14194002, 5912084, "open", 12, 1, 1, 10, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, norm, 15984771, 12214051, "squint", 15, "shadow1", 3, 1, 15, 13, 1, 1, 1, "grass");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 900;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4170;
upLimit = 0;
downLimit = 756;
roomName = "Booga Bay";
roomNo = 21;
hasItems = false;
btnCannon.onRollOver = _root.useArrow;
btnCannon.onPress = function()
{
   _root.popup("sharkcannon.swf");
};
this.createEmptyMovieClip("cryTimer", this.getNextHighestDepth());
cryTimer.onEnterFrame = function()
{
   if(Math.random() * 31 * 3 < 1 && !char1.engaged && canCry)
   {
      char1.action("cry");
   }
};
_root.makeBackground();
_root.makeBackdrop();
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
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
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
