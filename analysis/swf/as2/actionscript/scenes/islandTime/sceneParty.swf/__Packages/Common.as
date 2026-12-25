class Common extends LegacyScene
{
   var _player;
   var sceneContainer;
   function Common(container, base)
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
      var _loc4_ = super.sceneContainer.sizeGuide;
      super.baseGround = 953;
      super.gravity = 1.5;
      super.leftLimit = _loc4_._x;
      super.rightLimit = Math.round(_loc4_._width) + _loc4_._x;
      super.upLimit = _loc4_._y;
      super.downLimit = Math.round(_loc4_._height) + _loc4_._y;
      _loc4_._visible = false;
      super.roomName = "Party Time Tower";
      super.roomNo = 60;
      super.sceneContainer.hasItems = false;
      super.sceneContainer.useTargetControl = true;
      super.sceneContainer.common = true;
      var _loc5_ = !(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base");
      this.sceneContainer.red5 = this.sceneContainer.chatRoom = _loc5_;
      super.sceneContainer.mmoRoomName = "Party Time Tower";
      super.sceneContainer.startX = 500;
      super.sceneContainer.startY = 930;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.addNpc(super.sceneContainer.npc1,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.addNpc(super.sceneContainer.npc2,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.sceneContainer.npc1);
      super.sceneContainer.npc2._visible = false;
      _root.navBar.btnTime._visible = false;
      this.sceneContainer.wayOut.onRollOver = _root.exitClickRollOver;
      this.sceneContainer.wayOut.onRelease = mx.utils.Delegate.create(this,this.onExitDoorClicked);
      this.sceneContainer.wayOut.targetFunction = this.onAvatarExiting;
   }
   function onExitDoorClicked()
   {
      if(_root.camera.scene.red5 && _root.server)
      {
         _root.server.call("moveTo",null,Math.round(_X),Math.round(_Y));
      }
      _root.char.clickClipTarget(this.sceneContainer.wayOut);
   }
   function onAvatarExiting()
   {
      _root.loadSceneAS3("game.scenes.time.mainStreet.MainStreet");
   }
}
