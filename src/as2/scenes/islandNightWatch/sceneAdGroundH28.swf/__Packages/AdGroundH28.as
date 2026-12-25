class AdGroundH28 extends NightWatchScene
{
   function AdGroundH28(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(0);
      super.__set__rightLimit(776);
      super.__set__upLimit(0);
      super.__set__downLimit(480);
      _loc3_._visible = false;
      super.__set__roomName("Ad Ground Horizontal");
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
   }
}
