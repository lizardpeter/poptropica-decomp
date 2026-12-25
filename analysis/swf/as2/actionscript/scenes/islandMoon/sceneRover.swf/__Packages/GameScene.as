class GameScene extends ShellScene
{
   var _camera;
   var SCENE_WIDTH = 1000;
   var SCENE_HEIGHT = 1000;
   var VIEW_WIDTH = com.poptropica.models.PopModelConst.gameplayWidth;
   var VIEW_HEIGHT = com.poptropica.models.PopModelConst.gameplayHeight;
   var SCENE_X = 0;
   var SCENE_Y = 0;
   function GameScene(container, base)
   {
      super(container,base);
   }
   function init2()
   {
      super.init2();
      this._camera = new fx.VirtualCamera(super.sceneContainer,this.VIEW_WIDTH,this.VIEW_HEIGHT,this.SCENE_X,this.SCENE_Y,this.SCENE_WIDTH,this.SCENE_HEIGHT);
   }
   function start()
   {
      this._camera.setMoveRate(1);
      this.update();
      this._camera.setMoveRate(0.25);
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
   }
   function update()
   {
      if(!super.pausedGame)
      {
         this._camera.update();
      }
   }
   function get width()
   {
      return this.SCENE_WIDTH;
   }
   function get height()
   {
      return this.SCENE_HEIGHT;
   }
}
