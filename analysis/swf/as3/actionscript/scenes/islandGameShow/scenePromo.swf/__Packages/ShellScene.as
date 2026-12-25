class ShellScene extends LegacyScene
{
   var _charShellContainer;
   var _sceneContainer;
   var dispatchEvent;
   function ShellScene(container, base)
   {
      super(container,base);
   }
   function create()
   {
      super.create();
      this._charShellContainer = super.sceneContainer.createEmptyMovieClip("char",super.sceneContainer.getNextHighestDepth());
      super.base.loadSceneChars(0);
   }
   function turnOffDefault()
   {
      delete super.base.pan;
      delete super.base.setPosition;
      delete super.base.pointer.onEnterFrame;
      delete super.base.camera.onEnterFrame;
      delete this._charShellContainer.onEnterFrame;
      delete this._charShellContainer.onRollOver;
      delete this._charShellContainer.onRelease;
      delete this._charShellContainer.onPress;
      super.navBar._visible = false;
   }
   function initChars()
   {
      this._charShellContainer.createBackPlayer();
      this._charShellContainer.avatar.nextFrame();
      super.base.nextFrame();
      this._charShellContainer._visible = false;
      this.turnOffDefault();
      this.dispatchEvent({type:"ShellReady"});
   }
   function init2()
   {
      super.init2();
      super.pointer.onEnterFrame = Delegate.create(this,this.updatePointer);
      delete this._sceneContainer.bg.onRollOver;
      delete this._sceneContainer.bg.onPress;
      delete super.base.onMouseUp;
   }
   function updatePointer()
   {
      super.pointer._x = super.base._xmouse + com.poptropica.models.PopModelConst.gameplayX;
      super.pointer._y = super.base._ymouse + com.poptropica.models.PopModelConst.gameplayY;
   }
}
