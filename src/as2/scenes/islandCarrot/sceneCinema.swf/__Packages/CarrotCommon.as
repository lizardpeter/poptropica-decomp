class CarrotCommon extends LegacyScene
{
   function CarrotCommon(container, base) /*: 4 3 2 */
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
      var _loc4_ = this.__get__sceneContainer().sizeGuide;
      this.__set__baseGround(825);
      this.__set__gravity(1.5);
      this.__set__leftLimit(_loc4_._x);
      this.__set__rightLimit(Math.round(_loc4_._width) + _loc4_._x);
      this.__set__upLimit(_loc4_._y);
      this.__set__downLimit(Math.round(_loc4_._height) + _loc4_._y);
      _loc4_._visible = false;
      this.__set__roomName("The Cinema");
      this.__set__roomNo(83);
      this.__get__sceneContainer().useTargetControl = true;
      this.__get__sceneContainer().common = true;
      var _loc5_ = !(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base");
      this.__get__sceneContainer().red5 = this.__get__sceneContainer().chatRoom = _loc5_;
      this.__get__sceneContainer().mmoRoomName = "The Cinema";
      this.__get__sceneContainer().startX = this.__get__sceneContainer().char._x;
      this.__get__sceneContainer().startY = this.__get__sceneContainer().char._y;
      utils.ImageUtils.convertToTiledBitmap(this.__get__sceneContainer().fgVector, this.__get__sceneContainer().fg, this.__get__rightLimit(), this.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(this.__get__sceneContainer().bgVector, this.__get__sceneContainer().bg, this.__get__rightLimit(), this.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(this.__get__sceneContainer().char);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().npc1, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().addNpc(super.__get__sceneContainer().npc2, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      trace("CarrotCommon gets player from charmgr: " + this._player + ", kicks off a load()");
      this.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      trace("CarrotCommon advances base to next frame " + (this.__get__base()._currentFrame + 1));
      super.__get__base().nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.__get__sceneContainer().npc1);
      super.__get__sceneContainer().npc2._visible = false;
      _root.logWWWf("Configuring CarrotCommon exit door", this.__get__sceneContainer().wayOut._name);
      this.__get__sceneContainer().wayOut.onRollOver = _root.exitClickRollOver;
      this.__get__sceneContainer().wayOut.onRelease = mx.utils.Delegate.create(this, this.onExitDoorClicked);
      this.__get__sceneContainer().wayOut.targetFunction = this.onAvatarExiting;
   }
   function onExitDoorClicked()
   {
      if(_root.camera.scene.red5 && _root.server)
      {
         _root.server.call("moveTo", null, Math.round(_x), Math.round(_y));
      }
      _root.char.clickClipTarget(this.__get__sceneContainer().wayOut);
   }
   function onAvatarExiting()
   {
      var _loc2_ = "game.scenes.carrot.mainStreet.MainStreet";
      _root.loadSceneAS3(_loc2_);
   }
}
