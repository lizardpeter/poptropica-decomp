class mapElement.Whirlpool extends mapElement.MapElement
{
   function Whirlpool(scope, gridPosition, asset) /*: 6 5 3 4 */
   {
      super(scope, gridPosition, asset);
      super.setDimensions(200, 200);
      MapGrid.updateNode(this, false);
      this.COLLISION_DAMAGE = 0.3;
   }
   function display(scope)
   {
      var _loc2_ = super.display(scope);
      return _loc2_;
   }
   function getHitClip()
   {
      return this.mContainer;
   }
   function getCollisionType()
   {
      return "pull";
   }
}
