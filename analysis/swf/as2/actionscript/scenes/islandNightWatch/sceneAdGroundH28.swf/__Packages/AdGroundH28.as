class AdGroundH28 extends NightWatchScene
{
   var _player;
   function AdGroundH28(container, base)
   {
      super(container,base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = super.sceneContainer.char._y;
      super.gravity = 1.5;
      super.leftLimit = 0;
      super.rightLimit = 776;
      super.upLimit = 0;
      super.downLimit = 480;
      _loc3_._visible = false;
      super.roomName = "Ad Ground Horizontal";
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
   }
}
