class BuildingManager
{
   var dispatchEvent;
   var mContainer;
   var mGroup;
   var mTotalDestroyed = 0;
   var EFFECTS_UPDATE_WAIT = 1;
   function BuildingManager(container)
   {
      utils.Logger.log("BuildingManager :: init : " + container,utils.Logger.ALL);
      this.mContainer = container;
      this.mGroup = new GroupManager();
      this.addBuildings();
      mx.events.EventDispatcher.initialize(this);
   }
   function reset()
   {
      this.mTotalDestroyed = 0;
      this.resetBuildings();
   }
   function getIdealTarget()
   {
      var _loc4_ = this.mGroup.getAllElements();
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(!_loc3_.isBurning())
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function destroy()
   {
      var _loc3_ = this.mGroup.getAllElements();
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
      this.mContainer = null;
   }
   function update(cameraOffset)
   {
      this.mGroup.groupApply(0,"update",[cameraOffset]);
   }
   function add(clip)
   {
      var _loc2_ = new Building(this.mContainer,clip);
      clip.cacheAsBitmap = true;
      _loc2_.addEventListener("MaxDamage",Delegate.create(this,this.maxDamageEvent));
      _loc2_.addEventListener("Burning",Delegate.create(this,this.burningEvent));
      _loc2_.addEventListener("Extinguished",Delegate.create(this,this.extinguishedEvent));
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      return _loc2_;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function checkHits(actor)
   {
      this.mGroup.groupApply(0,"checkHits",[actor]);
   }
   function resetBuildings()
   {
      this.mGroup.groupApply(0,"reset");
   }
   function addBuildings()
   {
      var _loc2_;
      for(var _loc3_ in this.mContainer.buildings)
      {
         _loc2_ = this.mContainer.buildings[_loc3_];
         if(String(_loc2_._name).indexOf("building") > -1)
         {
            this.add(_loc2_);
         }
      }
   }
   function burningEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.dispatchEvent({type:"buildingBurning",name:MovieClip(_loc2_.getClip())._name});
   }
   function extinguishedEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.dispatchEvent({type:"buildingExtinguished",name:MovieClip(_loc2_.getClip())._name});
   }
   function maxDamageEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mTotalDestroyed = this.mTotalDestroyed + 1;
      _loc2_.collapse();
      this.dispatchEvent({type:"buildingDestroyed",remaining:this.mGroup.getTotalGroupElements(0) - this.mTotalDestroyed,name:MovieClip(_loc2_.getClip())._name});
   }
}
