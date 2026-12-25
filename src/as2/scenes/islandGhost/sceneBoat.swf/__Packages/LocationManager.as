class LocationManager extends entity.EntityManager
{
   function LocationManager(container)
   {
      super(container);
   }
   function createLocation(clip, sceneData, rotation)
   {
      var _loc3_ = new entity.Location(clip, rotation);
      _loc3_.addEventListener("LocationRollOver", Delegate.create(this, this.locationRollOverEvent));
      _loc3_.addEventListener("LocationPress", Delegate.create(this, this.locationPressEvent));
      if(sceneData != undefined)
      {
         _loc3_.setSceneData(sceneData);
      }
      super.add(_loc3_);
   }
   function getLocationRotation(id)
   {
      var _loc2_ = super.__get__entities().getElementByID(id);
      return Number(_loc2_.__get__rotation());
   }
   function lockLocation(id)
   {
      var _loc2_ = super.__get__entities().getElementByID(id);
      _loc2_.lock(true);
   }
   function locationRollOverEvent(e) /*: 5 4 */
   {
      this.dispatchEvent({type: "LocationEntranceRollOver", entity: e.entity});
   }
   function locationPressEvent(e) /*: 6 2 */
   {
      this.dispatchEvent({type: "MoveToLocationEntrance", position: e.position, entity: e.entity});
   }
}
