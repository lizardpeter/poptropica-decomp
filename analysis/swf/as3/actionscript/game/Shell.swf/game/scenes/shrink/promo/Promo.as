package game.scenes.shrink.promo
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class Promo extends PlatformerGameScene
   {
      
      public function Promo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/promo/";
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

