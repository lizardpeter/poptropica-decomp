package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.MovieClip;
   import game.data.animation.LabelHandler;
   import org.osflash.signals.Signal;
   
   public class VariableTimeline extends Component
   {
      
      public var onTimelineEnd:Signal;
      
      public var onLabelReached:Signal;
      
      public var rate:Number = 1;
      
      public var playing:Boolean = false;
      
      public var reverse:Boolean = false;
      
      public var loop:Boolean;
      
      public var currentFrame:int;
      
      public var maxFrames:int;
      
      public var _accumulator:Number;
      
      public var _gotoFrame:Object;
      
      public var _labelHandlers:Vector.<LabelHandler>;
      
      public function VariableTimeline(param1:Boolean = true)
      {
         super();
         this.loop = param1;
         this.onTimelineEnd = new Signal(Entity,VariableTimeline);
         this.onLabelReached = new Signal(Entity,String);
      }
      
      public function resetWith(param1:MovieClip) : void
      {
         this.maxFrames = param1.totalFrames;
         this.currentFrame = 1;
         this._accumulator = 0;
         this._gotoFrame = 0;
      }
      
      public function gotoAndStop(param1:Object) : void
      {
         this._gotoFrame = param1;
         this.playing = false;
      }
      
      public function gotoAndPlay(param1:Object) : void
      {
         this._gotoFrame = param1;
         this.playing = true;
      }
      
      public function setFrame(param1:int) : void
      {
         this.currentFrame = param1;
         this._gotoFrame = true;
      }
      
      public function handleLabel(param1:String, param2:Function, param3:Boolean = true) : void
      {
         if(this._labelHandlers == null)
         {
            this._labelHandlers = new Vector.<LabelHandler>();
         }
         this._labelHandlers.push(new LabelHandler(param1,param2,param3));
      }
      
      public function removeLabelHandler(param1:Function) : void
      {
         var _loc2_:int = 0;
         _loc2_ = this._labelHandlers.length - 1;
         while(_loc2_ >= 0)
         {
            if(this._labelHandlers[_loc2_].handler == param1)
            {
               this._labelHandlers[_loc2_] = this._labelHandlers[this._labelHandlers.length - 1];
               this._labelHandlers.pop();
            }
            _loc2_--;
         }
      }
   }
}

