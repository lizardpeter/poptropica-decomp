class RockManager
{
   var mContainer;
   var mGroup;
   var mPyro;
   var mPyroContainer;
   var ASSET = "rock";
   var FLOOR = 1350;
   function RockManager(container)
   {
      utils.Logger.log("RockManager :: init : " + container,utils.Logger.ALL);
      this.mContainer = container;
      this.mPyroContainer = this.mContainer.createEmptyMovieClip("pyroContainer" + this.mContainer.getNextHighestDepth(),this.mContainer.getNextHighestDepth());
      this.mPyro = new fx.Pyro(this.mPyroContainer);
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
   function destroy()
   {
      this.mGroup.applyToAll("destroy");
      this.mPyro.destroy();
      this.mPyroContainer.removeMovieClip();
      delete this.mPyroContainer;
      this.mGroup.deleteAllElements();
      this.mContainer = null;
   }
   function update(cameraOffset, targetOffset)
   {
      var _loc3_ = this.mGroup.getAllElements();
      var _loc2_;
      for(var _loc5_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc5_];
         if(_loc2_.isDropping() && _loc2_.getClip()._y > this.FLOOR)
         {
            this.removeElement(_loc2_);
         }
         else
         {
            _loc2_.update(targetOffset);
         }
      }
      this.mPyro.update(cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX,cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY);
   }
   function checkHits(clip)
   {
      var _loc3_ = this.mGroup.getGroup(0);
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(Rock(_loc3_[_loc2_]).isDropping())
         {
            _loc4_ = Rock(_loc3_[_loc2_]).checkHits(clip);
            if(_loc4_)
            {
               this.exploded(_loc3_[_loc2_]);
               return _loc4_;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function drop(velocity)
   {
      this.mGroup.groupApply(0,"drop",[velocity]);
   }
   function add()
   {
      var _loc3_ = this.mContainer.getNextHighestDepth();
      var _loc4_ = this.mContainer.attachMovie(this.ASSET,this.ASSET + _loc3_,_loc3_);
      var _loc2_ = new Rock(this.mContainer,_loc4_);
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      return _loc2_;
   }
   function getClip()
   {
      return this.mContainer.hit;
   }
   function getTotal()
   {
      return this.mGroup.getTotalGroupElements(0);
   }
   function exploded(element)
   {
      var _loc2_ = element.getClip();
      var _loc3_ = new flash.geom.Point(_loc2_._x,_loc2_._y);
      this.mPyro.createSmallExplosion(_loc3_.x,_loc3_.y,13421772);
      this.removeElement(element);
   }
   function removeElement(element)
   {
      this.mGroup.removeElement(element.getID());
      element.destroy();
   }
}
