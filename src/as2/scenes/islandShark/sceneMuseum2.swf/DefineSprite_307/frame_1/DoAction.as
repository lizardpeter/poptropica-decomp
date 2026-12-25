function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300, 300, 0, 0, "specific", 1, norm, 16705078, 0, "squint", "shark", 1, "shark", "shark", "shark", 1, "shark", "fish");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 834;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1058;
upLimit = 0;
downLimit = 866;
roomName = "The Shark Museum";
roomNo = 25;
hasItems = false;
btnJournal.onRollOver = _root.useArrow;
btnJournal.onPress = function()
{
   _root.popup("sharkjournal.swf", true);
};
btnFacts.onRollOver = _root.useArrow;
btnFacts.onPress = function()
{
   _root.popup("sharkfacts.swf", true);
};
btnChart.onRollOver = _root.useArrow;
btnChart.onPress = function()
{
   _root.popup("sharkchart.swf", true);
};
btnTooth.onRollOver = _root.useArrow;
btnTooth.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "That is one massive tooth!");
};
btnFish.onRollOver = _root.useArrow;
btnFish.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "That's typical shark food.");
};
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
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
