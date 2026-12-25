package game.components.timeline
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class TimelineClip extends Component
   {
      
      public var mc:MovieClip;
      
      public function TimelineClip(param1:MovieClip = null)
      {
         super();
         if(param1)
         {
            this.mc = param1;
         }
      }
   }
}

