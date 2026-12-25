package game.scenes.lands.lab2
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.lab1.Lab1;
   
   public class Lab2 extends PlatformerGameScene
   {
      
      public function Lab2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/lands/lab1/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         this.shellApi.loadScene(Lab1);
      }
   }
}

