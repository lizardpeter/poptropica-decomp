package game.scenes.survival1.adStreet3
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival1.Survival1Events;
   
   public class AdStreet3 extends PlatformerGameScene
   {
      
      private var _events:Survival1Events;
      
      public function AdStreet3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival1/adStreet3/";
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

