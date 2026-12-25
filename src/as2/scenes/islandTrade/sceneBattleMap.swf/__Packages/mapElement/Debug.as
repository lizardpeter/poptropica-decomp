class mapElement.Debug extends mapElement.MapElement
{
   function Debug(scope, gridPosition) /*: 4 3 2 */
   {
      super(scope, gridPosition, "debugNode");
      super.setPathCost(1);
   }
   function display(scope)
   {
      var _loc2_ = super.display(scope);
      var _loc3_ = super.getGridPosition();
      _loc2_.label.text = _loc3_.x + ", " + _loc3_.y;
      return _loc2_;
   }
}
