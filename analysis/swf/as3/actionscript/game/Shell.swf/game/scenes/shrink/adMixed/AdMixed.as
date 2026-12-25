package game.scenes.shrink.adMixed
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.shrink.shared.groups.ShrinkScene;
   
   public class AdMixed extends ShrinkScene
   {
      
      public function AdMixed()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/adMixed/";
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

