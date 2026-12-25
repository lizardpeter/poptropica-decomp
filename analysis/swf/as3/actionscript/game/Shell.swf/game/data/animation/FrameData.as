package game.data.animation
{
   public class FrameData
   {
      
      public var index:uint;
      
      public var label:String;
      
      private var _events:Vector.<FrameEvent>;
      
      public function FrameData()
      {
         super();
         _events = new Vector.<FrameEvent>();
      }
      
      public function addEvent(param1:FrameEvent) : void
      {
         _events.push(param1);
      }
      
      public function get events() : Vector.<FrameEvent>
      {
         return _events;
      }
   }
}

