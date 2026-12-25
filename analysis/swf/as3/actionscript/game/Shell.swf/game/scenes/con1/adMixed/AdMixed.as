package game.scenes.con1.adMixed
{
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class AdMixed extends PlatformerGameScene
   {
      
      public function AdMixed()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con1/adMixed/";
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

