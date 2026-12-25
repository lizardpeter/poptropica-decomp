function init()
{
   lines = canvas.createEmptyMovieClip("lines", 15);
   lines.lineStyle(curSize, Colors[i], curAlpha);
   bitmap = new flash.display.BitmapData(bounds._width, bounds._height, true, 4293912269.0);
   bitmap.draw(_root.camera.scene.canvas);
   canvas.setMask(bounds);
   canvas.onPress = doPaint;
   canvas.onRelease = canvas.onReleaseOutside = endPaint;
   canvas.attachBitmap(bitmap, 10);
   btnPrint.onRelease = doPrint;
   btnClear.onRelease = clearBitmap;
   setPreview(curColor, curAlpha);
   initSizer();
   initThinner();
   initPaints();
   brush.onEnterFrame = doBrush;
   brush._height = brush._width = curSize;
   canvas.onRollOver = function()
   {
      _root.pointer._visible = false;
   };
   canvas.onRollOut = function()
   {
      _root.pointer._visible = true;
   };
   btnClose.onRelease = doClose;
}
function initPaints()
{
   var _loc3_ = new flash.display.BitmapData(Math.ceil(paints._width), Math.ceil(paints._height), true, 16777215);
   _loc3_.draw(paints);
   bitPaints = _loc3_;
   var _loc2_ = this.createEmptyMovieClip("myPaints", 50);
   _loc2_._x = paints._x;
   _loc2_._y = paints._y;
   _loc2_.attachBitmap(_loc3_, 1);
   paints._visible = false;
   _loc2_.onRelease = pickPaint;
}
function pickPaint()
{
   var _loc4_ = Math.floor(this._xmouse);
   var _loc3_ = Math.floor(this._ymouse);
   var _loc2_ = bitPaints.getPixel32(_loc4_, _loc3_);
   var _loc5_ = _loc2_ >> 24 & 255;
   if(_loc5_ == 0)
   {
      return;
   }
   curColor = _loc2_ & 16777215;
   lines.lineStyle(curSize, curColor, curAlpha);
   setPreview(curColor, curAlpha);
}
function initThinner()
{
   thinner.wide = thinner._width;
   thinner.thumb._x = (100 - curAlpha) / 100 * thinner.wide;
   thinner.thumb.onPress = doAlpha;
   thinner.thumb.onRelease = thinner.thumb.onReleaseOutside = endAlpha;
}
function initSizer()
{
   sizer.wide = sizer._width;
   sizer.thumb._x = (curSize - MIN_SIZE) / (MAX_SIZE - MIN_SIZE) * sizer.wide;
   sizer.thumb.onPress = doSize;
   sizer.thumb.onRelease = sizer.thumb.onReleaseOutside = endSize;
}
function doSize() /*: 3 */
{
   function update()
   {
      var _loc2_ = sizer._xmouse;
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ > sizer.wide)
      {
         _loc2_ = sizer.wide;
      }
      this._x = _loc2_;
   }
   this.onEnterFrame = update;
}
function endSize()
{
   delete this.onEnterFrame;
   curSize = MIN_SIZE + this._x / sizer.wide * (MAX_SIZE - MIN_SIZE);
   lines.lineStyle(curSize, curColor, curAlpha);
   brush._height = brush._width = curSize;
}
function doAlpha() /*: 3 */
{
   function update()
   {
      var _loc2_ = thinner._xmouse;
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ > thinner.wide)
      {
         _loc2_ = thinner.wide;
      }
      this._x = _loc2_;
      curAlpha = 100 * ((thinner.wide - this._x) / thinner.wide);
      preview.col._alpha = curAlpha;
   }
   this.onEnterFrame = update;
}
function endAlpha()
{
   delete this.onEnterFrame;
   curAlpha = 100 * ((thinner.wide - this._x) / thinner.wide);
   preview.col._alpha = curAlpha;
   lines.lineStyle(curSize, curColor, curAlpha);
}
function doPaint()
{
   this.cx = this._xmouse;
   this.cy = this._ymouse;
   lines.moveTo(this.cx, this.cy);
   this.onEnterFrame = doCurve;
}
function doBrush()
{
   brush._x = _xmouse;
   brush._y = _ymouse;
   if(brush._x < bounds._x || brush._x > bounds._x + bounds._width || brush._y < bounds._y || brush._y > bounds._y + bounds._height)
   {
      brush._visible = false;
   }
   else
   {
      brush._visible = true;
   }
}
function doCurve()
{
   var _loc3_ = (this._xmouse + this.cx) / 2;
   var _loc2_ = (this._ymouse + this.cy) / 2;
   lines.curveTo(this.cx, this.cy, _loc3_, _loc2_);
   this.cx = this._xmouse;
   this.cy = this._ymouse;
}
function endPaint()
{
   delete this.onEnterFrame;
   bitmap.draw(lines);
   lines.clear();
   lines.lineStyle(curSize, curColor, curAlpha);
   if(!this.hitTest(_xmouse + _root._x, _ymouse + _root._y, true))
   {
      _root.pointer._visible = true;
   }
}
function pickBrush()
{
   curColor = this.myColor;
   lines.lineStyle(curSize, this.myColor, curAlpha);
   setPreview(curColor, curAlpha);
}
function setPreview(color, alpha)
{
   var _loc1_ = new Color(preview.col);
   _loc1_.setRGB(color);
   preview.col._alpha = alpha;
}
function doClose()
{
   setScenePic();
   _root.popupBack.btnClose.onRelease();
}
function setScenePic()
{
   var _loc2_ = _root.camera.scene.canvas;
   if(_loc2_.myBitmap != null)
   {
      _loc2_.myBitmap.dispose();
   }
   var _loc3_ = bitmap.clone();
   _loc2_.attachBitmap(_loc3_, 1);
   _loc2_.myBitmap = _loc3_;
   bitmap.dispose();
}
function doPrint() /*: 11 */
{
   var _loc1_ = new PrintJob();
   if(_loc1_.start())
   {
      _loc5_ = (0 - (_loc1_.pageWidth - bounds._width)) / 2;
      _loc4_ = (0 - (_loc1_.pageHeight - bounds._height)) / 2;
      _loc3_ = new flash.display.BitmapData(_loc1_.pageWidth, _loc1_.pageHeight, false, 16777215);
      _loc2_ = canvas.createEmptyMovieClip("printer", 1);
      _loc2_._x = _loc5_;
      _loc2_._y = _loc4_;
      _loc2_.attachBitmap(_loc3_, 1);
      lines.lineStyle(2, 0, 100);
      lines.moveTo(0, 0);
      lines.lineTo(bounds._width, 0);
      lines.lineTo(bounds._width, bounds._height - 1);
      lines.lineTo(0, bounds._height - 1);
      lines.lineTo(0, 0);
      canvas.setMask(null);
      if(_loc1_.addPage(canvas, {xMin: _loc5_, xMax: bounds._width, yMin: _loc4_, yMax: bounds._height}, {printAsBitmap: true}))
      {
         _loc1_.send();
      }
      canvas.setMask(bounds);
      _loc3_.dispose();
      _loc2_.removeMovieClip();
      lines.clear();
      lines.lineStyle(curSize, curColor, curAlpha);
   }
}
function clearBitmap()
{
   bitmap.fillRect(new flash.geom.Rectangle(0, 0, bitmap.width, bitmap.height), 4293912269.0);
}
var MAX_SIZE = 80;
var MIN_SIZE = 1;
var curAlpha = 100;
var curSize = 20;
var lines;
var curColor;
var bitmap;
var bitPaints;
init();
