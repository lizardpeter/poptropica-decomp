scene = _root.camera.scene;
_root.popupBack.btnClose._visible = false;
if(scene.zoomTarget)
{
   zoomTarget = scene.zoomTarget;
}
else
{
   zoomTarget = scene.bgVector;
}
scene.zoomTarget = null;
padding = 30;
w = 640 - padding * 2;
h = 480 - padding * 2;
scaleFactor = 10;
zoomWidth = scaleFactor * scene.zoomArea._width;
zoomHeight = scaleFactor * scene.zoomArea._height;
if(zoomWidth > w)
{
   scaleFactorChange = w / zoomWidth;
   scaleFactor *= scaleFactorChange;
   zoomWidth *= scaleFactorChange;
   zoomHeight *= scaleFactorChange;
}
if(zoomHeight > h)
{
   scaleFactorChange = h / zoomHeight;
   scaleFactor *= scaleFactorChange;
   zoomWidth *= scaleFactorChange;
   zoomHeight *= scaleFactorChange;
}
zoomMatrix = new flash.geom.Matrix();
zoomBitmap = new flash.display.BitmapData(zoomWidth, zoomHeight, false, 4294967295.0);
createEmptyMovieClip("zoomClip", getNextHighestDepth());
zoomClip.attachBitmap(zoomBitmap, 1);
zoomMatrix.translate(-scene.zoomArea._x, -scene.zoomArea._y);
zoomMatrix.scale(scaleFactor, scaleFactor);
zoomBitmap.draw(zoomTarget, zoomMatrix);
zoomClip._x = (640 - zoomWidth) / 2;
zoomClip._y = (480 - zoomHeight) / 2;
zoomClip.onRollOver = function()
{
   _root.pointer.gotoAndStop("magnify");
};
zoomClip.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
zoomClip.onRelease = function()
{
   _root.closePopup();
};
