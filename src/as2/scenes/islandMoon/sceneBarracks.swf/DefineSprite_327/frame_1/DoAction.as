function init()
{
   _root.trc("initting pressure chamber");
   loader.loadClip("char.swf", char);
   this.onEnterFrame = function()
   {
      if(char.loadingFinished)
      {
         delete this.onEnterFrame;
         initChars();
      }
   };
}
function initChars()
{
   var _loc3_ = _parent._parent.char.avatar.getLook();
   var _loc4_ = _loc3_.split(",");
   char.avatar.setLook(_loc4_);
   char.avatar.nextFrame();
   char.nextFrame();
   _root.trc("char initted");
}
stop();
var loader = new MovieClipLoader();
