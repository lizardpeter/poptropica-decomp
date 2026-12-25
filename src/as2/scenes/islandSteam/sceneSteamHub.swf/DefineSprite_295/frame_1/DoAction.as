createEmptyMovieClip("bm", 1);
bm._x = vectorArt._x;
bm._y = vectorArt._y;
var bmd = new flash.display.BitmapData(vectorArt._width + 10, vectorArt._height + 10, true, 16777215);
bm.attachBitmap(bmd, bm.getNextHighestDepth());
bmd.draw(vectorArt);
vectorArt._visible = false;
