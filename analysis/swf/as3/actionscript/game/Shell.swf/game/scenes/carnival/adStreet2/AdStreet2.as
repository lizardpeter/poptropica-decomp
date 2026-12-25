package game.scenes.carnival.adStreet2
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carnival.CarnivalEvents;
   
   public class AdStreet2 extends PlatformerGameScene
   {
      
      private var _events:CarnivalEvents;
      
      public function AdStreet2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/adStreet2/";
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

