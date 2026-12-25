class BuildingManager
{
   var mTotalDestroyed = 0;
   var mTotalSaved = 0;
   var EFFECTS_UPDATE_WAIT = 1;
   function BuildingManager(container, vector)
   {
      utils.Logger.log("BuildingManager :: init : " + container, utils.Logger.ALL);
      this.mContainer = container;
      this.mVector = vector;
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function reset()
   {
      this.mTotalDestroyed = 0;
      this.mTotalSaved = 0;
      this.resetBuildings();
   }
   function getIdealTarget()
   {
      var _loc4_ = this.mGroup.getAllElements();
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc4_.length; _loc2_++)
      {
         _loc3_ = _loc4_[_loc2_];
         if(!_loc3_.isBurning())
         {
            return _loc3_;
         }
      }
      return null;
   }
   function destroy()
   {
      var _loc3_ = this.mGroup.getAllElements();
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_ = _loc3_[_loc2_];
      }
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
      this.mContainer = null;
   }
   function update(cameraOffset)
   {
      this.mGroup.groupApply(0, "update", [cameraOffset]);
   }
   function add(clip)
   {
      var _loc2_ = new Building(this.mContainer, clip);
      _loc2_.addEventListener("MaxDamage", Delegate.create(this, this.maxDamageEvent));
      _loc2_.addEventListener("Burning", Delegate.create(this, this.burningEvent));
      _loc2_.addEventListener("Extinguished", Delegate.create(this, this.extinguishedEvent));
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      _loc2_.setRepairRate(this.mRepairRate);
      _loc2_.setBurnRate(this.mBurnRate);
      return _loc2_;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function checkHits(actor)
   {
      this.mGroup.groupApply(0, "checkHits", [actor]);
   }
   function resetBuildings()
   {
      this.mGroup.groupApply(0, "reset");
   }
   function getBuildingLocations()
   {
      var _loc4_ = new Array();
      var _loc3_ = this.mGroup.getAllElements();
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_.push(<Building>(_loc3_[_loc2_]).__get__position());
      }
      return _loc4_;
   }
   function showDamage(show)
   {
      this.mGroup.groupApply(0, "showDamage", [show]);
   }
   function setRepairRate(rate)
   {
      this.mGroup.groupApply(0, "setRepairRate", [rate]);
      this.mRepairRate = rate;
   }
   function setBurnRate(rate)
   {
      this.mGroup.groupApply(0, "setBurnRate", [rate]);
      this.mBurnRate = rate;
   }
   function addBuildings()
   {
      var _loc2_ = undefined;
      for(var _loc3_ in this.mVector)
      {
         _loc2_ = this.mVector[_loc3_];
         if(_loc2_.type == "building")
         {
            this.add(_loc2_);
         }
      }
   }
   function burningEvent(event) /*: 6 5 */
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.dispatchEvent({type: "buildingBurning", name: <MovieClip>(_loc2_.getClip())._name});
   }
   function extinguishedEvent(event) /*: 8 7 */
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mTotalSaved++;
      this.dispatchEvent({type: "buildingExtinguished", saved: this.mTotalSaved, remaining: this.mGroup.getTotalGroupElements(0) - (this.mTotalDestroyed + this.mTotalSaved), name: <MovieClip>(_loc2_.getClip())._name});
   }
   function maxDamageEvent(event) /*: 8 7 */
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mTotalDestroyed++;
      _loc2_.collapse();
      this.dispatchEvent({type: "buildingDestroyed", saved: this.mTotalSaved, remaining: this.mGroup.getTotalGroupElements(0) - (this.mTotalDestroyed + this.mTotalSaved), name: <MovieClip>(_loc2_.getClip())._name});
   }
}
