package game.scenes.deepDive1.adStreet3
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.deepDive1.DeepDive1Events;
   
   public class AdStreet3 extends PlatformerGameScene
   {
      
      private var _events:DeepDive1Events;
      
      public function AdStreet3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive1/adStreet3/";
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

