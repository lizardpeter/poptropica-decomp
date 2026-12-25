class ObjectGrid
{
   var cell_width;
   var cells;
   var num_cells;
   var tot_width;
   function ObjectGrid(num_divs, width)
   {
      this.num_cells = num_divs;
      this.tot_width = width;
      this.cells = new Array(num_divs);
      this.cell_width = width / num_divs;
      var _loc2_ = 0;
      while(_loc2_ < num_divs)
      {
         this.cells[_loc2_] = new GridCell(_loc2_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getCellNum(x)
   {
      var _loc2_ = Math.floor(x / this.cell_width);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ >= this.num_cells)
      {
         _loc2_ = this.num_cells - 1;
      }
      return _loc2_;
   }
   function removeFromCell(i, obj)
   {
      this.cells[i].removeObject(obj);
   }
   function removeFromCells(i, j, obj)
   {
      true;
      while(i <= j)
      {
         this.cells[i].removeObject(obj);
         i = i + 1;
      }
   }
   function addToCells(i, j, obj)
   {
      true;
      while(i <= j)
      {
         this.cells[i].addObject(obj);
         i = i + 1;
      }
   }
   function addToCell(i, obj)
   {
      this.cells[i].addObject(obj);
   }
   function getObjectsX(x)
   {
      var _loc2_ = Math.floor(x / this.cell_width);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ >= this.num_cells)
      {
         _loc2_ = this.num_cells - 1;
      }
      return this.cells[_loc2_].getObjects();
   }
   function getObjects(i)
   {
      return this.cells[i].getObjects();
   }
   function addToRange(xmin, xmax, obj)
   {
      var _loc4_ = Math.floor(xmin / this.cell_width);
      var _loc3_ = Math.floor(xmax / this.cell_width);
      if(_loc4_ < 0)
      {
         _loc4_ = 0;
      }
      if(_loc3_ >= this.num_cells)
      {
         _loc3_ = this.num_cells - 1;
      }
      var _loc2_ = _loc4_;
      while(_loc2_ <= _loc3_)
      {
         this.cells[_loc2_].addObject(obj);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addObject(obj)
   {
      var _loc2_ = Math.floor(obj._x / this.cell_width);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ >= this.num_cells)
      {
         _loc2_ = this.num_cells - 1;
      }
      this.cells[_loc2_].addObject(obj);
   }
}
