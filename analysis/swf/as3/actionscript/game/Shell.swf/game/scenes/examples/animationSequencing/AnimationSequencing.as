package game.scenes.examples.animationSequencing
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class AnimationSequencing extends PlatformerGameScene
   {
      
      public function AnimationSequencing()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/animationSequencing/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         super.loaded();
      }
   }
}

