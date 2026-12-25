class shared.mapElement.Location extends shared.mapElement.MapElement
{
   var dispatchEvent;
   var mAsset;
   var mContainer;
   var mEntrancePosition;
   var mInteractionClip;
   var mName;
   var mPosition;
   var mSceneData;
   var mScope;
   var setDimensions;
   var mLock = false;
   var mVisible = true;
   var mOnlyInteraction = false;
   function Location(scope, position, asset, width, height, onlyInteraction)
   {
      super(scope,position,asset);
      this.mOnlyInteraction = onlyInteraction;
      this.setDimensions(width,height);
      mx.events.EventDispatcher.initialize(this);
   }
   function display(scope)
   {
      var _loc3_;
      if(!this.mOnlyInteraction)
      {
         _loc3_ = super.displayAsBitmap(scope);
         _loc3_._visible = this.mVisible;
      }
      var _loc0_;
      _loc3_ = this.mInteractionClip = this.mScope.attachMovie(this.mAsset + "_hit",this.mAsset + "_hit",this.mScope.getNextHighestDepth());
      this.mInteractionClip._x = this.mPosition.x;
      this.mInteractionClip._y = this.mPosition.y;
      this.mInteractionClip.entrance.onPress = Delegate.create(this,this.entrancePress);
      this.mInteractionClip.entrance.onRollOver = Delegate.create(this,this.entranceRollOver);
      super.showDisplayElements(true);
      if(!this.mEntrancePosition)
      {
         this.mEntrancePosition = this.mPosition;
      }
      return _loc3_;
   }
   function setSceneData(sceneData)
   {
      this.mSceneData = sceneData;
   }
   function setEntrancePosition(position)
   {
      this.mEntrancePosition = position;
   }
   function hide()
   {
      super.hide();
      super.showDisplayElements(false);
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
   }
   function setVisible(visible)
   {
      if(visible == undefined)
      {
         visible = true;
      }
      this.mVisible = visible;
   }
   function getName()
   {
      return this.mName;
   }
   function getScene()
   {
      return this.mSceneData;
   }
   function getHitClip()
   {
      return this.mContainer;
   }
   function entranceRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"EntranceRollOver"});
      }
   }
   function locationRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"LocationRollOver"});
      }
   }
   function entrancePress()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"EntrancePress",position:this.getEntrancePosition(),mapElement:this});
      }
   }
   function getEntrancePosition()
   {
      return this.mEntrancePosition;
   }
}
