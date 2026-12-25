package game.scenes.cavern2.palaceInterior
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.cavern2.shared.Cavern2Scene;
   
   public class PalaceInterior extends Cavern2Scene
   {
      
      public function PalaceInterior()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/cavern2/palaceInterior/";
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

