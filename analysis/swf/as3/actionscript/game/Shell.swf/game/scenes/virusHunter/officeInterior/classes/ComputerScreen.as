package game.scenes.virusHunter.officeInterior.classes
{
   import ash.core.Entity;
   import game.components.timeline.Timeline;
   
   public class ComputerScreen
   {
      
      public var entity:Entity;
      
      public function ComputerScreen(e:Entity)
      {
         super();
         entity = e;
         var t:Timeline = entity.get(Timeline) as Timeline;
         t.labelReached.add(this.labelReached);
         t.playing = true;
      }
      
      public function labelReached(label:String) : void
      {
         var t:Timeline = entity.get(Timeline) as Timeline;
         t.looped = true;
         if(label == "off")
         {
            t.playing = true;
         }
         else if(label == "on")
         {
            t.playing = true;
         }
      }
   }
}

