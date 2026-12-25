function initChars()
{
   char.createNPC(0,0,0,0,"specific",1,null,7821111,2891798,"open",18,"africanPaint1",1,"africanLady1","africanLady1","africanLady1",1,1,"africanLady1",1);
   char.avatar.nextFrame();
   nextFrame();
}
basket._visible = false;
char = basket.char;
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
