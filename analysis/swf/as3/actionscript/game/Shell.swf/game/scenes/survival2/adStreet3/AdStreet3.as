package game.scenes.survival2.adStreet3
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival2.Survival2Events;
   
   public class AdStreet3 extends PlatformerGameScene
   {
      
      private var _events:Survival2Events;
      
      public function AdStreet3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival2/adStreet3/";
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

