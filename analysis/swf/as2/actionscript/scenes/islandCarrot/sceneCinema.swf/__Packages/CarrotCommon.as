class CarrotCommon extends LegacyScene
{
   var _player;
   var base;
   var baseGround;
   var characterManager;
   var downLimit;
   var gravity;
   var leftLimit;
   var rightLimit;
   var roomName;
   var roomNo;
   var sceneContainer;
   var upLimit;
   function CarrotCommon(container, base)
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
      var _loc4_ = this.sceneContainer.sizeGuide;
      this.baseGround = 825;
      this.gravity = 1.5;
      this.leftLimit = _loc4_._x;
      this.rightLimit = Math.round(_loc4_._width) + _loc4_._x;
      this.upLimit = _loc4_._y;
      this.downLimit = Math.round(_loc4_._height) + _loc4_._y;
      _loc4_._visible = false;
      this.roomName = "The Cinema";
      this.roomNo = 83;
      this.sceneContainer.useTargetControl = true;
      this.sceneContainer.common = true;
      var _loc5_ = !(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base");
      this.sceneContainer.red5 = this.sceneContainer.chatRoom = _loc5_;
      this.sceneContainer.mmoRoomName = "The Cinema";
      this.sceneContainer.startX = this.sceneContainer.char._x;
      this.sceneContainer.startY = this.sceneContainer.char._y;
      utils.ImageUtils.convertToTiledBitmap(this.sceneContainer.fgVector,this.sceneContainer.fg,this.rightLimit,this.downLimit);
      utils.ImageUtils.convertToTiledBitmap(this.sceneContainer.bgVector,this.sceneContainer.bg,this.rightLimit,this.downLimit);
      this._player = super.characterManager.addPlayer(this.sceneContainer.char);
      super.characterManager.addNpc(super.sceneContainer.npc1,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.addNpc(super.sceneContainer.npc2,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      trace("CarrotCommon gets player from charmgr: " + this._player + ", kicks off a load()");
      this.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      trace("CarrotCommon advances base to next frame " + (this.base._currentFrame + 1));
      super.base.nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.sceneContainer.npc1);
      super.sceneContainer.npc2._visible = false;
      _root.logWWWf("Configuring CarrotCommon exit door",this.sceneContainer.wayOut._name);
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
      var _loc2_ = "game.scenes.carrot.mainStreet.MainStreet";
      _root.loadSceneAS3(_loc2_);
   }
}
