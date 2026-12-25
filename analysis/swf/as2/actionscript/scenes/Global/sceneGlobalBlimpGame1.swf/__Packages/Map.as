class Map
{
   var mBackground;
   var mContainer;
   var mSky;
   var mVirtualCamera;
   static var EXTERNAL_ASSET_PREFIX = "scenes/Global/BlimpGame/assets/";
   function Map(container)
   {
      utils.Logger.log("Map :: init : " + container);
      this.mContainer = container;
      var _loc3_ = this.mContainer.attachMovie("sky","skyVector",this.mContainer.getNextHighestDepth());
      this.mSky = this.mContainer.createEmptyMovieClip("sky",this.mContainer.getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(_loc3_,this.mSky);
      var _loc2_ = this.mContainer.attachMovie("background","backgroundVector",this.mContainer.getNextHighestDepth());
      this.mBackground = this.mContainer.createEmptyMovieClip("background",this.mContainer.getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(_loc2_,this.mBackground);
      this.mVirtualCamera = new fx.VirtualCamera(this.mContainer,Game.STAGE_WIDTH,Game.STAGE_HEIGHT,0,0,Game.GAME_AREA_WIDTH,Game.GAME_AREA_HEIGHT);
      this.mVirtualCamera.addPlane(this.mSky,1);
      this.mVirtualCamera.addPlane(this.mBackground,0.5);
      mx.events.EventDispatcher.initialize(this);
   }
   function getCameraOffset()
   {
      return this.mVirtualCamera.getClipOffset();
   }
   function setCameraTarget(target)
   {
      this.mVirtualCamera.setTarget(target);
   }
   function destroy()
   {
      this.mVirtualCamera.destroy();
   }
   function update()
   {
      this.mVirtualCamera.update();
   }
}
