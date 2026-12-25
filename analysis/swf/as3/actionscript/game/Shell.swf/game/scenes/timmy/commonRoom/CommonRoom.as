package game.scenes.timmy.commonRoom
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class CommonRoom extends PlatformerGameScene
   {
      
      public function CommonRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/timmy/commonRoom/";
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

