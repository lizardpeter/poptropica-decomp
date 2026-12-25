class ShellScene extends LegacyScene
{
   function ShellScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function create()
   {
      super.create();
      this._charShellContainer = super.__get__sceneContainer().createEmptyMovieClip("char", super.__get__sceneContainer().getNextHighestDepth());
      super.__get__base().loadSceneChars(0);
   }
   function turnOffDefault()
   {
      delete super.__get__base().pan;
      delete super.__get__base().setPosition;
      delete super.__get__base().pointer.onEnterFrame;
      delete super.__get__base().camera.onEnterFrame;
      delete this._charShellContainer.onEnterFrame;
      delete this._charShellContainer.onRollOver;
      delete this._charShellContainer.onRelease;
      delete this._charShellContainer.onPress;
      super.__get__navBar()._visible = false;
   }
   function initChars() /*: 4 */
   {
      this._charShellContainer.createBackPlayer();
      this._charShellContainer.avatar.nextFrame();
      super.__get__base().nextFrame();
      this._charShellContainer._visible = false;
      this.turnOffDefault();
      this.dispatchEvent({type: "ShellReady"});
   }
   function init2()
   {
      super.init2();
      super.__get__pointer().onEnterFrame = Delegate.create(this, this.updatePointer);
      delete this._sceneContainer.bg.onRollOver;
      delete this._sceneContainer.bg.onPress;
      delete super.__get__base().onMouseUp;
   }
   function updatePointer()
   {
      super.__get__pointer()._x = super.__get__base()._xmouse + com.poptropica.models.PopModelConst.__get__gameplayX();
      super.__get__pointer()._y = super.__get__base()._ymouse + com.poptropica.models.PopModelConst.__get__gameplayY();
   }
}
