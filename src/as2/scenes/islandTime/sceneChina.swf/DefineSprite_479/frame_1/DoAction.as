function init()
{
   char.avatar.hideObtainedItems();
   char2.avatar.gotoAndPlay("sit");
   char2.sayFunction = function()
   {
      _root.popup("mahjong.swf", true);
   };
   if(char.avatar.checkEvent("gotAmulet"))
   {
      char2.talkyText = "You've already won the\namulet, but you can play\nagain if you'd like.";
      char2.avatar.overshirtFrame = 1;
      char2.avatar.setParts();
   }
   if(char.avatar.checkItem(27))
   {
      char1.q3 = "<FONT COLOR='#015201'>I have the stone bowl!</FONT>";
      char1.a3 = "Thank you! Now I'll\nbe ready to send smoke\nsignals when needed.";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(27);
            char.avatar.completeEvent("returnedBowl");
            _root.pickedItem = 27;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.action("celebrate");
               bowl.nextFrame();
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "phrase";
            char1.talkyText = "Thank you! Now I'll\nbe ready to send smoke\nsignals when needed.";
            char1.sayFunction = null;
            char1.avatar.mouthFrame = 6;
            char1.avatar.setParts();
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedBowl"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thank you! Now I'll\nbe ready to send smoke\nsignals when needed.";
      bowl.nextFrame();
      char1.avatar.mouthFrame = 6;
      char1.avatar.setParts();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 1, norm, 16771210, 3355443, "squint", 2, "goat1", "chineseWarrior", "chineseWarrior", "chineseWarrior", "chineseWarrior", 1, 1, 1, "chineseWarrior");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 16771210, 6710886, "squint", "rat", "goat2", 1, "chineseWiseGuy", "chineseWiseGuy", "chineseWiseGuy", 1, 1, "amulet");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 3355443, "squint", "rat", "goat1", 1, "chineseArtist", "chineseArtist", "chineseArtist", 1, "mallet", 1, "chineseArtist");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, norm, 16771210, 0, "squint", 2, 1, 1, "chinesePeasant", "chinesePeasant", "chinesePeasant", 1, "chineseShovel", 1, "chinesePeasant");
   char4.avatar.nextFrame();
   _root.nextFrame();
}
stop();
baseGround = 1658;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3417;
upLimit = 0;
downLimit = 1686;
roomName = "Great Wall of China";
roomNo = 41;
hasItems = false;
brickWait = 0;
brickCount = 3000;
brickRef.onEnterFrame = function()
{
   brickWait++;
   if(brickWait > 62 && char._y > 1000 && char._y < 1470)
   {
      brickWait = 0;
      brickCount++;
      brick = this.duplicateMovieClip("brick" + brickCOunt, brickCount);
      brick.spin = Math.random() * 10 - 5;
      brick._x = 2213;
      brick._y = 746;
      brick.velY = 0;
      brick.onEnterFrame = function()
      {
         if(this.velY + 1.5 < 30)
         {
            this.velY += 1.5;
         }
         this._y += this.velY;
         this._rotation += this.spin;
         if(this._y > downLimit + 100)
         {
            this.removeMovieClip();
         }
      };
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
