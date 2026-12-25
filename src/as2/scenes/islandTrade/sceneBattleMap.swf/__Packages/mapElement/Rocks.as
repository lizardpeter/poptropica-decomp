class mapElement.Rocks extends mapElement.MapElement
{
   function Rocks(scope, gridPosition, asset) /*: 6 5 3 4 */
   {
      super(scope, gridPosition, asset);
      super.setDimensions(200, 200);
      MapGrid.updateNode(this, false);
      this.COLLISION_DAMAGE = 6;
   }
   function display(scope)
   {
      var _loc2_ = super.displayAsBitmap(scope);
      return _loc2_;
   }
   function getHitClip()
   {
      return this.mContainer;
   }
}
