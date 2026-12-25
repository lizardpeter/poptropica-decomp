class LocationManager extends entity.EntityManager
{
   var dispatchEvent;
   function LocationManager(container)
   {
      super(container);
   }
   function createLocation(clip, sceneData, rotation)
   {
      var _loc3_ = new entity.Location(clip,rotation);
      _loc3_.addEventListener("LocationRollOver",Delegate.create(this,this.locationRollOverEvent));
      _loc3_.addEventListener("LocationPress",Delegate.create(this,this.locationPressEvent));
      if(sceneData != undefined)
      {
         _loc3_.setSceneData(sceneData);
      }
      super.add(_loc3_);
   }
   function getLocationRotation(id)
   {
      var _loc2_ = super.entities.getElementByID(id);
      return Number(_loc2_.rotation);
   }
   function lockLocation(id)
   {
      var _loc2_ = super.entities.getElementByID(id);
      _loc2_.lock(true);
   }
   function locationRollOverEvent(e)
   {
      this.dispatchEvent({type:"LocationEntranceRollOver",entity:e.entity});
   }
   function locationPressEvent(e)
   {
      this.dispatchEvent({type:"MoveToLocationEntrance",position:e.position,entity:e.entity});
   }
}
