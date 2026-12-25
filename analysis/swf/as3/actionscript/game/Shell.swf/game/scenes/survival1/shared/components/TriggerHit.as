package game.scenes.survival1.shared.components
{
   import ash.core.Component;
   import game.components.timeline.Timeline;
   import org.osflash.signals.Signal;
   
   public class TriggerHit extends Component
   {
      
      public var triggerAfterAnimation:Function;
      
      public var triggered:Signal;
      
      public var validEntities:Vector.<String> = new Vector.<String>();
      
      public var offTriggered:Signal;
      
      public var active:Boolean = false;
      
      public var visualTimeline:Timeline;
      
      public function TriggerHit(timeline:Timeline = null, validEntities:Vector.<String> = null)
      {
         super();
         this.visualTimeline = timeline;
         if(validEntities)
         {
            this.validEntities = validEntities;
         }
         else
         {
            this.validEntities.push("player");
         }
      }
   }
}

