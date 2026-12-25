class Common extends LegacyScene
{
   function Common(container, base) /*: 4 3 2 */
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
      var _loc4_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(953);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc4_._x);
      super.__set__rightLimit(Math.round(_loc4_._width) + _loc4_._x);
      super.__set__upLimit(_loc4_._y);
      super.__set__downLimit(Math.round(_loc4_._height) + _loc4_._y);
      _loc4_._visible = false;
      super.__set__roomName("Party Time Tower");
      super.__set__roomNo(60);
      super.__get__sceneContainer().hasItems = false;
      super.__get__sceneContainer().useTargetControl = true;
      super.__get__sceneContainer().common = true;
      var _loc5_ = !(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base");
      this.__get__sceneContainer().red5 = this.__get__sceneContainer().chatRoom = _loc5_;
      super.__get__sceneContainer().mmoRoomName = "Party Time Tower";
      super.__get__sceneContainer().startX = 500;
      super.__get__sceneContainer().startY = 930;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().npc1, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().addNpc(super.__get__sceneContainer().npc2, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.__get__sceneContainer().npc1);
      super.__get__sceneContainer().npc2._visible = false;
      _root.navBar.btnTime._visible = false;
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
      _root.loadSceneAS3("game.scenes.time.mainStreet.MainStreet");
   }
}
