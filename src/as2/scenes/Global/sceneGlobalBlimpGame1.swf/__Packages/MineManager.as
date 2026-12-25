class MineManager
{
   var mMinesDeployed = 0;
   var EFFECTS_UPDATE_WAIT = 1;
   function MineManager(container)
   {
      utils.Logger.log("MineManager :: init : " + container, utils.Logger.ALL);
      this.mContainer = container;
      this.mPyroContainer = this.mContainer.createEmptyMovieClip("pyroContainer" + this.mContainer.getNextHighestDepth(), this.mContainer.getNextHighestDepth());
      this.mPyro = new fx.Pyro(this.mPyroContainer);
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function reset()
   {
      this.mMinesDeployed = 0;
      this.mGroup.applyToAll("reset");
   }
   function startDeploy(actor, player)
   {
      var _loc3_ = this.mGroup.getElementByIndex(this.mMinesDeployed);
      if(_loc3_ != undefined)
      {
         this.mMinesDeployed++;
         _loc3_.deploy(actor.getPosition());
         if(_loc3_.toString() == "followerMine")
         {
            <FollowerMine>(_loc3_).setTarget(player.getClip());
         }
         _global.setTimeout(Delegate.create(this, this.startDeploy, actor, player), 500);
      }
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
   function update(cameraOffset)
   {
      this.mGroup.groupApply(0, "update", [cameraOffset]);
      this.mPyro.update(cameraOffset.x - com.poptropica.models.PopModelConst.__get__gameplayX(), cameraOffset.y - com.poptropica.models.PopModelConst.__get__gameplayY());
   }
   function add(clip, type)
   {
      var _loc2_ = undefined;
      switch(type)
      {
         case "mine":
            _loc2_ = new Mine(this.mContainer, clip);
            _loc2_.addEventListener("Exploded", Delegate.create(this, this.explodedEvent));
            break;
         case "followerMine":
            _loc2_ = new FollowerMine(this.mContainer, clip);
            _loc2_.addEventListener("Exploded", Delegate.create(this, this.explodedEvent));
            break;
         case "pulseMine":
            _loc2_ = new PulseMine(this.mContainer, clip);
            _loc2_.addEventListener("Pulse", Delegate.create(this, this.pulseEvent));
            break;
      }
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
   function checkHits(actor)
   {
      this.mGroup.groupApply(0, "checkProximity", [actor.getClip()]);
   }
   function addMines()
   {
      var _loc2_ = undefined;
      for(var _loc3_ in this.mContainer)
      {
         _loc2_ = this.mContainer[_loc3_];
         if(String(_loc2_.type).indexOf("mine") > -1 || String(_loc2_.type).indexOf("Mine") > -1)
         {
            this.add(_loc2_, _loc2_.type);
         }
      }
   }
   function explodedEvent(event) /*: 8 7 */
   {
      var _loc3_ = this.mGroup.getElementByID(event.id);
      var _loc2_ = _loc3_.getClip();
      var _loc4_ = new flash.geom.Point(_loc2_._x, _loc2_._y);
      this.mPyro.createExplosion(_loc4_.x, _loc4_.y, ["mineChunk3", "mineChunk4", "mineChunk4", "mineChunk4", "mineChunk4"], "trail");
      this.dispatchEvent({type: "MineExploded", position: _loc4_, force: 20});
      _loc3_.destroy();
   }
   function pulseEvent(event) /*: 8 7 */
   {
      var _loc3_ = this.mGroup.getElementByID(event.id);
      var _loc2_ = _loc3_.getClip();
      var _loc4_ = new flash.geom.Point(_loc2_._x, _loc2_._y);
      this.mPyro.createSmallExplosion(_loc4_.x, _loc4_.y, 14737663);
      this.dispatchEvent({type: "MineExploded", position: _loc4_, force: 10});
   }
}
