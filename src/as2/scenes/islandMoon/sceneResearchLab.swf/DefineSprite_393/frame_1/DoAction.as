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
   var _loc3_ = _parent.char.avatar.getLook();
   _root.trc("lookString:" + _loc3_);
   var _loc4_ = _loc3_.split(",");
   char.avatar.setLook(_loc4_);
   char.avatar.nextFrame();
   char.nextFrame();
   _root.trc("char initted");
}
function CheckEyes() /*: 4 */
{
   char._xscale = _root.camera.scene.char._xscale;
   var _loc2_ = undefined;
   switch(_root.camera.scene.char.avatar.FunBrain_so.data.MOON_eyeColor)
   {
      case 1:
         _loc2_ = 11356758;
         break;
      case 2:
         _loc2_ = 11366436;
         break;
      case 3:
         _loc2_ = 0;
         break;
      case 4:
         _loc2_ = 6004322;
         break;
      case 5:
         _loc2_ = 5992665;
         break;
      case 6:
         _loc2_ = 9785049;
         break;
   }
   com.greensock.TweenLite.to(char.avatar.head.eyes.pupils, 0, {tint: _loc2_});
}
stop();
var loader = new MovieClipLoader();
