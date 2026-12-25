function init()
{
   btnFilter = new flash.filters.GlowFilter(365127, 0.5, 8, 8, 2, 3);
   var me = this;
   btnEye.onRelease = function()
   {
      me.startEye();
   };
   btnRestart.onRollOver = btnEye.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
      this.filters = [btnFilter];
   };
   btnRestart.onRelease = doRestart;
   btnEye.onRollOut = btnRestart.onRollOut = function()
   {
      this.filters = [];
   };
}
function doRestart()
{
   _root.camera.scene.char.loadScene("TrashCan");
}
function startEye()
{
   eyeMask = this.attachMovie("EyeMask", "NEM", 10);
   eyeMask.onPress = eyeMask.onRelease = endEye;
   eyeMask._alpha = 0;
   eyeMask.onEnterFrame = eyeFadeIn;
   eyeMask.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   eye = _root.camera.scene.createEmptyMovieClip("eye", _root.camera.scene.getNextHighestDepth());
   eye._x = _root.camera.scene.char._x;
   eye._y = _root.camera.scene.char._y;
   _root.camera.scene.panChar = eye;
}
function moveEye()
{
   this._x += (_root.camera._xmouse - this._x) / 4;
   this._y += (_root.camera._ymouse - this._y) / 4;
}
function endEye()
{
   _root.camera.scene.panChar = _root.camera.scene.char;
   eye.removeMovieClip();
   eyeMask.onEnterFrame = eyeFadeOut;
}
function eyeFadeIn()
{
   this._alpha += (100 - this._alpha) / 6;
   if(Math.abs(100 - this._alpha) <= 2)
   {
      this._alpha = 100;
      delete this.onEnterFrame;
      eye.onEnterFrame = moveEye;
   }
}
function eyeFadeOut()
{
   this._alpha += -this._alpha / 6;
   if(this._alpha <= 2)
   {
      this.removeMovieClip();
   }
}
var btnFilter;
init();
