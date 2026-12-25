stop();
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
createEmptyMovieClip("bg", 1);
bg._x = bgVector._x;
bg._y = bgVector._y;
bg.attachBitmap(bgBitmap, 1, "never", true);
bgBitmap.draw(bgVector);
bgVector._visible = false;
head.swapDepths(2);
