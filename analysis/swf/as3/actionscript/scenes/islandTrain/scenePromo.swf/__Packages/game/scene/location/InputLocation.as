class game.scene.location.InputLocation extends game.scene.location.Location
{
   var _activationBar;
   var _activationBarContainer;
   var _button;
   var _clip;
   var _orderType;
   var dispatchEvent;
   var _activationTime = 100;
   var _superType = game.scene.location.LocationType.INPUT_LOCATION;
   var PROGRESS_BAR_ASSET = "bar";
   function InputLocation(clip, button)
   {
      super(clip);
      this._button = button;
      this._button.onRollOver = Delegate.create(this,this.rollOverEvent);
      this._button.onPress = Delegate.create(this,this.pressEvent);
      this._button.onRelease = Delegate.create(this,this.releaseEvent);
      this._button.onRollOut = Delegate.create(this,this.releaseEvent);
      this._button.onDragOut = Delegate.create(this,this.releaseEvent);
   }
   function reset()
   {
      this._activationBar.removeClip();
   }
   function update()
   {
      this._activationBar.update();
   }
   function get activationTime()
   {
      return this._activationTime;
   }
   function set activationTime(activationTime)
   {
      this._activationTime = activationTime;
      this._activationBar.activationTime = activationTime;
   }
   function createActivationBar(x, y)
   {
      this._activationBarContainer = this._clip.createEmptyMovieClip("activationBarContainer",this._clip.getNextHighestDepth());
      this._activationBar = new ActivationBar(this._activationBarContainer,this.PROGRESS_BAR_ASSET,this._activationTime);
      this._activationBar.x = 0;
      this._activationBar.y = 0;
      this._activationBarContainer._xscale = 100 - (100 - this._clip._xscale);
      this._activationBarContainer._yscale = 100 - (100 - this._clip._yscale);
      this._activationBar.addEventListener("ActivationComplete",Delegate.create(this,this.activationCompleteEvent));
      this._activationBarContainer.onEnterFrame = Delegate.create(this,this.update);
   }
   function begin()
   {
      trace("location : begin : " + this.orderType);
      this._activationBar.begin();
   }
   function end()
   {
      this._activationBar.end();
   }
   function activationCompleteEvent(event)
   {
      this.dispatchEvent({type:"Ready",id:super.id,locationType:super.type,orderType:this.orderType,label:super.label});
   }
   function rollOverEvent(event)
   {
      this.dispatchEvent({type:"RollOver",id:super.id,locationType:super.type,orderType:this.orderType,label:super.label});
   }
   function pressEvent(event)
   {
      this.dispatchEvent({type:"Press",id:super.id,locationType:super.type,orderType:this.orderType,label:super.label});
   }
   function releaseEvent(event)
   {
      this.dispatchEvent({type:"Release",id:super.id,locationType:super.type,orderType:this.orderType,label:super.label});
   }
   function get superType()
   {
      return this._superType;
   }
   function get orderType()
   {
      return this._orderType;
   }
   function set orderType(orderType)
   {
      this._orderType = orderType;
   }
}
