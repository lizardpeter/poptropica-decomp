package game.scenes.gameJam.dancingZombie
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.scene.template.PlatformerGameScene;
   
   public class DancingZombie extends PlatformerGameScene
   {
      
      public function DancingZombie()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/gameJam/dancingZombie/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addChildGroup(new DanceGamePopup(overlayContainer));
      }
      
      override protected function addUI(container:Sprite) : void
      {
      }
   }
}

