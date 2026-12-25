class helicopter.HidingSpotManager
{
   var mNextSpotGroup = 0;
   var mMovingTarget = false;
   var MOVE_RATE = 1;
   var MIN_WAIT_TIME = 0.5;
   var MAX_WAIT_TIME = 1.5;
   function HidingSpotManager(scope, mapGrid)
   {
      this.mScope = scope;
      this.mMapGrid = mapGrid;
      this.mGroup = new GroupManager();
      this.mAvailableGroups = new Array();
      this.mTimer = new FrameTimer(scope);
      mx.events.EventDispatcher.initialize(this);
   }
   function createSpot(position, offset)
   {
      var _loc2_ = new helicopter.mapElement.HidingSpot(this.mScope, position, offset);
      _loc2_.setID(this.mGroup.addElement(_loc2_, undefined, this.mNextSpotGroup));
   }
   function startTargetMovement()
   {
      this.mMovingTarget = true;
      utils.ArrayUtils.shuffleArray(this.mAvailableGroups);
      this.mCurrentGroupIndex = 0;
      this.moveToNextRandomNode();
   }
   function stopTargetMovement()
   {
      this.mMovingTarget = false;
      this.mTimer.clearTimer(this.mWaitTimer);
   }
   function moveToNextRandomNode()
   {
      var _loc2_ = this.mAvailableGroups[this.mCurrentGroupIndex];
      var _loc3_ = this.mGroup.getRandomElement(_loc2_);
      this.mTarget.moveToTarget(_loc3_.getPosition());
      trace(this.mCurrentGroupIndex + "/" + this.mAvailableGroups.length + " Moving to position : " + _loc3_.getPosition() + " group : " + _loc2_);
      if(this.mCurrentGroupIndex < this.mAvailableGroups.length - 1)
      {
         this.mCurrentGroupIndex++;
      }
      else
      {
         this.mCurrentGroupIndex = 0;
         utils.ArrayUtils.shuffleArray(this.mAvailableGroups);
      }
   }
   function addGroupedSpots(spots)
   {
      for(var _loc2_ = 0; _loc2_ < spots.length; _loc2_++)
      {
         this.createSpot(shared.MapGrid.convertToMapPosition(spots[_loc2_]));
      }
      this.mAvailableGroups.push(this.mNextSpotGroup);
      this.mNextSpotGroup++;
   }
   function addTarget(target)
   {
      this.mTarget = target;
      this.mTarget.addEventListener("ReachedTarget", Delegate.create(this, this.yetiReachedDestination));
   }
   function lockLocation(id)
   {
      var _loc2_ = this.getElementByID(id);
      _loc2_.lock(true);
   }
   function getLocations()
   {
      return this.mGroup.getAllElements();
   }
   function getElementByID(id)
   {
      return this.mGroup.getElementByID(id);
   }
   function yetiReachedDestination()
   {
      if(this.mMovingTarget)
      {
         _loc2_ = utils.Utils.getRandomNumber(this.MIN_WAIT_TIME, this.MAX_WAIT_TIME);
         this.mWaitTimer = this.mTimer.setTimer(_loc2_, Delegate.create(this, this.moveToNextRandomNode));
      }
   }
}
