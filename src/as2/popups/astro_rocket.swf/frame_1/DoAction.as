function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
stop();
_root.useArrow();
var cookie = _root.camera.scene.char.avatar.FunBrain_so.data;
btnClose.onRelease = function()
{
   _root.camera.scene.char.avatar.setUserField("rocket", cookie.userData.rocket);
   _root.camera.scene.resetRocket();
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
};
btnClose.onRollOver = _root.useArrow;
var ship;
var mclListener = new Object();
mclListener.parRef = this;
mclListener.onLoadInit = function(target_mc)
{
   ship = target_mc;
   gotoAndStop(2);
};
var loader = new MovieClipLoader();
loader.addListener(mclListener);
if(_root == this)
{
   loader.loadClip("astro_ship.swf", ship_mc);
}
else
{
   loader.loadClip(_root.flashPrefix + "popups/astro_ship.swf", ship_mc);
}
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
