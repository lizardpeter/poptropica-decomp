class mapElement.Cloud extends mapElement.MapElement
{
   function Cloud(scope, mapPosition, asset) /*: 6 5 3 4 */
   {
      this.mScope = scope;
      this.mAsset = asset;
      this.mMapPosition = mapPosition;
      super.setDimensions(572, 380);
      mx.events.EventDispatcher.initialize(this);
   }
   function display(scope)
   {
      var _loc2_ = super.displayAsBitmap(scope);
      return _loc2_;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function getCollisionType()
   {
      return "none";
   }
}
