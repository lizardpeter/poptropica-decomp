class CannonManager
{
   var mContainer;
   var mGroup;
   var EFFECTS_UPDATE_WAIT = 1;
   function CannonManager(container)
   {
      utils.Logger.log("CannonManager :: init : " + container,utils.Logger.ALL);
      this.mContainer = container;
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function reset()
   {
      this.mGroup.applyToAll("reset");
   }
   function setTarget(target)
   {
      this.mGroup.applyToAll("setTarget",[target]);
   }
   function deactivate()
   {
      this.mGroup.applyToAll("deactivate");
   }
   function activate()
   {
      this.mGroup.applyToAll("activate");
   }
   function destroy()
   {
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
      this.mContainer = null;
   }
   function update(cameraOffset)
   {
      this.mGroup.groupApply(0,"update",[cameraOffset]);
   }
   function checkHits(clip)
   {
      var _loc4_ = this.mGroup.getGroup(0);
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = Cannon(_loc4_[_loc2_]).checkHits(clip);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function add(clip)
   {
      var _loc2_;
      _loc2_ = new Cannon(this.mContainer,clip);
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      return _loc2_;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function getTotal()
   {
      return this.mGroup.getTotalGroupElements(0);
   }
   function addElements()
   {
      var _loc2_;
      for(var _loc3_ in this.mContainer)
      {
         _loc2_ = this.mContainer[_loc3_];
         if(_loc2_.type == "cannon")
         {
            this.add(_loc2_);
         }
      }
   }
}
