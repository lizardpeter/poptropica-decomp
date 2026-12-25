class GameScene extends ShellScene
{
   var SCENE_WIDTH = 1000;
   var SCENE_HEIGHT = 1000;
   var VIEW_WIDTH = com.poptropica.models.PopModelConst.__get__gameplayWidth();
   var VIEW_HEIGHT = com.poptropica.models.PopModelConst.__get__gameplayHeight();
   var SCENE_INIT_X = 0;
   var SCENE_INIT_Y = 0;
   function GameScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function init2()
   {
      super.init2();
      this._camera = new fx.VirtualCamera(super.__get__sceneContainer(), this.VIEW_WIDTH, this.VIEW_HEIGHT, this.SCENE_INIT_X, this.SCENE_INIT_Y, this.SCENE_WIDTH, this.SCENE_HEIGHT);
   }
   function start()
   {
      this.update();
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
   }
   function update()
   {
      if(!super.__get__pausedGame())
      {
         this._camera.update();
      }
   }
}
