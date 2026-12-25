package game.scenes.survival1.adMixed2
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival1.Survival1Events;
   
   public class AdMixed2 extends PlatformerGameScene
   {
      
      private var _events:Survival1Events;
      
      public function AdMixed2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival1/adMixed2/";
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

