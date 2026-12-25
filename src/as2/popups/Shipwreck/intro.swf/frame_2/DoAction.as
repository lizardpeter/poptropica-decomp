camera = _root.camera;
scene = camera.scene;
scene.bd._x = scene.bd._y = 0;
scaleFactor = 480 / scene.downLimit;
var cameraBitmap = new flash.display.BitmapData(640, 480, false, 4294967295.0);
createEmptyMovieClip("cameraPaused", 1);
cameraPaused.attachBitmap(cameraBitmap, 1, "auto", true);
var translateMatrix = new flash.geom.Matrix();
translateMatrix.scale(scaleFactor, scaleFactor);
translateMatrix.translate(-200, 0);
cameraBitmap.draw(camera, translateMatrix);
instructions.swapDepths(cameraPaused);
cameraPaused.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
instructions.btnStart.onRollOver = _root.useArrow;
instructions.btnStart.onRelease = function()
{
   _root.closePopup();
};
