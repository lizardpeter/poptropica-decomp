class Backroom extends NightWatchScene
{
   function Backroom(cam, base)
   {
      super(cam, base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(515);
      super.__set__gravity(1.5);
      super.__set__leftLimit(0);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(0);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Backroom");
      super.__set__roomNo(777);
      this.scene.sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function init()
   {
      this.application = this.scene.application;
      this.application.onRelease = mx.utils.Delegate.create(this, this.clickApplication);
      this.application.onRollOver = _root.useArrow;
      this.application.targetFunction = mx.utils.Delegate.create(this, this.lookApplication);
      this.backExit = this.scene.backExit;
      this.backExit.desc = ["Electronics", 138, 527];
      this.backExit.labelText = "EXIT";
      this.backExit.angle = 360;
   }
   function init2()
   {
      if(this.char.avatar.checkEvent("nightwatch_sawBackRoom") == false)
      {
         this.charStand = this.scene.charStand;
         this.char.avatar.completeEvent("nightwatch_sawBackRoom");
      }
   }
   function clickApplication()
   {
      this.char.clickClipTarget(this.application);
   }
   function lookApplication()
   {
      super.popup("NightWatch/Applicationpopup.swf", true, true, false);
      if(!super.__get__avatar().checkEvent("nightwatch_sawApplication"))
      {
         _root.closePopupFunction = mx.utils.Delegate.create(this, this.sawApplication);
      }
   }
   function sawApplication()
   {
      this.sharedContent.incomingCallEvent("securityGuard", "secondStore");
      super.__get__avatar().completeEvent("nightwatch_sawApplication");
      delete _root.closePopupFunction;
   }
   function doTalk()
   {
      _root.takeClick._visible = false;
      delete this.charStand.targetFunction;
      this.char.avatar.completeEvent("nightwatch_sawBackRoom");
      this.sharedContent.incomingCallEvent("securityGuard", "discoveredBackRoom");
   }
   function initChars()
   {
      this.char = this.scene.char;
      _root.nextFrame();
   }
}
