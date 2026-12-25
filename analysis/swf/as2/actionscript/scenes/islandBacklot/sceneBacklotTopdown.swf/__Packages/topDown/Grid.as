class topDown.Grid
{
   var cellHeight;
   var cellWidth;
   var cells;
   var cols;
   var rows;
   function Grid(r, c, gw, gh)
   {
      this.initCells(r,c);
      this.cellWidth = gw / c;
      this.cellHeight = gh / r;
   }
   function getRow(y)
   {
      var _loc2_ = Math.floor(y / this.cellHeight);
      if(_loc2_ < 0)
      {
         return 0;
      }
      if(_loc2_ >= this.rows)
      {
         return this.rows - 1;
      }
      return _loc2_;
   }
   function getCol(x)
   {
      var _loc2_ = Math.floor(x / this.cellWidth);
      if(_loc2_ < 0)
      {
         return 0;
      }
      if(_loc2_ >= this.cols)
      {
         return this.cols - 1;
      }
      return _loc2_;
   }
   function putInRange(obj, r1, r2, c1, c2)
   {
      var _loc3_ = r1;
      var _loc2_;
      while(_loc3_ <= r2)
      {
         _loc2_ = c1;
         while(_loc2_ <= c2)
         {
            this.cells[_loc3_][_loc2_].push(obj);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function removeInRange(obj, r1, r2, c1, c2)
   {
      var _loc2_;
      var _loc5_ = r1;
      var _loc4_;
      var _loc3_;
      while(_loc5_ <= r2)
      {
         _loc4_ = c1;
         while(_loc4_ <= c2)
         {
            _loc2_ = this.cells[_loc5_][_loc4_];
            _loc3_ = _loc2_.length - 1;
            while(_loc3_ >= 0)
            {
               if(_loc2_[_loc3_] == obj)
               {
                  _loc2_[_loc3_] = _loc2_[_loc2_.length - 1];
                  _loc2_.pop();
                  break;
               }
               _loc3_ = _loc3_ - 1;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function showCell(i, j)
   {
      var _loc3_ = this.cells[i][j];
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         if(_loc3_[_loc2_].visible == false)
         {
            _loc3_[_loc2_].doShow();
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function hideCell(i, j)
   {
      var _loc3_ = this.cells[i][j];
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         if(_loc3_[_loc2_].visible == true)
         {
            _loc3_[_loc2_].doHide();
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getCellAt(x, y)
   {
      return this.cells[Math.floor(y / this.cellHeight)][Math.floor(x / this.cellWidth)];
   }
   function getCell(i, j)
   {
      return this.cells[i][j];
   }
   function putAt(i, j, obj)
   {
      this.cells[i][j].push(obj);
   }
   function removeAt(i, j, obj)
   {
      var _loc2_ = this.cells[i][j];
      var _loc3_ = _loc2_.length - 1;
      while(_loc3_ >= 0)
      {
         if(_loc2_[_loc3_] == obj)
         {
            _loc2_[_loc3_] = _loc2_[_loc2_.length - 1];
            _loc2_.pop();
            return undefined;
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function clearCell(i, j)
   {
      this.cells[i][j].length = 0;
   }
   function getRange(ri, rf, ci, cf)
   {
      var _loc4_ = [];
      if(ri < 0)
      {
         ri = 0;
      }
      else if(rf >= this.rows)
      {
         rf = this.rows - 1;
      }
      if(ci < 0)
      {
         ci = 0;
      }
      else if(cf >= this.cols)
      {
         cf = this.cols - 1;
      }
      var _loc3_ = ri;
      var _loc2_;
      while(_loc3_ <= rf)
      {
         _loc2_ = ci;
         while(_loc2_ <= cf)
         {
            _loc4_ = _loc4_.concat(this.cells[_loc3_][_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function initCells(r, c)
   {
      var _loc5_;
      this.rows = r;
      this.cols = c;
      this.cells = new Array(r);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < r)
      {
         this.cells[_loc3_] = _loc5_ = new Array(c);
         _loc2_ = 0;
         while(_loc2_ < c)
         {
            _loc5_[_loc2_] = [];
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
}
