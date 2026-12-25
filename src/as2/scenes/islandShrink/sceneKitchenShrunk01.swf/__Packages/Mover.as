class Mover extends Entity
{
   function Mover()
   {
      super();
   }
   function init()
   {
      this.low_cell = Entity.Grid.getCellNum(this.getMinX());
      this.high_cell = Entity.Grid.getCellNum(this.getMaxX());
      super.init();
   }
   function removeFromGrid()
   {
      Entity.Grid.removeFromCells(this.low_cell, this.high_cell, this);
   }
   function placeInGrid()
   {
      this.low_cell = Entity.Grid.getCellNum(this.getMinX());
      this.high_cell = Entity.Grid.getCellNum(this.getMaxX());
      Entity.Grid.addToCells(this.low_cell, this.high_cell, this);
   }
   function moveTo(x, y) /*: 4 3 2 */
   {
      this._x = x;
      this._y = y;
      this.updateCells();
   }
   function updateCells()
   {
      var _loc3_ = Entity.Grid.getCellNum(this.getMinX());
      var _loc4_ = Entity.Grid.getCellNum(this.getMaxX());
      if(_loc3_ == this.low_cell && _loc4_ == this.high_cell)
      {
         return;
      }
      var _loc5_ = Math.max(this.high_cell, _loc4_);
      for(var _loc2_ = Math.min(this.low_cell, _loc3_); _loc2_ <= _loc5_; _loc2_++)
      {
         if(_loc2_ < _loc3_ || _loc2_ > _loc4_)
         {
            Entity.Grid.removeFromCell(_loc2_, this);
         }
         else if(_loc2_ < this.low_cell || _loc2_ > this.high_cell)
         {
            Entity.Grid.addToCell(_loc2_, this);
         }
      }
      this.low_cell = _loc3_;
      this.high_cell = _loc4_;
   }
}
