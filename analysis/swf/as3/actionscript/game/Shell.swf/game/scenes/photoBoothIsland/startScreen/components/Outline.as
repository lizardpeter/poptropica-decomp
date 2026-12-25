package game.scenes.photoBoothIsland.startScreen.components
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class Outline extends Component
   {
      
      public var outlines:Vector.<DisplayObject>;
      
      public function Outline(outlines:Vector.<DisplayObject> = null)
      {
         super();
         this.outlines = outlines;
      }
   }
}

