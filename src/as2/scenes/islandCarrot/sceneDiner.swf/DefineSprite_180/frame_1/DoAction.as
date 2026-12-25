function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Grazie tanto! Thank you\nfor bringing back business!";
      char1.avatar.mouthFrame = 15;
      char1.avatar.setParts();
      char2.a1 = "I sure do!";
      char2.a2 = "Things are going\nmuch better now!";
   }
   else
   {
      delete char3.onEnterFrame;
      loader3.unloadClip(char3);
      crossOuts._visible = false;
   }
   if(char.avatar.checkEvent("gotGlassMilk"))
   {
      char2.q3 = "Thanks for the milk.";
      char2.a3 = "No problem, honey.";
   }
   else if(char.avatar.checkItem(45))
   {
      char2.q3 = "<FONT COLOR='#015201'>Can you fill this\nbowl with milk?</FONT>";
      char2.a3 = "Sure!";
      char2.chatFunction3 = function()
      {
         char2.sayFunction = function()
         {
            char.avatar.completeEvent("gotGlassMilk");
            char.avatar.getItem(47);
            _root.pickedItem = 47;
            _root.popup("getcard.swf");
            char2.q3 = "Thanks for the milk.";
            char2.a3 = "No problem, honey.";
            char2.chatFunction3 = null;
            char2.sayFunction = null;
            char.avatar.deleteItem(45);
         };
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16046256, 5586989, "open", 14, "shadow2", 1, "dinerCook", 1, 2, 1, "spatula", "dinerCook", 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16766907, 15909120, "squint", 10, 1, 1, "dinerWaitress", "dinerWaitress", "dinerWaitress", 1, "pitcher", 1, "dinerWaitress");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 12025416, 0, "squint", 11, 1, 1, 39, 23, 9, 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 443;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1922;
upLimit = 0;
downLimit = 508;
roomName = "The Carrot King Diner";
roomNo = 82;
hasItems = false;
btnMissing.onRollOver = _root.useArrow;
btnMissing.onRelease = function()
{
   _root.popup("missing.swf", true);
};
btnDrink.onRollOver = _root.useArrow;
btnDrink.onRelease = function()
{
   char.clickClipTarget(drinkTarget);
   drinkTarget.targetFunction = function()
   {
      _root.popup("drinkmixer.swf", true);
   };
};
var charMatrix = new flash.geom.Matrix();
reflectionHeight = 41;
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
