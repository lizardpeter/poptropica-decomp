class NightWatchCommon extends NightWatchScene
{
   function NightWatchCommon(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(780);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc4_._x);
      super.__set__rightLimit(Math.round(_loc4_._width) + _loc4_._x);
      super.__set__upLimit(_loc4_._y);
      super.__set__downLimit(Math.round(_loc4_._height) + _loc4_._y);
      _loc4_._visible = false;
      super.__set__roomName("NightWatch Common");
      super.__set__roomNo(763);
      super.__get__sceneContainer().useTargetControl = true;
      super.__get__sceneContainer().common = true;
      if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
      {
         super.__get__sceneContainer().red5 = false;
         super.__get__sceneContainer().chatRoom = false;
      }
      else
      {
         super.__get__sceneContainer().red5 = true;
         super.__get__sceneContainer().chatRoom = true;
      }
      super.__get__sceneContainer().mmoRoomName = "NightWatch Common";
      super.__get__sceneContainer().startX = super.__get__sceneContainer().char._x;
      super.__get__sceneContainer().startY = super.__get__sceneContainer().char._y;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.__get__sceneContainer().char1);
      this.neonMask = super.__get__sceneContainer().neonMask;
      this.neonLights = super.__get__sceneContainer().neonLights;
      this.neonLights.setMask(this.neonMask);
      this.neonLights.blinking = true;
      this.neonLights.onEnterFrame = Delegate.create(this, this.blinkNeonLights);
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
