function loadChars()
{
   this.char = bike.body.slope.char;
   this.char1 = badguy.body.slope.char;
   var Chars = new Array();
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf", char);
   Chars.push(char);
   _loc3_.loadClip("char.swf", char1);
   Chars.push(char1);
   _loc3_.loadClip("char.swf", mime);
   Chars.push(mime);
   this.createEmptyMovieClip("loadCheck", 1);
   loadCheck.onEnterFrame = function()
   {
      if(Chars.length <= 0)
      {
         this.removeMovieClip();
         initChars();
         return;
      }
      for(var _loc2_ = Chars.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(Chars[_loc2_].loadingFinished)
         {
            Chars.splice(_loc2_, 1);
         }
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, undefined, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char1.avatar.nextFrame();
   mime.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 7159843, "open", "rat", "mime", 1, "mime1", "mime", "SS", 1, 1, 1, 1);
   mime.avatar.nextFrame();
   Math.random() > 0.5 ? (mime._xscale = 100) : (mime._xscale = -100);
   mime.used = false;
   nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
loadChars();
stop();
