package game.scenes.deepDive2.adMixed1
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.deepDive2.DeepDive2Events;
   
   public class AdMixed1 extends PlatformerGameScene
   {
      
      private var _events:DeepDive2Events;
      
      public function AdMixed1()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive2/adMixed1/";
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

