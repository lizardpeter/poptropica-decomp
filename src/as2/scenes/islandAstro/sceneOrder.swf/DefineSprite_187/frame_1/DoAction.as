function init()
{
   if(char.avatar.checkItem(126))
   {
      char5.talkyText = "I hope you find a\nuse for that key.";
   }
   else
   {
      char5.sayFunction = function()
      {
         char5.sayFunction = null;
         char.avatar.getItem(126);
         _root.pickedItem = 126;
         _root.popup("getcard.swf");
         char5.talkyText = "I hope you find a\nuse for that key.";
      };
   }
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Mordred's mind became\ntwisted, but his original\nvision lives on in us.";
      char2.talkyText = "Now we follow\nthe princess!";
      char3.talkyText = "Long live the princess!";
      char4.talkyText = "Mordred has failed us,\nbut the princess will\nshow us the way.";
      char5.talkyText = "I never really believed\nthis stuff, I just\nwanted the cool outfit!";
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 6710886, "open", 1, "beardShort1", "astroCult", 1, "astroCult", "astroCult", 1, 1, "astroCult", "astroCult");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16777215, 0, "squint", 18, "gothGirl", "astroCult", 1, "astroCult", "astroCult", 1, 1, "astroCult", "astroCult");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 15257772, 14254626, "open", "teethGrin2", "freckles", "astroCult", 1, "astroCult", "astroCult", 1, 1, "astroCult", "astroCult");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 16773299, 16777215, "squint", "sponsorPinoPino", "wrinkles", "astroCult", 1, "astroCult", "astroCult", 1, 1, "astroCult", "astroCult");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 4338204, "open", "fastFood", "acne", "astroCult", 1, "astroCult", "astroCult", 1, 1, "astroCult", "astroCult");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 476;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1276;
upLimit = 0;
downLimit = 545;
roomName = "Mordred's Disciples";
roomNo = 186;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
numChars = 5;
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
