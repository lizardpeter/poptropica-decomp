class entity.Location extends entity.DisplayEntity
{
   var _entrancePosition;
   var _name;
   var _sceneData;
   var dispatchEvent;
   var _lock = false;
   var _rotation = 0;
   function Location(clip, rotation)
   {
      super();
      super.clip = clip;
      this._rotation = rotation;
      super.clip.onPress = Delegate.create(this,this.pressed);
      super.clip.onRollOver = Delegate.create(this,this.rollover);
      this._entrancePosition = new flash.geom.Point(super.x,super.y);
      mx.events.EventDispatcher.initialize(this);
   }
   function get rotation()
   {
      return this._rotation;
   }
   function setSceneData(sceneData)
   {
      this._sceneData = sceneData;
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this._lock = lockNow;
   }
   function get name()
   {
      return this._name;
   }
   function getScene()
   {
      return this._sceneData;
   }
   function rollover()
   {
      if(!this._lock)
      {
         this.dispatchEvent({type:"LocationRollOver",entity:this});
      }
   }
   function pressed()
   {
      if(!this._lock)
      {
         this.dispatchEvent({type:"LocationPress",position:this.getEntrancePosition(),entity:this});
      }
   }
   function getEntrancePosition()
   {
      return this._entrancePosition;
   }
}
