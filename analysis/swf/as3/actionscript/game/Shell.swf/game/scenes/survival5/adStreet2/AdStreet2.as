package game.scenes.survival5.adStreet2
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival5.Survival5Events;
   
   public class AdStreet2 extends PlatformerGameScene
   {
      
      private var _events:Survival5Events;
      
      public function AdStreet2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival5/adStreet2/";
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

