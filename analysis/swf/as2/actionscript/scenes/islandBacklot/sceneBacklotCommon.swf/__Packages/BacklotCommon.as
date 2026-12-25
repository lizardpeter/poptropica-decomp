class BacklotCommon extends BacklotScene
{
   var _player;
   function BacklotCommon(container, base)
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
      super.baseGround = 844;
      super.gravity = 1.5;
      super.leftLimit = _loc4_._x;
      super.rightLimit = Math.round(_loc4_._width) + _loc4_._x;
      super.upLimit = _loc4_._y;
      super.downLimit = Math.round(_loc4_._height) + _loc4_._y;
      _loc4_._visible = false;
      super.roomName = "Backlot Common";
      super.roomNo = 787;
      super.sceneContainer.useTargetControl = true;
      super.sceneContainer.common = true;
      if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
      {
         super.sceneContainer.red5 = false;
         super.sceneContainer.chatRoom = false;
      }
      else
      {
         super.sceneContainer.red5 = true;
         super.sceneContainer.chatRoom = true;
      }
      super.sceneContainer.mmoRoomName = "Backlot Common";
      super.sceneContainer.startX = super.sceneContainer.char._x;
      super.sceneContainer.startY = super.sceneContainer.char._y;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.93);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.sceneContainer.char1);
   }
}
