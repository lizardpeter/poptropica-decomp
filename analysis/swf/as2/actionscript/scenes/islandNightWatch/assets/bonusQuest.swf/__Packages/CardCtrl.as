class CardCtrl
{
   var card;
   var onCtrlDone;
   var tHeight;
   var tRotate;
   var tWidth;
   var tX;
   var tY;
   var timer;
   function CardCtrl(cd)
   {
      this.card = cd;
   }
   function _update()
   {
      this._size();
      this._move();
      if(this.card._rotation != this.tRotate)
      {
         this._rotate();
      }
      if(Math.abs(this.card._y - this.tY) <= 1 && Math.abs(this.card._x - this.tX) <= 1 && Math.abs(this.tHeight - this.card._height) <= 1 && Math.abs(this.card._width - this.tWidth) <= 1)
      {
         this.onCtrlDone(this);
      }
   }
   function _size()
   {
      var _loc2_ = (this.tWidth - this.card._width) / 5;
      if(Math.abs(_loc2_) <= 1)
      {
         this.card._width = this.tWidth;
      }
      else
      {
         this.card._width += _loc2_;
      }
      _loc2_ = (this.tHeight - this.card._height) / 5;
      if(Math.abs(_loc2_) <= 1)
      {
         this.card._height = this.tHeight;
      }
      else
      {
         this.card._height += _loc2_;
      }
   }
   function _rotate()
   {
      var _loc2_ = this.tRotate - this.card._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      _loc2_ /= 6;
      if(Math.abs(_loc2_) <= 1)
      {
         this.card._rotation = this.tRotate;
      }
      else
      {
         this.card._rotation += _loc2_;
      }
   }
   function _move()
   {
      var _loc2_ = (this.tX - this.card._x) / 4;
      if(Math.abs(_loc2_) <= 1)
      {
         this.card._x = this.tX;
      }
      else
      {
         this.card._x += _loc2_;
      }
      _loc2_ = (this.tY - this.card._y) / 4;
      if(Math.abs(_loc2_) <= 1)
      {
         this.card._y = this.tY;
      }
      else
      {
         this.card._y += _loc2_;
      }
   }
   function doSpring()
   {
      this.timer = 0;
      this.card.onEnterFrame = mx.utils.Delegate.create(this,this._spring);
   }
   function _spring()
   {
      this.timer += 0.1;
      if(this.timer >= 6.283185307179586)
      {
         this.card._xscale = this.card._yscale = 100;
         delete this.card.onEnterFrame;
         this.onCtrlDone(this);
      }
      else
      {
         this.card._xscale = this.card._yscale = 100 + 20 * Math.sin(this.timer);
      }
   }
   function doWait(t)
   {
      this.timer = t;
      this.card.onEnterFrame = mx.utils.Delegate.create(this,this._wait);
   }
   function _wait()
   {
      if(this.timer-- <= 0)
      {
         delete this.card.onEnterFrame;
         this.onCtrlDone(this);
      }
   }
   function doMove(tx, ty, tw, th, tr)
   {
      this.tX = tx;
      this.tY = ty;
      this.tWidth = tw;
      this.tHeight = th;
      this.tRotate = tr;
      this.card.onEnterFrame = mx.utils.Delegate.create(this,this._update);
   }
}
