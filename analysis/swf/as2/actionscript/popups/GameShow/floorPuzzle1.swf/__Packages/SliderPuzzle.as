class SliderPuzzle extends MovieClip
{
   var curTile;
   var dragging;
   var grabx;
   var graby;
   var onEnterFrame;
   var onPress;
   var onRelease;
   var tileHeight;
   var tileWidth;
   var tiles;
   var user;
   static var MIN_DRAG = 4;
   var ROWS = 3;
   var COLS = 4;
   function SliderPuzzle()
   {
      super();
      this.tileWidth = (this._width - 4) / this.COLS;
      this.tileHeight = (this._height - 4) / this.ROWS;
      SliderTile.Puzzle = this;
   }
   function init(client)
   {
      this.user = client;
      this.initTiles();
      this.shuffle();
      this.dragging = false;
   }
   function doStart()
   {
   }
   function initTiles()
   {
      var _loc2_;
      var _loc3_;
      this.tiles = new Array(this.ROWS);
      _loc3_ = 0;
      while(_loc3_ < this.ROWS)
      {
         this.tiles[_loc3_] = new Array(this.COLS);
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      var _loc5_;
      var _loc4_;
      _loc2_ = this["tile" + _loc3_];
      while(_loc2_ != null)
      {
         _loc5_ = Math.floor((_loc2_._y + _loc2_._height / 2) / this.tileHeight);
         _loc4_ = Math.floor((_loc2_._x + _loc2_._width / 2) / this.tileWidth);
         _loc2_.goalRow = _loc5_;
         _loc2_.goalCol = _loc4_;
         this.tiles[_loc5_][_loc4_] = _loc2_;
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["tile" + _loc3_];
      }
   }
   function checkWin()
   {
      var _loc2_;
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < this.ROWS)
      {
         _loc3_ = 0;
         while(_loc3_ < this.COLS)
         {
            _loc2_ = this.tiles[_loc4_][_loc3_];
            if(!(_loc2_ == null || _loc2_.noOrder == true))
            {
               if(_loc2_.row != _loc2_.goalRow || _loc2_.col != _loc2_.goalCol)
               {
                  return undefined;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.doDisable();
      this.user.doWin();
   }
   function grabTile(t)
   {
      this.curTile = t;
      this.grabx = this._xmouse;
      this.graby = this._ymouse;
      this.onEnterFrame = this.tryDrag;
   }
   function tryDrag()
   {
      var _loc3_ = this._xmouse - this.grabx;
      var _loc2_ = this._ymouse - this.graby;
      if(Math.abs(_loc3_) > Math.abs(_loc2_))
      {
         this.dragging = this.tryHorDrag(_loc3_);
         if(this.dragging == false)
         {
            this.dragging = this.tryVerDrag(_loc2_);
         }
      }
      else
      {
         this.dragging = this.tryVerDrag(_loc2_);
         if(this.dragging == false)
         {
            this.dragging = this.tryHorDrag(_loc3_);
         }
      }
      if(this.dragging == true)
      {
         delete this.onEnterFrame;
      }
   }
   function tryHorDrag(dx)
   {
      var _loc3_ = this.curTile.row;
      var _loc2_ = this.curTile.col;
      var _loc4_;
      if(dx > MIN_DRAG)
      {
         if(_loc2_ + 1 >= this.COLS)
         {
            return false;
         }
         if(this.tiles[_loc3_][_loc2_ + 1] != null)
         {
            return false;
         }
         _loc4_ = this.getRowY(_loc3_);
         this.curTile.startDrag(false,this.getLeftSlide(_loc3_,_loc2_),_loc4_,this.getRightSlide(_loc3_,_loc2_),_loc4_);
         return true;
      }
      if(dx < - MIN_DRAG)
      {
         if(_loc2_ - 1 < 0)
         {
            return false;
         }
         if(this.tiles[_loc3_][_loc2_ - 1] != null)
         {
            return false;
         }
         _loc4_ = this.getRowY(_loc3_);
         this.curTile.startDrag(false,this.getLeftSlide(_loc3_,_loc2_),_loc4_,this.getRightSlide(_loc3_,_loc2_),_loc4_);
         return true;
      }
      return false;
   }
   function tryVerDrag(dy)
   {
      var _loc3_ = this.curTile.row;
      var _loc2_ = this.curTile.col;
      var _loc4_;
      if(dy > MIN_DRAG)
      {
         if(_loc3_ + 1 >= this.ROWS)
         {
            return false;
         }
         if(this.tiles[_loc3_ + 1][_loc2_] != null)
         {
            return false;
         }
         _loc4_ = this.getColX(_loc2_);
         this.curTile.startDrag(false,_loc4_,this.getUpSlide(_loc3_,_loc2_),_loc4_,this.getDownSlide(_loc3_,_loc2_));
         return true;
      }
      if(dy < - MIN_DRAG)
      {
         if(_loc3_ - 1 < 0)
         {
            return false;
         }
         if(this.tiles[_loc3_ - 1][_loc2_] != null)
         {
            return false;
         }
         _loc4_ = this.getColX(_loc2_);
         this.curTile.startDrag(false,_loc4_,this.getUpSlide(_loc3_,_loc2_),_loc4_,this.getDownSlide(_loc3_,_loc2_));
         return true;
      }
      return false;
   }
   function releaseTile(t)
   {
      this.tiles[t.row][t.col] = null;
      t.col = this.getCol(t._x + t._width / 2);
      t.row = this.getRow(t._y + t._height / 2);
      this.tiles[t.row][t.col] = t;
      t.doReturn();
      if(this.dragging == true)
      {
         this.dragging = false;
         this.curTile.stopDrag();
      }
      delete this.onEnterFrame;
      this.curTile = null;
   }
   function getLeftSlide(r, c)
   {
      if(c - 1 < 0 || this.tiles[r][c - 1] != null)
      {
         return this.getColX(c);
      }
      if(c - 2 < 0 || this.tiles[r][c - 2] != null)
      {
         return this.getColX(c - 1);
      }
      return this.getColX(c - 2);
   }
   function getRightSlide(r, c)
   {
      if(c + 1 == this.COLS || this.tiles[r][c + 1] != null)
      {
         return this.getColX(c);
      }
      if(c + 2 == this.COLS || this.tiles[r][c + 2] != null)
      {
         return this.getColX(c + 1);
      }
      return this.getColX(c + 2);
   }
   function getUpSlide(r, c)
   {
      if(r - 1 < 0 || this.tiles[r - 1][c] != null)
      {
         return this.getRowY(r);
      }
      if(r - 2 < 0 || this.tiles[r - 2][c] != null)
      {
         return this.getRowY(r - 1);
      }
      return this.getRowY(r - 2);
   }
   function getDownSlide(r, c)
   {
      if(r + 1 == this.ROWS || this.tiles[r + 1][c] != null)
      {
         return this.getRowY(r);
      }
      if(r + 2 == this.ROWS || this.tiles[r + 2][c] != null)
      {
         return this.getRowY(r + 1);
      }
      return this.getRowY(r + 2);
   }
   function getColX(c)
   {
      return c * this.tileWidth;
   }
   function getRowY(r)
   {
      return r * this.tileHeight;
   }
   function getRow(y)
   {
      return Math.floor(y / this.tileHeight);
   }
   function getCol(x)
   {
      return Math.floor(x / this.tileWidth);
   }
   function doDisable()
   {
      this.onPress = this.onRelease = this.empty;
   }
   function doEnable()
   {
      delete this.onPress;
      delete this.onRelease;
   }
   function empty()
   {
   }
   function shuffle()
   {
      var _loc2_;
      var _loc6_;
      var _loc5_;
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < this.ROWS)
      {
         _loc3_ = 0;
         while(_loc3_ < this.COLS)
         {
            _loc6_ = Math.floor(this.ROWS * Math.random());
            _loc5_ = Math.floor(this.COLS * Math.random());
            _loc2_ = this.tiles[_loc4_][_loc3_];
            this.tiles[_loc4_][_loc3_] = this.tiles[_loc6_][_loc5_];
            this.tiles[_loc6_][_loc5_] = _loc2_;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < this.ROWS)
      {
         _loc3_ = 0;
         while(_loc3_ < this.COLS)
         {
            _loc2_ = this.tiles[_loc4_][_loc3_];
            if(_loc2_ != null)
            {
               _loc2_.row = _loc4_;
               _loc2_.col = _loc3_;
               _loc2_._x = this.getColX(_loc3_);
               _loc2_._y = this.getRowY(_loc4_);
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
}
