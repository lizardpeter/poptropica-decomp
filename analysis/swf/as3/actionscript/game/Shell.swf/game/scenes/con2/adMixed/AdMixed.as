package game.scenes.con2.adMixed
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.con2.shared.Poptropicon2Scene;
   
   public class AdMixed extends Poptropicon2Scene
   {
      
      public function AdMixed()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con2/adMixed/";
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

