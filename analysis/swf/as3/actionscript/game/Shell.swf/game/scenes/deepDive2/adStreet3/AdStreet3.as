package game.scenes.deepDive2.adStreet3
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.deepDive2.DeepDive2Events;
   
   public class AdStreet3 extends PlatformerGameScene
   {
      
      private var _events:DeepDive2Events;
      
      public function AdStreet3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive2/adStreet3/";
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

