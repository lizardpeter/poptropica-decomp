class jeep.FlockManager
{
   var TARGET_GRID_POSITION_MAX;
   var TARGET_GRID_POSITION_MIN;
   var dispatchEvent;
   var mElementFinalPositions;
   var mElementsInPosition;
   var mGroup;
   var mMapGrid;
   var mScope;
   var mVisibleElements;
   var mNextGroupID = 0;
   var RANGE = 250;
   var mHerdGoats = true;
   var mAvoidTarget = null;
   var MINIMUM_ELEMENTS_IN_POSITION = 3;
   function FlockManager(scope, mapGrid)
   {
      this.mScope = scope;
      this.mMapGrid = mapGrid;
      this.mMapGrid.addEventListener("VisibleNodeUpdate",Delegate.create(this,this.visibleNodeUpdateEvent));
      this.mGroup = new GroupManager();
      this.TARGET_GRID_POSITION_MIN = new flash.geom.Point(27,18);
      this.TARGET_GRID_POSITION_MAX = new flash.geom.Point(31,21);
      this.mElementsInPosition = new Array();
      this.mElementFinalPositions = [new flash.geom.Point(2800,2069),new flash.geom.Point(2748,2051),new flash.geom.Point(2800,2010)];
      mx.events.EventDispatcher.initialize(this);
   }
   function createFlock(position, total, totalSpecial, assets, specialAsset, width, height, lockAll)
   {
      var _loc3_;
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < total)
      {
         _loc3_ = new flash.geom.Point(position.x + utils.Utils.getRandomNumber(0,width,Math.floor),position.y + utils.Utils.getRandomNumber(0,height,Math.floor));
         if(_loc2_ >= total - totalSpecial)
         {
            _loc4_ = this.createGoat(_loc3_,specialAsset,this.mNextGroupID);
         }
         else
         {
            _loc4_ = this.createGoat(_loc3_,utils.Utils.pickRandomElement(assets),this.mNextGroupID);
         }
         if(lockAll)
         {
            _loc4_.lock();
         }
         _loc2_ = _loc2_ + 1;
      }
      this.mNextGroupID = this.mNextGroupID + 1;
   }
   function update()
   {
      var _loc2_;
      var _loc4_ = 0;
      var _loc5_;
      var _loc3_;
      while(_loc4_ < this.mVisibleElements.length)
      {
         _loc2_ = this.mVisibleElements[_loc4_];
         jeep.mapElement.Goat(_loc2_).update();
         _loc5_ = jeep.mapElement.Goat(_loc2_).getLastGridPosition();
         _loc3_ = shared.MapGrid.convertToGridPosition(_loc2_.getPosition());
         if(this.mHerdGoats)
         {
            if(!_loc3_.equals(_loc5_))
            {
               this.mMapGrid.moveElement(_loc2_,_loc5_,_loc3_);
               jeep.mapElement.Goat(_loc2_).setGridPosition(_loc3_);
               if(jeep.mapElement.Goat(_loc2_).getType() == "spottedGoat")
               {
                  if(!utils.ArrayUtils.searchArray(jeep.mapElement.Goat(_loc2_).getID(),this.mElementsInPosition))
                  {
                     if(_loc3_.x >= this.TARGET_GRID_POSITION_MIN.x && _loc3_.x <= this.TARGET_GRID_POSITION_MAX.x && _loc3_.y >= this.TARGET_GRID_POSITION_MIN.y && _loc3_.y <= this.TARGET_GRID_POSITION_MAX.y)
                     {
                        this.addElementInPositionID(jeep.mapElement.Goat(_loc2_).getID());
                        jeep.mapElement.Goat(_loc2_).setAvoidTarget(null);
                        jeep.mapElement.Goat(_loc2_).moveToTarget(this.mElementFinalPositions[this.mElementsInPosition.length - 1]);
                        return undefined;
                     }
                  }
               }
            }
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function setAvoidTarget(target)
   {
      this.mAvoidTarget = target;
      var _loc2_ = 0;
      while(_loc2_ < this.mNextGroupID)
      {
         this.mGroup.groupApply(_loc2_,"setAvoidTarget",[target]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function createGoat(position, asset, groupID)
   {
      var _loc2_ = new jeep.mapElement.Goat(this.mScope,position,asset);
      this.mMapGrid.addElement(_loc2_);
      var _loc3_ = this.mGroup.addElement(_loc2_,undefined,groupID);
      _loc2_.setID(_loc3_);
      _loc2_.setGridPosition(shared.MapGrid.convertToGridPosition(position));
      if(this.mAvoidTarget != null)
      {
         _loc2_.setAvoidTarget(this.mAvoidTarget);
      }
      return _loc2_;
   }
   function setHerding(herd)
   {
      this.mHerdGoats = herd;
   }
   function addElementInPositionID(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mElementsInPosition.length)
      {
         if(this.mElementsInPosition[_loc2_] == id)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.mElementsInPosition.push(id);
      trace("GOATS IN POSITION : " + this.mElementsInPosition.length);
      if(this.mElementsInPosition.length >= this.MINIMUM_ELEMENTS_IN_POSITION)
      {
         this.mHerdGoats = false;
         this.dispatchEvent({type:"MinimumElementsInPosition"});
      }
      else
      {
         this.dispatchEvent({type:"ElementInPosition",total:this.mElementsInPosition.length,minimum:this.MINIMUM_ELEMENTS_IN_POSITION});
      }
   }
   function removeElementInPositionID(id)
   {
      utils.ArrayUtils.removeElement(id,this.mElementsInPosition);
   }
   function visibleNodeUpdateEvent()
   {
      this.mVisibleElements = new Array();
      var _loc4_ = this.mGroup.getAllElements();
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.isVisible())
         {
            this.mVisibleElements.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
