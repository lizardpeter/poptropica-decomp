function loadCameraOverlay()
{
   function movieLoaded(mc)
   {
      loader.removeListener(listener);
      delete loader;
      delete this.onLoadInit;
      cameraOverlay._visible = false;
   }
   var loader = new MovieClipLoader();
   var listener = new Object();
   loader.addListener(listener);
   listener.onLoadInit = movieLoaded;
   cameraOverlay = _root.createEmptyMovieClip("cameraOverlayMC", _root.navDepth + 10);
   loader.loadClip("scenes/islandBacklot/assets/cameraOverlay.swf", cameraOverlay);
}
function showCameraOverlay()
{
   _root.pointer._visible = false;
   cameraOverlay._visible = true;
   startTracker();
}
function hideCameraOverlay()
{
   _root.pointer._visible = true;
   cameraOverlay._visible = false;
   delete tracker_mc.onEnterFrame;
   tracker_mc._x = 1700;
   tracker_mc._y = 1110;
}
function startTracker()
{
   panChar = tracker_mc;
   var _loc2_ = 0;
   tracker_mc.onEnterFrame = function()
   {
      this._x = this._parent._xmouse;
      this._y = this._parent._ymouse;
   };
}
var cameraOverlay;
loadCameraOverlay();
var gScene = new Soundstage1(_root.camera, _root);
