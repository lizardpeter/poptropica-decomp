class shared.mapElement.Location
{
   var dispatchEvent;
   var mClip;
   var mEntrancePosition;
   var mName;
   var mSceneData;
   var mLock = false;
   var mRotation = 0;
   function Location(clip, rotation)
   {
      this.mClip = clip;
      this.mRotation = rotation;
      this.mClip.onPress = Delegate.create(this,this.entrancePress);
      this.mClip.onRollOver = Delegate.create(this,this.entranceRollOver);
      this.mEntrancePosition = new flash.geom.Point(this.mClip._x,this.mClip._y);
      mx.events.EventDispatcher.initialize(this);
   }
   function getRotation()
   {
      return this.mRotation;
   }
   function setSceneData(sceneData)
   {
      this.mSceneData = sceneData;
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
   }
   function getName()
   {
      return this.mName;
   }
   function getScene()
   {
      return this.mSceneData;
   }
   function entranceRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"EntranceRollOver",scene:this.mSceneData});
      }
   }
   function locationRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"LocationRollOver",scene:this.mSceneData});
      }
   }
   function entrancePress()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"EntrancePress",position:this.getEntrancePosition(),scene:this.mSceneData});
      }
   }
   function getEntrancePosition()
   {
      return this.mEntrancePosition;
   }
}
