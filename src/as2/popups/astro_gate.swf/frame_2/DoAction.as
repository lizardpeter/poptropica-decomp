function initImage()
{
   bitImage = new flash.display.BitmapData(WIDTH, HEIGHT);
   bitImage.draw(canvas);
   btnReset.onRelease = function()
   {
      reset();
   };
   btnReset.onRollOver = _root.popupBack.btnClose.onRollOver = _root.useArrow;
}
function reset()
{
   var _loc4_ = undefined;
   for(var _loc3_ = 0; _loc3_ < ROWS; _loc3_++)
   {
      for(_loc2_ = 0; _loc2_ < COLS; _loc2_++)
      {
         _loc4_ = this["t" + _loc3_ + "_" + _loc2_];
         if(_loc4_.state == UP)
         {
            doFlip(_loc3_, _loc2_);
         }
      }
   }
}
function initTiles()
{
   var _loc2_ = undefined;
   var _loc5_ = undefined;
   count = 0;
   canvas._visible = false;
   for(var _loc4_ = 0; _loc4_ < ROWS; _loc4_++)
   {
      for(_loc3_ = 0; _loc3_ < COLS; _loc3_++)
      {
         _loc2_ = this.attachMovie("Tile", "t" + _loc4_ + "_" + _loc3_, 5 + count);
         _loc2_.onRelease = doClick;
         _loc2_.onRollOver = doPeeks;
         _loc2_.onRollOut = _loc2_.onReleaseOutside = stopPeeks;
         _loc2_.stop();
         _loc2_.row = _loc4_;
         _loc2_.col = _loc3_;
         _loc2_.back._width = MAX_W;
         _loc2_.back._height = MAX_H;
         _loc5_ = _loc2_.createEmptyMovieClip("pic", 1);
         makeBitmap(_loc5_, _loc4_, _loc3_);
         _loc2_.attachMovie("Shade", "shade", 5);
         _loc2_.attachMovie("Highlight", "light", 10);
         _loc2_.shade._width = _loc2_.light._width = MAX_W;
         _loc2_.shade._height = _loc2_.light._height = MAX_H;
         _loc2_._x = canvas._x + _loc3_ * MAX_W;
         _loc2_._y = canvas._y + _loc4_ * MAX_H;
         _loc2_.side = this.attachMovie("Side", "side" + count, 100 + count);
         _loc2_.side._height = MAX_H;
         _loc2_.side._x = _loc2_._x + _loc2_._width;
         _loc2_.side._y = _loc2_._y;
         _loc2_.state = DOWN;
         _loc2_.motion = NONE;
         count++;
      }
   }
   bitImage.dispose();
   delete bitImage;
}
function makeBitmap(mc, i, j) /*: 7 4 6 5 */
{
   var _loc1_ = new flash.display.BitmapData(MAX_W, MAX_H);
   var _loc2_ = new flash.geom.Rectangle(j * MAX_W, i * MAX_H, MAX_W, MAX_H);
   var _loc3_ = new flash.geom.Point(0, 0);
   _loc1_.copyPixels(bitImage, _loc2_, _loc3_);
   mc.attachBitmap(_loc1_, 1);
   mc._visible = false;
}
function doClick()
{
   doFlip(this.row - 1, this.col);
   doFlip(this.row, this.col - 1);
   doFlip(this.row, this.col + 1);
   doFlip(this.row + 1, this.col);
}
function doFlip(i, j) /*: 4 3 2 */
{
   if(i < 0 || i >= ROWS)
   {
      return;
   }
   else if(j < 0 || j >= COLS)
   {
      return;
   }
   t = this["t" + i + "_" + j];
   if((t.motion & FLIP) == 0)
   {
      this.flipping++;
   }
   delete t.onEnterFrame;
   t.motion |= FLIP;
   t.motion &= PEEK ^ 4294967295.0;
   t.state = !t.state;
   t.rad = 0;
   t.onEnterFrame = doRotate;
}
function doPeeks()
{
   _root.useArrow();
   var _loc3_ = undefined;
   var _loc7_ = undefined;
   var _loc5_ = undefined;
   for(var _loc6_ = -1; _loc6_ <= 1; _loc6_++)
   {
      _loc7_ = this.row + _loc6_;
      if(_loc7_ < 0 || _loc7_ >= ROWS)
      {
      }
      else
      {
         for(_loc4_ = -1; _loc4_ <= 1; _loc4_++)
         {
            if(Math.abs(_loc6_) == Math.abs(_loc4_))
            {
            }
            else
            {
               _loc5_ = this.col + _loc4_;
               if(_loc5_ < 0 || _loc5_ >= COLS)
               {
               }
               else
               {
                  _loc3_ = this._parent["t" + _loc7_ + "_" + _loc5_];
                  _loc3_.motion |= PEEK;
                  if((_loc3_.motion & FLIP) > 0)
                  {
                  }
                  else
                  {
                     _loc3_.rad = 0;
                     _loc3_.wait = 0;
                     _loc3_.maxRad = A_WOBBLE;
                     _loc3_.del = V_WOBBLE;
                     _loc3_.onEnterFrame = wobble;
                  }
               }
            }
         }
      }
   }
}
function stopPeeks()
{
   var _loc3_ = undefined;
   var _loc6_ = undefined;
   var _loc4_ = undefined;
   for(var _loc5_ = -1; _loc5_ <= 1; _loc5_++)
   {
      _loc6_ = this.row + _loc5_;
      if(_loc6_ < 0 || _loc6_ >= ROWS)
      {
      }
      else
      {
         for(_loc2_ = -1; _loc2_ <= 1; _loc2_++)
         {
            if(Math.abs(_loc5_) == Math.abs(_loc2_))
            {
            }
            else
            {
               _loc4_ = this.col + _loc2_;
               if(_loc4_ < 0 || _loc4_ >= COLS)
               {
               }
               else
               {
                  _loc3_ = this._parent["t" + _loc6_ + "_" + _loc4_];
                  _loc3_.motion &= PEEK ^ 4294967295.0;
                  if((_loc3_.motion & FLIP) == 0)
                  {
                     _loc3_.del = -V_WOBBLE;
                     _loc3_.onEnterFrame = unwobble;
                  }
               }
            }
         }
      }
   }
}
function wobble()
{
   this.wait--;
   if(this.wait > 0)
   {
      return;
   }
   var _loc4_ = this._width;
   this.rad += this.del;
   var _loc3_ = Math.cos(this.rad);
   var _loc2_ = Math.sin(this.rad);
   this._width = MAX_W * _loc3_;
   this.shade._alpha = MAX_SHADE * _loc2_;
   this._x += (_loc4_ - this._width) / 2;
   this.side._xscale = 100 * _loc2_;
   this.side._x = this._x + this._width;
   this.side.shade._alpha = MAX_SHADE * _loc3_;
   if(this.rad >= this.maxRad)
   {
      this.del = -V_WOBBLE;
      this.rad += this.del;
   }
   else if(this.rad <= 0)
   {
      this.del *= -1;
      resetTile(this);
      this.wait = 10;
   }
}
function unwobble()
{
   var _loc4_ = this._width;
   this.rad += this.del;
   var _loc3_ = Math.cos(this.rad);
   var _loc2_ = Math.sin(this.rad);
   this._width = MAX_W * _loc3_;
   this.shade._alpha = MAX_SHADE * _loc2_;
   this._x += (_loc4_ - this._width) / 2;
   this.side._xscale = 100 * _loc2_;
   this.side._x = this._x + this._width;
   this.side.shade._alpha = MAX_SHADE * _loc3_;
   if(this.rad <= 0)
   {
      delete this.onEnterFrame;
      resetTile(this);
   }
}
function doRotate()
{
   var _loc4_ = this._width;
   this.rad += 0.2;
   var _loc3_ = Math.cos(this.rad);
   var _loc2_ = Math.sin(this.rad);
   this._width = MAX_W * _loc3_;
   this.shade._alpha = MAX_SHADE * _loc2_;
   this._x += (_loc4_ - this._width) / 2;
   this.side._xscale = 100 * _loc2_;
   this.side._x = this._x + this._width;
   this.side.shade._alpha = MAX_SHADE * _loc3_;
   if(this.rad > HALF_PI)
   {
      this.pic._visible = this.state;
      this.onEnterFrame = unRotate;
   }
}
function unRotate()
{
   var _loc4_ = this._width;
   this.rad -= 0.2;
   var _loc3_ = Math.cos(this.rad);
   var _loc2_ = Math.sin(this.rad);
   this._width = MAX_W * _loc3_;
   this.shade._alpha = MAX_SHADE * _loc2_;
   this._x += (_loc4_ - this._width) / 2;
   this.side._xscale = 100 * _loc2_;
   this.side._x = this._x;
   this.side.shade._alpha = MAX_SHADE * _loc3_;
   if(this.rad <= 0)
   {
      delete this.onEnterFrame;
      resetTile(this);
      this._parent.tileDone(this);
   }
}
function resetTile(t)
{
   t.rad = 0;
   t.shade._alpha = 0;
   t._width = MAX_W;
   t._x = canvas._x + MAX_W * t.col;
   t.side._xscale = 0;
   t.side._x = t._x + MAX_W;
}
function tileDone(t)
{
   this.flipping--;
   t.motion &= FLIP ^ 4294967295.0;
   if((t.motion & PEEK) > 0)
   {
      t.onEnterFrame = wobble;
   }
   if(this.flipping != 0)
   {
      return;
   }
   for(var _loc3_ = 0; _loc3_ < ROWS; _loc3_++)
   {
      for(_loc2_ = 0; _loc2_ < COLS; _loc2_++)
      {
         if(this["t" + _loc3_ + "_" + _loc2_].state == DOWN)
         {
            return;
         }
      }
   }
   fadeIn();
}
function fadeIn()
{
   handle.swapDepths(getNextHighestDepth());
   handle.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   _root.popupBack.btnClose._visible = false;
   handle.onEnterFrame = function()
   {
      this._alpha += 2;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         _root.camera.scene.openDoor();
      }
   };
}
stop();
var A_WOBBLE = 0.8;
var V_WOBBLE = 0.1;
var MAX_SHADE = 50;
var ROWS = 5;
var COLS = 4;
var NONE = 0;
var FLIP = 1;
var PEEK = 2;
var DOWN = false;
var UP = true;
var bitImage;
var WIDTH = 280;
var HEIGHT = 430;
var MAX_W = WIDTH / COLS;
var MAX_H = HEIGHT / ROWS;
var HALF_PI = 1.5707963267948966;
var count = 16;
initImage();
initTiles();
border.swapDepths(100000);
var flipping = 0;
