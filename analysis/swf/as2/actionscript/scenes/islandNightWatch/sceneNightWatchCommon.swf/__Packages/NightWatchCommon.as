class NightWatchCommon extends NightWatchScene
{
   var _player;
   var neonLights;
   var neonMask;
   function NightWatchCommon(container, base)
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
      super.baseGround = 780;
      super.gravity = 1.5;
      super.leftLimit = _loc4_._x;
      super.rightLimit = Math.round(_loc4_._width) + _loc4_._x;
      super.upLimit = _loc4_._y;
      super.downLimit = Math.round(_loc4_._height) + _loc4_._y;
      _loc4_._visible = false;
      super.roomName = "NightWatch Common";
      super.roomNo = 763;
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
      super.sceneContainer.mmoRoomName = "NightWatch Common";
      super.sceneContainer.startX = super.sceneContainer.char._x;
      super.sceneContainer.startY = super.sceneContainer.char._y;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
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
      this.neonMask = super.sceneContainer.neonMask;
      this.neonLights = super.sceneContainer.neonLights;
      this.neonLights.setMask(this.neonMask);
      this.neonLights.blinking = true;
      this.neonLights.onEnterFrame = Delegate.create(this,this.blinkNeonLights);
   }
   function blinkNeonLights()
   {
      if(this.neonLights.blinking)
      {
         this.neonLights._alpha = Math.random() * 100;
      }
      else
      {
         this.neonLights._alpha = 100;
      }
      if(Math.random() * 30 < 1)
      {
         this.neonLights.blinking = Math.random() < 0.3;
      }
   }
}
