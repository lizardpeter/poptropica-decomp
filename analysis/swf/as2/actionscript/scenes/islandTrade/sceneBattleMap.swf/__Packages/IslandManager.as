class IslandManager
{
   static var addEventListener;
   static var dispatchEvent;
   static var mGroup;
   static var mScope;
   function IslandManager()
   {
   }
   static function init(scope)
   {
      mScope = scope;
      mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(IslandManager);
   }
   static function createIsland(position, dockPosition, asset, name, width, height, sceneData, portID)
   {
      var _loc1_ = new mapElement.Island(mScope,position,dockPosition,asset,name,sceneData,portID);
      _loc1_.setDimensions(width,height);
      _loc1_.addEventListener("IslandRollOver",islandRollOverEvent);
      _loc1_.addEventListener("DockRollOver",dockRollOverEvent);
      _loc1_.addEventListener("DockPress",dockPressEvent);
      MapGrid.updateNode(_loc1_,false);
      mGroup.addElement(_loc1_,asset);
   }
   static function addDisplayElement(id, scope, asset)
   {
      var _loc1_ = getElementByID(id);
      _loc1_.addDisplayElement(scope,asset);
   }
   static function lockIsland(id)
   {
      var _loc1_ = getElementByID(id);
      _loc1_.lock(true);
   }
   static function setVisible(id, visible)
   {
      var _loc1_ = getElementByID(id);
      _loc1_.setVisible(visible);
   }
   static function getIslands()
   {
      return mGroup.getAllElements();
   }
   static function getElementByID(id)
   {
      return mGroup.getElementByID(id);
   }
   static function islandRollOverEvent(e)
   {
      Hud.setPointer("elementName",e.mapElement.getName());
   }
   static function dockRollOverEvent(e)
   {
      Hud.setPointer("dock");
   }
   static function dockPressEvent(e)
   {
      trace("moving to dock position : " + e.position);
      dispatchEvent({type:"MoveToDock",position:e.position,mapElement:e.mapElement});
   }
}
