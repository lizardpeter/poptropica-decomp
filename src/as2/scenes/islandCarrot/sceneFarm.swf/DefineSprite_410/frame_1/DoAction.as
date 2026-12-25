function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      l1._visible = l2._visible = l3._visible = false;
      bgVector.nextFrame();
      bdVector.nextFrame();
      bitmapBackground();
      char1.talkyText = "Now that the carrots aren't\ndisappearing, I can make this\ninto a great farm once again!";
      char1.avatar.mouthFrame = 12;
      char1.avatar.setParts();
      delete c1.onEnterFrame;
      delete c2.onEnterFrame;
      char3.avatar.gotoAndPlay("hammer");
      signHit._visible = false;
      signHit.id = null;
   }
   else
   {
      b1._visible = b2._visible = false;
      delete char3.onEnterFrame;
      loader3.unloadClip(char3);
      for(i = 1; i <= 4; i++)
      {
         this["s" + i]._visible = false;
      }
   }
}
function init2()
{
   if(char.avatar.checkEvent("gotCat") && !char.avatar.checkEvent("returnedCat"))
   {
      char2.followPlayer(char);
      char2._x = char._x;
      char2._y = char._y;
      char2.ground = char.ground;
   }
   else
   {
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
}
function bitmapBackground()
{
   bgVector._visible = true;
   bdVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16046256, 5586989, "open", "scuba", "beardShort2", 1, "farmer", "farmer", 1, 1, "pitchfork");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 12562059, 12562059, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char2.avatar.nextFrame();
   char2._xscale = char2._yscale = char2.charScale = 80;
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 16769649, 0, "open", 9, 1, 1, 29, 19, 14, 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3539;
upLimit = 0;
downLimit = 1170;
roomName = "Carrot Farm";
roomNo = 70;
hasItems = false;
chimney.onEnterFrame = function()
{
   if(char.vSpeed >= 0 && this.getDepth() < char.getDepth())
   {
      this.swapDepths(char);
   }
   else if(char.vSpeed < 0 && this.getDepth() > char.getDepth())
   {
      this.swapDepths(char);
   }
};
bitmapBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("creature.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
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
