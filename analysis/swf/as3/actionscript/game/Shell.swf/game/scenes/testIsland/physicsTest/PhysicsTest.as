package game.scenes.testIsland.physicsTest
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class PhysicsTest extends PlatformerGameScene
   {
      
      public function PhysicsTest()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/testIsland/physicsTest/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
      }
   }
}

