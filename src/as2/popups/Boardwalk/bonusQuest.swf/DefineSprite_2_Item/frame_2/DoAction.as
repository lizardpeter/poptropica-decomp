var translateMatrix = new flash.geom.Matrix();
var cardBitmap = new flash.display.BitmapData(280, 400, false, 16777215);
this.createEmptyMovieClip("cardClip", this.getNextHighestDepth());
translateMatrix.translate(140, 200);
cardBitmap.draw(container, translateMatrix);
cardClip.attachBitmap(cardBitmap, this.getNextHighestDepth());
cardClip._x -= 140;
cardClip._y -= 200;
container._visible = false;
