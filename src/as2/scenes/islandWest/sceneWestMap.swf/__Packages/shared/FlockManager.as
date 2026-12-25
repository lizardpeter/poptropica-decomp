class shared.FlockManager
{
   var mNextGroupID = 0;
   var RANGE = 250;
   var mHerdCows = true;
   var mAvoidTarget = null;
   var mAvoidTargetElement = null;
   var MINIMUM_ELEMENTS_IN_POSITION = 3;
   function FlockManager(scope, mapGrid, mapContainer) /*: 5 4 2 3 */
   {
      this.mScope = scope;
      this.mMapGrid = mapGrid;
      this.mMapContainer = mapContainer;
      this.mMapGrid.addEventListener("VisibleNodeUpdate", Delegate.create(this, this.visibleNodeUpdateEvent));
      this.mGroup = new GroupManager();
      this.TARGET_GRID_POSITION_MIN = new flash.geom.Point(22, 22);
      this.TARGET_GRID_POSITION_MAX = new flash.geom.Point(25, 25);
      this.mElementsInPosition = new Array();
      this.mElementFinalPositions = [new flash.geom.Point(2800, 2069), new flash.geom.Point(2748, 2051), new flash.geom.Point(2800, 2010)];
      mx.events.EventDispatcher.initialize(this);
   }
   function setCorralRange(min, max) /*: 4 3 2 */
   {
      this.TARGET_GRID_POSITION_MIN = min;
      this.TARGET_GRID_POSITION_MAX = max;
   }
   function removeElement(id, groupID)
   {
      var _loc2_ = this.mGroup.getElementByID(id, groupID);
      this.mGroup.removeGroupedElement(id, groupID);
      _loc2_.removePending(true);
   }
   function addToFlock(mapElement, groupID)
   {
      this.mMapGrid.addElement(mapElement);
      var _loc3_ = this.mGroup.addElement(mapElement, undefined, groupID);
      mapElement.setID(_loc3_);
      mapElement.setGridPosition(shared.MapGrid.convertToGridPosition(mapElement.getPosition()));
      mapElement.setMapContainer(this.mMapContainer);
      if(this.mAvoidTargetElement != null)
      {
         mapElement.setAvoidTargetElement(this.mAvoidTargetElement);
      }
   }
   function createFlock(position, total, totalSpecial, assets, specialAsset, width, height, lockAll, canJump) /*: 13 6 5 7 12 9 10 11 8 0 */
   {
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ < total; _loc2_++)
      {
         _loc3_ = new flash.geom.Point(position.x + utils.Utils.getRandomNumber(0, width, Math.floor), position.y + utils.Utils.getRandomNumber(0, height, Math.floor));
         if(_loc2_ >= total - totalSpecial)
         {
            _loc4_ = this.createCow(_loc3_, specialAsset, this.mNextGroupID, true);
         }
         else
         {
            _loc4_ = this.createCow(_loc3_, utils.Utils.pickRandomElement(assets), this.mNextGroupID, false);
         }
         if(lockAll)
         {
            _loc4_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
         }
      }
      this.mNextGroupID++;
   }
   function update()
   {
      var _loc2_ = undefined;
      for(var _loc4_ = 0; _loc4_ < this.mVisibleElements.length; _loc4_++)
      {
         _loc2_ = this.mVisibleElements[_loc4_];
         if(_loc2_.isRemovePending())
         {
            this.mMapGrid.removeElement(_loc2_);
            _loc2_.destroy();
            this.mVisibleElements.splice(_loc4_, 1);
            _loc4_--;
            break;
         }
         <horse.mapElement.Cow>(_loc2_).update();
         _loc5_ = <horse.mapElement.Cow>(_loc2_).getLastGridPosition();
         _loc3_ = shared.MapGrid.convertToGridPosition(_loc2_.getPosition());
         if(this.mHerdCows)
         {
            if(!_loc3_.equals(_loc5_))
            {
               this.mMapGrid.moveElement(_loc2_, _loc5_, _loc3_);
               <horse.mapElement.Cow>(_loc2_).setGridPosition(_loc3_);
               if(<horse.mapElement.Cow>(_loc2_).canCorral())
               {
                  if(!utils.ArrayUtils.searchArray(<horse.mapElement.Cow>(_loc2_).getID(), this.mElementsInPosition))
                  {
                     if(_loc3_.x >= this.TARGET_GRID_POSITION_MIN.x && _loc3_.x <= this.TARGET_GRID_POSITION_MAX.x && _loc3_.y >= this.TARGET_GRID_POSITION_MIN.y && _loc3_.y <= this.TARGET_GRID_POSITION_MAX.y)
                     {
                        this.addElementInPositionID(<horse.mapElement.Cow>(_loc2_).getID());
                        <horse.mapElement.Cow>(_loc2_).setAvoidTargetElement(null);
                        <horse.mapElement.Cow>(_loc2_).setCanCorral(false);
                        <horse.mapElement.Cow>(_loc2_).setMaxVelocity(2);
                        <horse.mapElement.Cow>(_loc2_).moveToTarget(new flash.geom.Point(utils.Utils.getRandomNumber(this.TARGET_GRID_POSITION_MIN.x * 100 + 25, this.TARGET_GRID_POSITION_MAX.x * 100 - 25), utils.Utils.getRandomNumber(this.TARGET_GRID_POSITION_MIN.y * 100 + 25, this.TARGET_GRID_POSITION_MAX.y * 100 - 25)));
                        return;
                     }
                     else
                     {
                     }
                  }
               }
            }
         }
      }
   }
   function getLassoElements()
   {
      var _loc3_ = new Array();
      for(var _loc2_ = 0; _loc2_ < this.mVisibleElements.length; _loc2_++)
      {
         if(<horse.mapElement.Cow>(this.mVisibleElements[_loc2_]).canCorral())
         {
            _loc3_.push(this.mVisibleElements[_loc2_]);
         }
      }
      return _loc3_;
   }
   function getVisibleElements()
   {
      return this.mVisibleElements;
   }
   function setAvoidTarget(target)
   {
      this.mAvoidTarget = target;
      for(var _loc2_ = 0; _loc2_ < this.mNextGroupID; _loc2_++)
      {
         this.mGroup.groupApply(_loc2_, "setAvoidTarget", [target]);
      }
   }
   function setAvoidTargetElement(target)
   {
      this.mAvoidTargetElement = target;
      this.mAvoidTarget = target.getClip();
      for(var _loc2_ = 0; _loc2_ < this.mNextGroupID; _loc2_++)
      {
         this.mGroup.groupApply(_loc2_, "setAvoidTargetElement", [target]);
      }
   }
   function createCow(position, asset, groupID, canCorral) /*: 8 4 7 6 5 */
   {
      var _loc2_ = new horse.mapElement.Cow(this.mScope, position, asset, canCorral);
      this.mMapGrid.addElement(_loc2_);
      var _loc3_ = this.mGroup.addElement(_loc2_, undefined, groupID);
      _loc2_.setID(_loc3_);
      _loc2_.setGridPosition(shared.MapGrid.convertToGridPosition(position));
      _loc2_.setMapContainer(this.mMapContainer);
      if(this.mAvoidTargetElement != null)
      {
         _loc2_.setAvoidTargetElement(this.mAvoidTargetElement);
      }
      return _loc2_;
   }
   function setHerding(herd)
   {
      this.mHerdCows = herd;
   }
   function checkTerrainHits(clip, fence) /*: 6 5 4 */
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mVisibleElements.length; _loc2_++)
      {
         _loc3_ = this.mVisibleElements[_loc2_];
         <horse.mapElement.Cow>(_loc3_).checkTerrainHits(clip, fence);
      }
   }
   function addElementInPositionID(id) /*: 7 3 */
   {
      for(var _loc2_ = 0; _loc2_ < this.mElementsInPosition.length; _loc2_++)
      {
         if(this.mElementsInPosition[_loc2_] == id)
         {
            return;
         }
      }
      this.mElementsInPosition.push(id);
      this.dispatchEvent({type: "ElementInPosition", total: this.mElementsInPosition.length, minimum: this.MINIMUM_ELEMENTS_IN_POSITION, id: id});
   }
   function removeElementInPositionID(id)
   {
      utils.ArrayUtils.removeElement(id, this.mElementsInPosition);
   }
   function visibleNodeUpdateEvent()
   {
      this.mVisibleElements = new Array();
      var _loc4_ = this.mGroup.getAllElements();
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc4_.length; _loc2_++)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.isVisible())
         {
            this.mVisibleElements.push(_loc3_);
         }
      }
   }
}
