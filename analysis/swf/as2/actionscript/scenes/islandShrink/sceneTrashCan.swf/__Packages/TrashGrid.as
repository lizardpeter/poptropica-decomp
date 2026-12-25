class TrashGrid
{
   var baseX;
   var baseY;
   var cellHeight;
   var cellWidth;
   var cells;
   var cols;
   var rows;
   var totHeight;
   var totWidth;
   function TrashGrid(mc, r, c)
   {
      this.cells = new Array(r);
      var _loc4_;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < r)
      {
         _loc4_ = new Array(c);
         _loc2_ = 0;
         while(_loc2_ < c)
         {
            _loc4_[_loc2_] = new TrashCell(_loc3_,_loc2_);
            _loc2_ = _loc2_ + 1;
         }
         this.cells[_loc3_] = _loc4_;
         _loc3_ = _loc3_ + 1;
      }
      this.rows = r;
      this.cols = c;
      this.baseX = mc._x;
      this.baseY = mc._y;
      this.totWidth = mc._width;
      this.totHeight = mc._height;
      this.cellWidth = mc._width / this.cols;
      this.cellHeight = mc._height / this.rows;
   }
   function doDraw(mc)
   {
      mc.clear();
      mc.lineStyle(1,0);
      var _loc4_ = 0;
      while(_loc4_ <= this.rows)
      {
         mc.moveTo(0,_loc4_ * this.cellHeight);
         mc.lineTo(mc._width,_loc4_ * this.cellHeight);
         _loc4_ = _loc4_ + 1;
      }
      var _loc3_ = 0;
      while(_loc3_ < this.cols)
      {
         mc.moveTo(_loc3_ * this.cellWidth,0);
         mc.lineTo(_loc3_ * this.cellWidth,mc._height);
         _loc3_ = _loc3_ + 1;
      }
   }
   function getRow(y)
   {
      return Math.floor((y - this.baseY) / this.cellHeight);
   }
   function getCol(x)
   {
      return Math.floor((x - this.baseX) / this.cellWidth);
   }
   function addObject(mc)
   {
      var _loc4_ = Math.floor((mc._y + mc._height / 2 - this.baseY) / this.cellHeight);
      var _loc3_ = Math.floor((mc._x + mc._width / 2 - this.baseX) / this.cellWidth);
      if(_loc4_ < 0 || _loc3_ < 0 || _loc4_ >= this.rows || _loc3_ >= this.cols)
      {
         return undefined;
      }
      this.cells[_loc4_][_loc3_].setObject(mc);
   }
   function placeObject(r, c, o)
   {
      this.cells[r][c].setObject(o);
   }
   function clearCell(r, c)
   {
      this.cells[r][c].clearObject();
   }
   function getRowY(r)
   {
      return this.baseY + r * this.cellHeight;
   }
   function getColX(c)
   {
      return this.baseX + c * this.cellWidth;
   }
   function getCoordCell(x, y)
   {
      var _loc3_ = Math.floor((y - this.baseY) / this.cellHeight);
      var _loc2_ = Math.floor((x - this.baseX) / this.cellWidth);
      return this.cells[_loc3_][_loc2_];
   }
   function getCell(r, c)
   {
      return this.cells[r][c];
   }
   function getObject(r, c)
   {
      return this.cells[r][c].getObject();
   }
   function setVerWalls(hit)
   {
      var _loc2_ = this.getRow(hit._y - 0.4 * hit._height);
      var _loc3_ = this.getRow(hit._y + 0.4 * hit._height);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc3_ >= this.rows)
      {
         _loc3_ = this.rows - 1;
      }
      var _loc4_ = this.getCol(hit._x - hit._width / 2);
      var _loc5_ = _loc4_ + 1;
      true;
      while(_loc2_ <= _loc3_)
      {
         this.cells[_loc2_][_loc4_].addWall(TrashCell.RIGHT);
         this.cells[_loc2_][_loc5_].addWall(TrashCell.LEFT);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setHorWalls(hit)
   {
      var _loc4_ = this.getRow(hit._y - hit._height / 2);
      var _loc5_ = _loc4_ + 1;
      var _loc2_ = this.getCol(hit._x - 0.4 * hit._width);
      var _loc3_ = this.getCol(hit._x + 0.4 * hit._width);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc3_ >= this.cols)
      {
         _loc3_ = this.cols - 1;
      }
      var _loc7_;
      true;
      while(_loc2_ <= _loc3_)
      {
         this.cells[_loc4_][_loc2_].addWall(TrashCell.BOTTOM);
         this.cells[_loc5_][_loc2_].addWall(TrashCell.TOP);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getCellWidth()
   {
      return this.cellWidth;
   }
   function getCellHeight()
   {
      return this.cellHeight;
   }
}
