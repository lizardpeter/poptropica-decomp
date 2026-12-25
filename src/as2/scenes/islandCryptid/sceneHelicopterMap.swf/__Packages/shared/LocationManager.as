class shared.LocationManager
{
   function LocationManager(scope, mapGrid) /*: 4 3 2 */
   {
      this.mScope = scope;
      this.mMapGrid = mapGrid;
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function createLocation(position, asset, width, height, sceneData, onlyInteraction) /*: 9 5 4 6 7 3 8 */
   {
      var _loc2_ = new shared.mapElement.Location(this.mScope, position, asset, width, height, onlyInteraction);
      _loc2_.addEventListener("LocationRollOver", Delegate.create(this, this.locationRollOverEvent));
      _loc2_.addEventListener("EntranceRollOver", Delegate.create(this, this.entranceRollOverEvent));
      _loc2_.addEventListener("EntrancePress", Delegate.create(this, this.entrancePressEvent));
      if(sceneData != undefined)
      {
         _loc2_.setSceneData(sceneData);
      }
      this.mMapGrid.addElement(_loc2_);
      this.mGroup.addElement(_loc2_, asset);
   }
   function addDisplayElement(id, scope, asset) /*: 6 3 5 4 */
   {
      var _loc2_ = this.getElementByID(id);
      _loc2_.addDisplayElement(scope, asset);
   }
   function lockLocation(id)
   {
      var _loc2_ = this.getElementByID(id);
      _loc2_.lock(true);
   }
   function setVisible(id, visible)
   {
      var _loc2_ = this.getElementByID(id);
      _loc2_.setVisible(visible);
   }
   function getLocations()
   {
      return this.mGroup.getAllElements();
   }
   function getElementByID(id)
   {
      return this.mGroup.getElementByID(id);
   }
   function locationRollOverEvent(e)
   {
   }
   function entranceRollOverEvent(e) /*: 3 0 */
   {
      this.dispatchEvent({type: "LocationEntranceRollOver"});
   }
   function entrancePressEvent(e) /*: 6 2 */
   {
      this.dispatchEvent({type: "MoveToLocationEntrance", position: e.position, mapElement: e.mapElement});
   }
}
