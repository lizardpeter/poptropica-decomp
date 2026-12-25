package game.scenes.myth.midasGym
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.myth.shared.MythScene;
   
   public class MidasGym extends MythScene
   {
      
      public function MidasGym()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/midasGym/";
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

