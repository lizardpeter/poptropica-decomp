package game.components.timeline
{
   import ash.core.Component;
   import game.data.animation.FrameData;
   import game.data.animation.FrameEvent;
   import game.data.animation.LabelHandler;
   import game.data.animation.TimelineData;
   import org.osflash.signals.Signal;
   
   public class Timeline extends Component
   {
      
      public var labelReached:Signal;
      
      public var labelHandlers:Vector.<LabelHandler>;
      
      public var data:TimelineData;
      
      public var currentFrameData:FrameData;
      
      public var events:Vector.<FrameEvent>;
      
      public var labels:Array;
      
      public var currentIndex:int;
      
      public var nextIndex:int;
      
      public var frameAdvance:Boolean = false;
      
      public var timeAccumulator:Number = 0;
      
      public var looped:Boolean = false;
      
      public var reverse:Boolean = false;
      
      public var lock:Boolean = false;
      
      private var _playing:Boolean;
      
      private var _paused:Boolean;
      
      public function Timeline()
      {
         super();
         data = new TimelineData();
         events = new Vector.<FrameEvent>();
         labels = [];
         this.labelReached = new Signal();
         this.labelHandlers = new Vector.<LabelHandler>();
      }
      
      public function handleLabel(param1:String, param2:Function, param3:Boolean = true) : LabelHandler
      {
         var _loc4_:LabelHandler = new LabelHandler(param1,param2,param3);
         labelHandlers.push(_loc4_);
         return _loc4_;
      }
      
      public function removeLabelHandler(param1:Function) : void
      {
         var _loc3_:LabelHandler = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < labelHandlers.length)
         {
            _loc3_ = labelHandlers[_loc2_];
            if(_loc3_.handler == param1)
            {
               labelHandlers.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
      }
      
      public function get totalFrames() : int
      {
         return data.duration;
      }
      
      public function get playing() : Boolean
      {
         return _playing;
      }
      
      public function set playing(param1:Boolean) : void
      {
         if(_playing != param1)
         {
            _playing = param1;
            if(_playing)
            {
               _paused = false;
            }
         }
      }
      
      public function play() : void
      {
         playing = true;
      }
      
      public function get paused() : Boolean
      {
         return _paused;
      }
      
      public function set paused(param1:Boolean) : void
      {
         _paused = param1;
         _playing = !_paused;
      }
      
      public function reset(param1:Boolean = true) : void
      {
         currentIndex = param1 ? -1 : 0;
         nextIndex = 0;
         lock = false;
         this.playing = param1;
      }
      
      public function nextFrame() : void
      {
         if(!reverse)
         {
            nextIndex = nextIndex + 1;
            if(nextIndex >= totalFrames)
            {
               nextIndex = 0;
            }
         }
         else
         {
            nextIndex = nextIndex - 1;
            if(nextIndex < 0)
            {
               nextIndex = totalFrames - 1;
            }
         }
         this.playing = true;
      }
      
      public function gotoAndPlay(param1:*) : void
      {
         events.push(new FrameEvent("gotoAndPlay",param1));
      }
      
      public function gotoAndStop(param1:*) : void
      {
         events.push(new FrameEvent("gotoAndStop",param1));
      }
      
      public function stop(... rest) : void
      {
         events.push(new FrameEvent("stop"));
      }
      
      public function getLabelIndex(param1:String) : int
      {
         return data.getLabelIndex(param1);
      }
      
      public function duplicate() : Timeline
      {
         var _loc1_:Timeline = new Timeline();
         _loc1_.data = this.data;
         return _loc1_;
      }
   }
}

