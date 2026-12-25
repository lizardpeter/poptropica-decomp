class topDown.Grid
{
   function Grid(r, c, gw, gh) /*: 6 3 2 4 5 */
   {
      this.initCells(r, c);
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
      else if(_loc2_ >= this.rows)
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
      else if(_loc2_ >= this.cols)
      {
         return this.cols - 1;
      }
      return _loc2_;
   }
   function putInRange(obj, r1, r2, c1, c2) /*: 9 4 8 7 6 5 */
   {
      for(var _loc3_ = r1; _loc3_ <= r2; _loc3_++)
      {
         for(_loc2_ = c1; _loc2_ <= c2; _loc2_++)
         {
            this.cells[_loc3_][_loc2_].push(obj);
         }
      }
   }
   function removeInRange(obj, r1, r2, c1, c2) /*: 11 6 10 9 8 7 */
   {
      var _loc2_ = undefined;
      for(var _loc5_ = r1; _loc5_ <= r2; _loc5_++)
      {
         for(_loc4_ = c1; _loc4_ <= c2; _loc4_++)
         {
            _loc2_ = this.cells[_loc5_][_loc4_];
            for(_loc3_ = _loc2_.length - 1; _loc3_ >= 0; _loc3_--)
            {
               if(_loc2_[_loc3_] == obj)
               {
                  _loc2_[_loc3_] = _loc2_[_loc2_.length - 1];
                  _loc2_.pop();
                  break;
               }
            }
         }
      }
   }
   function showCell(i, j) /*: 6 5 4 */
   {
      var _loc3_ = this.cells[i][j];
      for(var _loc2_ = _loc3_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(_loc3_[_loc2_].visible == false)
         {
            _loc3_[_loc2_].doShow();
         }
      }
   }
   function hideCell(i, j) /*: 6 5 4 */
   {
      var _loc3_ = this.cells[i][j];
      for(var _loc2_ = _loc3_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(_loc3_[_loc2_].visible == true)
         {
            _loc3_[_loc2_].doHide();
         }
      }
   }
   function getCellAt(x, y) /*: 4 3 2 */
   {
      return this.cells[Math.floor(y / this.cellHeight)][Math.floor(x / this.cellWidth)];
   }
   function getCell(i, j) /*: 4 3 2 */
   {
      return this.cells[i][j];
   }
   function putAt(i, j, obj) /*: 5 4 3 2 */
   {
      this.cells[i][j].push(obj);
   }
   function removeAt(i, j, obj) /*: 7 6 5 4 */
   {
      var _loc2_ = this.cells[i][j];
      for(var _loc3_ = _loc2_.length - 1; _loc3_ >= 0; _loc3_--)
      {
         if(_loc2_[_loc3_] == obj)
         {
            _loc2_[_loc3_] = _loc2_[_loc2_.length - 1];
            _loc2_.pop();
            return;
         }
      }
   }
   function clearCell(i, j) /*: 4 3 2 */
   {
      this.cells[i][j].length = 0;
   }
   function getRange(ri, rf, ci, cf) /*: 9 7 8 5 6 */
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
      for(var _loc3_ = ri; _loc3_ <= rf; _loc3_++)
      {
         for(_loc2_ = ci; _loc2_ <= cf; _loc2_++)
         {
            _loc4_ = _loc4_.concat(this.cells[_loc3_][_loc2_]);
         }
      }
      return _loc4_;
   }
   function initCells(r, c) /*: 7 6 4 */
   {
      var _loc5_ = undefined;
      this.rows = r;
      this.cols = c;
      this.cells = new Array(r);
      for(var _loc3_ = 0; _loc3_ < r; _loc3_++)
      {
         this.cells[_loc3_] = _loc5_ = new Array(c);
         for(_loc2_ = 0; _loc2_ < c; _loc2_++)
         {
            _loc5_[_loc2_] = [];
         }
      }
   }
}
