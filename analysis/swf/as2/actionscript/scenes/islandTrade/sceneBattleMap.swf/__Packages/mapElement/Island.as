class mapElement.Island extends mapElement.MapElement
{
   var dispatchEvent;
   var mAsset;
   var mContainer;
   var mDockPosition;
   var mInteractionClip;
   var mMapPosition;
   var mName;
   var mPortID;
   var mSceneData;
   var mScope;
   var mLock = false;
   var mVisible = true;
   function Island(scope, gridPosition, dockPosition, asset, name, sceneData, id)
   {
      super(scope,gridPosition,asset);
      this.mDockPosition = dockPosition;
      this.mName = name;
      this.mSceneData = sceneData;
      this.mPortID = id;
      mx.events.EventDispatcher.initialize(this);
   }
   function display(scope)
   {
      var _loc3_ = super.displayAsBitmap(scope);
      this.mInteractionClip = this.mScope.attachMovie(this.mAsset + "_hit",this.mAsset + "_hit",this.mScope.getNextHighestDepth());
      this.mInteractionClip._x = _loc3_._x;
      this.mInteractionClip._y = _loc3_._y;
      this.mInteractionClip.dock.onPress = mx.utils.Delegate.create(this,this.dockPress);
      this.mInteractionClip.dock.onRollOver = mx.utils.Delegate.create(this,this.dockRollOver);
      super.showDisplayElements(true);
      _loc3_._visible = this.mVisible;
      return _loc3_;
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
   function getID()
   {
      return this.mAsset;
   }
   function getPortID()
   {
      return this.mPortID;
   }
   function getName()
   {
      return this.mName;
   }
   function getScene()
   {
      return this.mSceneData;
   }
   function getDockClip()
   {
      return this.mInteractionClip.dock;
   }
   function getDockPosition()
   {
      var _loc2_ = new flash.geom.Point(this.mMapPosition.x + this.mDockPosition.x,this.mMapPosition.y + this.mDockPosition.y);
      return _loc2_;
   }
   function getHitClip()
   {
      return this.mContainer;
   }
   function dockRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"DockRollOver"});
      }
   }
   function islandRollOver()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"IslandRollOver",mapElement:this});
      }
   }
   function dockPress()
   {
      if(!this.mLock)
      {
         this.dispatchEvent({type:"DockPress",position:this.getDockPosition(),mapElement:this});
      }
   }
}
