package game.components.timeline
{
   import ash.core.Component;
   
   public class TimelineMasterVariable extends Component
   {
      
      public var timeAccumulator:Number = 0;
      
      private var _frameRate:int = 32;
      
      public var precise:Boolean = false;
      
      private var _timePerFrame:Number = 0.032;
      
      public function TimelineMasterVariable(param1:int = 32)
      {
         super();
         this.frameRate = param1;
      }
      
      public function get frameRate() : int
      {
         return _frameRate;
      }
      
      public function set frameRate(param1:int) : void
      {
         _frameRate = param1;
         _timePerFrame = 1 / _frameRate;
      }
      
      public function get timePerFrame() : Number
      {
         return _timePerFrame;
      }
   }
}

