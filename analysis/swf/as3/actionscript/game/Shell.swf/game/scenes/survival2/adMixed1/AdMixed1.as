package game.scenes.survival2.adMixed1
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival2.Survival2Events;
   
   public class AdMixed1 extends PlatformerGameScene
   {
      
      private var _events:Survival2Events;
      
      public function AdMixed1()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival2/adMixed1/";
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

