package game.scenes.mocktropica.common
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class Common extends PlatformerGameScene
   {
      
      public function Common()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/common/";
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

