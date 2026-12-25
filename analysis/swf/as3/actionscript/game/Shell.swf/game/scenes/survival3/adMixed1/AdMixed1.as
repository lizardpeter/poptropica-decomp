package game.scenes.survival3.adMixed1
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival3.Survival3Events;
   
   public class AdMixed1 extends PlatformerGameScene
   {
      
      private var _events:Survival3Events;
      
      public function AdMixed1()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival3/adMixed1/";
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

