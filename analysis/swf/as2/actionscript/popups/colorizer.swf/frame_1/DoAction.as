function colorHair(newColor)
{
   char.avatar.hairColor = newColor;
   char.avatar.setParts();
   char.action("pop");
}
function colorSkin(newColor)
{
   char.avatar.skinColor = newColor;
   rgb = char.avatar.hexToRgb(char.avatar.skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   char.avatar.lineColor = char.avatar.rgbToHex(red,green,blue);
   char.avatar.setParts();
   char.action("pop");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.lineWidth = 4;
   char.avatar.nextFrame();
   char.nextFrame();
   play();
}
stop();
baseGround = char._y;
gravity = 1.5;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
