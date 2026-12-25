class mapElement.Storm extends mapElement.MapElement
{
   function Storm(scope, gridPosition, asset)
   {
      super(scope, gridPosition, asset);
      super.addDisplayElement(scope, "lightening");
      super.setDimensions(572, 380);
      MapGrid.updateNode(this, false);
      this.COLLISION_DAMAGE = 0.35;
   }
   function display(scope)
   {
      super.showDisplayElements(true);
      var _loc2_ = super.displayAsBitmap(scope);
      return _loc2_;
   }
   function hide()
   {
      super.hide();
      super.showDisplayElements(false);
   }
   function getHitClip()
   {
      return this.mContainer;
   }
   function getCollisionType()
   {
      return "nonsolid";
   }
   function getCollisionAlphaThreshold()
   {
      return 255;
   }
}
