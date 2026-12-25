class Map
{
   var mBackground;
   var mContainer;
   var mSky;
   var mVirtualCamera;
   static var EXTERNAL_ASSET_PREFIX = "assets/";
   function Map(container)
   {
      utils.Logger.log("Map :: init : " + container);
      this.mContainer = container;
      this.mSky = this.mContainer.attachMovie("sky","sky",this.mContainer.getNextHighestDepth());
      this.mSky.cacheAsBitmap = true;
      this.mBackground = this.mContainer.attachMovie("background","background",this.mContainer.getNextHighestDepth());
      this.mBackground.cacheAsBitmap = true;
      this.mVirtualCamera = new fx.VirtualCamera(this.mContainer,DragonBattle.STAGE_WIDTH,DragonBattle.STAGE_HEIGHT,0,0,DragonBattle.GAME_AREA_WIDTH,DragonBattle.GAME_AREA_HEIGHT);
      this.mVirtualCamera.addPlane(this.mSky,0.8);
      this.mVirtualCamera.addPlane(this.mBackground,0.5);
      mx.events.EventDispatcher.initialize(this);
   }
   function getCameraOffset()
   {
      return this.mVirtualCamera.getClipOffset();
   }
   function setCameraTarget(target)
   {
      this.mVirtualCamera.setTarget(this.mContainer,target);
   }
   function destroy()
   {
      this.mVirtualCamera.destroy();
   }
   function update()
   {
      this.mVirtualCamera.followTarget();
   }
}
