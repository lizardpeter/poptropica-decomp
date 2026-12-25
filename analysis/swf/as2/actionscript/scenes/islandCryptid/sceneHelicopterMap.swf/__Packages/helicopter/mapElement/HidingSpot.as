class helicopter.mapElement.HidingSpot extends shared.mapElement.MapElement
{
   var mOccupied = false;
   var DEBUG_ASSET = "hidingSpotDebug";
   function HidingSpot(scope, position, offset)
   {
      super(scope,position,this.DEBUG_ASSET);
      mx.events.EventDispatcher.initialize(this);
   }
}
