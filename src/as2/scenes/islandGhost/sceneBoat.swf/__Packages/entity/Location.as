class entity.Location extends entity.DisplayEntity
{
   var _lock = false;
   var _rotation = 0;
   function Location(clip, rotation)
   {
      super();
      super.__set__clip(clip);
      this._rotation = rotation;
      super.__get__clip().onPress = Delegate.create(this, this.pressed);
      super.__get__clip().onRollOver = Delegate.create(this, this.rollover);
      this._entrancePosition = new flash.geom.Point(super.__get__x(), super.__get__y());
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
   function rollover() /*: 4 */
   {
      if(!this._lock)
      {
         this.dispatchEvent({type: "LocationRollOver", entity: this});
      }
   }
   function pressed() /*: 5 */
   {
      if(!this._lock)
      {
         this.dispatchEvent({type: "LocationPress", position: this.getEntrancePosition(), entity: this});
      }
   }
   function getEntrancePosition()
   {
      return this._entrancePosition;
   }
}
