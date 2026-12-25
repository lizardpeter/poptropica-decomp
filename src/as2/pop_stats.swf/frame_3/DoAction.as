function initChars()
{
   char.createBackPlayer();
   char.avatar.lineWidth = 4;
   char.avatar.nextFrame();
   char.nextFrame();
   char._xscale *= -1;
   newsLoader.load("news.txt");
}
stop();
delete stats_char.onRollOver;
delete stats_char.onPress;
delete stats_char.onEnterFrame;
baseGround = char._y;
gravity = 1.5;
com.poptropica.models.PopModelConst.__get__gameplayMC().popupBack.btnClose.onRollOver = arrowPointer;
bg.onRollOver = arrowPointer;
var Chars = new Array(char, storeClip);
var newsArray = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
loader.loadClip("framework/sections/stats/assets/poptropica_store.swf", storeClip);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
      delete loader;
      initChars();
   }
   else
   {
      for(_loc2_ = Chars.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(Chars[_loc2_].loadingFinished)
         {
            Chars.splice(_loc2_, 1);
         }
      }
   }
};
var newsLoader = new LoadVars();
var sender = new LoadVars();
newsLoader.onLoad = function(success) /*: 8 7 */
{
   if(success)
   {
      _loc5_ = this.news.split(";");
      _loc6_ = _loc5_.length;
      for(_loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
      {
         _loc3_ = _loc5_[_loc2_].split("|");
         newsArray.push({news: _loc3_[0], sort_date: _loc3_[1]});
      }
   }
   nextFrame();
};
