pad = 12;
w = rocketHolder._width + pad;
h = rocketHolder._height + pad;
var translateMatrix = new flash.geom.Matrix();
var rocketBitmap = new flash.display.BitmapData(w, h, true, 16777215);
this.createEmptyMovieClip("rocketClip", 1);
translateMatrix.translate(w / 2, h);
rocketBitmap.draw(rocketHolder, translateMatrix);
rocketClip.attachBitmap(rocketBitmap, this.getNextHighestDepth());
rocketClip._x = -w / 2;
rocketClip._y = -h;
rocketHolder._visible = false;
if(resetting)
{
   _root.popupClip.closeGame();
}
else
{
   _root.nextFrame();
}
