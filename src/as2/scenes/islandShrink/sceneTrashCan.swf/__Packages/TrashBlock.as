class TrashBlock extends MovieClip
{
   static var GRAVITY = 1.5;
   static var PUSH_ACCEL = 3;
   static var SHAKE_TIME = 20;
   function TrashBlock()
   {
      super();
      this.vx = this.vy = 0;
   }
   function init()
   {
      if(this.grabbable == true)
      {
         this.onRollOver = _root.useArrow;
         this.onRelease = this.tryGrab;
      }
      this.curCell = TrashBlock.Grid.getCoordCell(this._x + this._width / 2, this._y + this._height / 2);
      this.bitmapMovie = this.createEmptyMovieClip("bitmapMovie", 1);
      var _loc3_ = TrashBlock.Bitmaps[this.blockName];
      if(_loc3_ == null)
      {
         _loc3_ = new flash.display.BitmapData(this.vectorArt._width, this.vectorArt._height, true, 16777215);
         _loc3_.draw(this.vectorArt);
         TrashBlock.Bitmaps[this.blockName] = _loc3_;
      }
      this.bitmapMovie.attachBitmap(_loc3_, 1, null, true);
      this.bitmapMovie.swapDepths(this.vectorArt);
      this.vectorArt._visible = false;
      this.vectorArt.removeMovieClip();
   }
   function tryGrab()
   {
      TrashBlock.Game.tryGrab(this);
   }
   function moveTo(newX)
   {
      this.destx = newX;
      this.vx = 0;
      this.onEnterFrame = this.doMove;
   }
   function doMove()
   {
      var _loc7_ = TrashBlock.Grid.getCell(this._x + this._width / 2, this._y + this._height / 2);
      if(_loc7_.obj != null)
      {
         this.cancelMove();
         return;
      }
      var _loc4_ = TrashBlock.Game.getFalling();
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = _loc4_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = _loc4_[_loc2_];
         _loc6_ = _loc3_._x - this._x;
         _loc5_ = _loc3_._y - this._y;
         if(Math.abs(_loc6_) >= 0.9 * this._width || Math.abs(_loc5_) >= 0.9 * this._height)
         {
         }
         else
         {
            this.cancelMove();
            return;
         }
      }
      _loc6_ = this.destx - this._x;
      if(Math.abs(_loc6_) < 1)
      {
         this._x = this.destx;
         delete this.onEnterFrame;
         TrashBlock.Game.endBlockMove(this.curCell, _loc7_);
         return;
      }
      if(_loc6_ > 0)
      {
         this.vx = 0.6 * (this.vx + TrashBlock.PUSH_ACCEL);
      }
      else
      {
         this.vx = 0.6 * (this.vx - TrashBlock.PUSH_ACCEL);
      }
      this._x += this.vx;
      TrashBlock.Char._x += this.vx;
   }
   function cancelMove()
   {
      this.vx = 0;
      this.destx = TrashBlock.Grid.getColX(this.curCell.col);
      this.onEnterFrame = this.doCancel;
   }
   function doCancel()
   {
      var _loc2_ = this.destx - this._x;
      if(Math.abs(_loc2_) < 1)
      {
         this._x = this.destx;
         delete this.onEnterFrame;
         TrashBlock.Game.endBlockMove(this.curCell, this.curCell);
         return;
      }
      if(_loc2_ > 0)
      {
         this.vx = 0.6 * (this.vx + TrashBlock.PUSH_ACCEL);
      }
      else
      {
         this.vx = 0.6 * (this.vx - TrashBlock.PUSH_ACCEL);
      }
      this._x += this.vx;
      TrashBlock.Char._x += this.vx;
   }
   function shakeBlock()
   {
      this.destx = this._x;
      this.desty = this._y;
      this.timer = TrashBlock.SHAKE_TIME;
      this.onEnterFrame = this.doShake;
   }
   function doShake()
   {
      if(this.timer-- <= 0)
      {
         delete this.onEnterFrame;
         TrashBlock.Game.doBlockFall(this);
         return;
      }
      this._x = this.destx - 3 + 6 * Math.random();
      this._y = this.desty - 3 + 6 * Math.random();
   }
   function startFall()
   {
      this.vy = 0;
      this.onEnterFrame = this.doFall;
      delete this.onRollOver;
      delete this.onRelease;
   }
   function doFall()
   {
      this.vy = 0.9 * (this.vy + TrashBlock.GRAVITY);
      this._y += this.vy;
      this.curCell = TrashBlock.Grid.getCoordCell(this._x + this._width / 2, this._y + this._height / 2);
      var _loc3_ = TrashBlock.Grid.getCoordCell(this._x + this._width / 2, this._y + this._height);
      if(_loc3_ == this.curCell)
      {
         return;
      }
      if(this.curCell.walls & TrashCell.BOTTOM || _loc3_.obj != null)
      {
         this._y = TrashBlock.Grid.getRowY(_loc3_.row) - this._height;
         this.vy = 0;
         this.curCell.setObject(this);
         delete this.onEnterFrame;
         if(this.grabbable == true)
         {
            this.onRollOver = _root.useArrow;
            this.onRelease = this.tryGrab;
         }
         TrashBlock.Game.endBlockFall(this);
      }
   }
   function pauseFall()
   {
      delete this.onEnterFrame;
   }
   function resumeFall()
   {
      this.onEnterFrame = this.doFall;
   }
   function doHit(char)
   {
      var _loc3_ = char._y - this._y;
      if(_loc3_ < 0 || _loc3_ > this._height + 0.8 * char._height)
      {
         return 0;
      }
      var _loc4_ = char._x - (this._x + this._width / 2);
      if(Math.abs(_loc4_) > this._width / 2 + 10)
      {
         return 0;
      }
      if(_loc3_ < 34 && Math.abs(_loc4_) < this._width / 2)
      {
         _loc5_ = TrashBlock.Grid.getCell(this.curCell.row - 1, this.curCell.col);
         if(_loc5_.obj == null)
         {
            return TrashCell.TOP;
         }
      }
      else if(_loc3_ > this._height + 20 && Math.abs(_loc4_) < (this._width + char._width) / 2)
      {
         return TrashCell.BOTTOM;
      }
      if(_loc3_ < 14)
      {
         return 0;
      }
      if(_loc4_ > 0)
      {
         if(char.speed < 0)
         {
            char._x = this._x + this._width;
            char.speed = char.accel = 0;
            char.pushLeft = true;
         }
         else
         {
         }
         return TrashCell.RIGHT;
      }
      else
      {
         if(char.speed > 0)
         {
            char._x = this._x;
            char.speed = char.accel = 0;
            char.pushRight = true;
         }
         else
         {
         }
         return TrashCell.LEFT;
      }
      return 0;
   }
}
