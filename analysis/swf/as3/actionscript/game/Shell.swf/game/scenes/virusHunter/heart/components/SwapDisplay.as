package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   
   public class SwapDisplay extends Component
   {
      
      public var mainDisplay:Display;
      
      public var mainSpatial:Spatial;
      
      public var saveClip:DisplayObjectContainer;
      
      public var savePosition:Boolean = false;
      
      public function SwapDisplay(e:Entity, secondClip:DisplayObjectContainer)
      {
         super();
         this.mainDisplay = e.get(Display);
         this.mainSpatial = e.get(Spatial);
         this.saveClip = secondClip;
      }
      
      public function swap() : void
      {
         var tmp:DisplayObjectContainer = mainDisplay.displayObject;
         var ind:int = tmp.parent.getChildIndex(tmp);
         tmp.parent.addChildAt(saveClip,ind);
         mainDisplay.displayObject = saveClip;
         if(savePosition)
         {
            mainSpatial.x = saveClip.x;
            mainSpatial.y = saveClip.y;
            mainSpatial.rotation = saveClip.rotation;
         }
         tmp.parent.removeChild(tmp);
         saveClip = tmp;
      }
   }
}

