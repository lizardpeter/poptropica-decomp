function initBitmaps()
{
   var _loc9_ = _root.camera.scene.bgVector;
   var _loc2_ = _root.camera.scene.curGraffiti;
   var _loc5_ = scale * 1.4 * _loc2_._width;
   var _loc4_ = scale * 1.4 * _loc2_._height;
   var _loc8_ = (_loc5_ - scale * _loc2_._width) / (2 * scale);
   var _loc7_ = (_loc4_ - scale * _loc2_._height) / (2 * scale);
   var _loc3_ = new flash.geom.Matrix();
   _loc3_.translate(0 - (_loc2_._x - _loc8_), 0 - (_loc2_._y - _loc7_));
   _loc3_.scale(scale, scale);
   var _loc6_ = new flash.display.BitmapData(_loc5_, _loc4_, false);
   _loc6_.draw(_loc9_, _loc3_);
   container.attachBitmap(_loc6_, 1);
   graf_bm = new flash.display.BitmapData(_loc5_, _loc4_, true, 0);
   _loc3_ = new flash.geom.Matrix();
   _loc3_.translate(_loc8_, _loc7_);
   _loc3_.scale(scale, scale);
   graf_bm.draw(_loc2_.art, _loc3_);
   container.attachBitmap(graf_bm, 10);
}
function makeRedMask(graf)
{
   var _loc3_ = new flash.geom.ColorTransform(0, 0, 0, 1, 255, 0, 0, 0);
   var _loc1_ = new flash.display.BitmapData(graf.width, graf.height, false, 0);
   _loc1_.draw(graf, iden, _loc3_);
   return _loc1_;
}
function doErase()
{
   this.onEnterFrame = doLine;
   this.lastx = this._xmouse;
   this.lasty = this._ymouse;
   canvas.lineStyle(32, 0, 100);
   canvas.moveTo(this.lastx, this.lasty);
}
function doLine()
{
   var _loc3_ = this._xmouse;
   var _loc2_ = this._ymouse;
   canvas.curveTo(this.lastx, this.lasty, (_loc3_ + this.lastx) / 2, (_loc2_ + this.lasty) / 2);
   redMask.draw(canvas, iden);
   graf_bm.copyChannel(redMask, rect, pt, 1, 8);
   this.lastx = _loc3_;
   this.lasty = _loc2_;
}
function endErase()
{
   delete this.onEnterFrame;
   redMask.draw(canvas, iden);
   graf_bm.copyChannel(redMask, rect, pt, 1, 8);
   checkErase();
}
function checkErase()
{
   var _loc2_ = redMask.getColorBoundsRect(16711680, 0, false);
   if(_loc2_.width * _loc2_.height < 10 * scale * scale)
   {
      _root.camera.scene.cleanDone();
   }
}
var scale = 2;
var iden = new flash.geom.Matrix();
var graf_bm;
var container = this.createEmptyMovieClip("maps", 1);
initBitmaps();
var redMask = makeRedMask(graf_bm);
container.onMouseDown = doErase;
container.onMouseUp = endErase;
var canvas = container.createEmptyMovieClip("canvas", 100);
canvas._visible = false;
var rect = new flash.geom.Rectangle(0, 0, graf_bm.width, graf_bm.height);
var pt = new flash.geom.Point(0, 0);
var lastx;
var lasty;
container._x = (stageWidth - container._width) / 2;
container._y = (stageHeight - container._height) / 2;
