package game.scenes.mocktropica.adStreet
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.mocktropica.MocktropicaEvents;
   
   public class AdStreet extends PlatformerGameScene
   {
      
      private var _events:MocktropicaEvents;
      
      public function AdStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/adStreet/";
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

