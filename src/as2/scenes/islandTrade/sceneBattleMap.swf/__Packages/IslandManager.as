class IslandManager
{
   function IslandManager()
   {
   }
   static function init(scope)
   {
      IslandManager.mScope = scope;
      IslandManager.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(IslandManager);
   }
   static function createIsland(position, dockPosition, asset, name, width, height, sceneData, portID) /*: 10 7 6 2 3 8 9 5 4 */
   {
      var _loc1_ = new mapElement.Island(IslandManager.mScope, position, dockPosition, asset, name, sceneData, portID);
      _loc1_.setDimensions(width, height);
      _loc1_.addEventListener("IslandRollOver", IslandManager.islandRollOverEvent);
      _loc1_.addEventListener("DockRollOver", IslandManager.dockRollOverEvent);
      _loc1_.addEventListener("DockPress", IslandManager.dockPressEvent);
      MapGrid.updateNode(_loc1_, false);
      IslandManager.mGroup.addElement(_loc1_, asset);
   }
   static function addDisplayElement(id, scope, asset) /*: 5 2 4 3 */
   {
      var _loc1_ = IslandManager.getElementByID(id);
      _loc1_.addDisplayElement(scope, asset);
   }
   static function lockIsland(id)
   {
      var _loc1_ = IslandManager.getElementByID(id);
      _loc1_.lock(true);
   }
   static function setVisible(id, visible)
   {
      var _loc1_ = IslandManager.getElementByID(id);
      _loc1_.setVisible(visible);
   }
   static function getIslands()
   {
      return IslandManager.mGroup.getAllElements();
   }
   static function getElementByID(id)
   {
      return IslandManager.mGroup.getElementByID(id);
   }
   static function islandRollOverEvent(e)
   {
      Hud.setPointer("elementName", e.mapElement.getName());
   }
   static function dockRollOverEvent(e)
   {
      Hud.setPointer("dock");
   }
   static function dockPressEvent(e) /*: 5 1 */
   {
      trace("moving to dock position : " + e.position);
      IslandManager.dispatchEvent({type: "MoveToDock", position: e.position, mapElement: e.mapElement});
   }
}
