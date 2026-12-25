class Backroom extends NightWatchScene
{
   var application;
   var backExit;
   var char;
   var charStand;
   var scene;
   var sharedContent;
   function Backroom(cam, base)
   {
      super(cam,base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 515;
      super.gravity = 1.5;
      super.leftLimit = 0;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = 0;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Backroom";
      super.roomNo = 777;
      this.scene.sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function init()
   {
      this.application = this.scene.application;
      this.application.onRelease = mx.utils.Delegate.create(this,this.clickApplication);
      this.application.onRollOver = _root.useArrow;
      this.application.targetFunction = mx.utils.Delegate.create(this,this.lookApplication);
      this.backExit = this.scene.backExit;
      this.backExit.desc = ["Electronics",138,527];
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
      super.popup("NightWatch/Applicationpopup.swf",true,true,false);
      if(!super.avatar.checkEvent("nightwatch_sawApplication"))
      {
         _root.closePopupFunction = mx.utils.Delegate.create(this,this.sawApplication);
      }
   }
   function sawApplication()
   {
      this.sharedContent.incomingCallEvent("securityGuard","secondStore");
      super.avatar.completeEvent("nightwatch_sawApplication");
      delete _root.closePopupFunction;
   }
   function doTalk()
   {
      _root.takeClick._visible = false;
      delete this.charStand.targetFunction;
      this.char.avatar.completeEvent("nightwatch_sawBackRoom");
      this.sharedContent.incomingCallEvent("securityGuard","discoveredBackRoom");
   }
   function initChars()
   {
      this.char = this.scene.char;
      _root.nextFrame();
   }
}
