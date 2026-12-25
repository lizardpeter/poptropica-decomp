package game.data.animation
{
   public class TimelineData
   {
      
      public var duration:int;
      
      private var _frames:Vector.<FrameData>;
      
      public function TimelineData()
      {
         super();
         _frames = new Vector.<FrameData>();
      }
      
      public function getLabelIndex(param1:String) : Number
      {
         var _loc3_:FrameData = null;
         var _loc2_:Number = NaN;
         _loc2_ = 0;
         while(_loc2_ < _frames.length)
         {
            _loc3_ = _frames[_loc2_];
            if(_loc3_.label == param1)
            {
               return _loc3_.index;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function setFrame(param1:Number, param2:FrameData) : void
      {
         _frames[param1] = param2;
      }
      
      public function getFrame(param1:Number) : FrameData
      {
         return _frames[param1];
      }
      
      public function set frames(param1:Vector.<FrameData>) : void
      {
         _frames = param1;
      }
      
      public function getPreviousLabel(param1:int) : FrameData
      {
         var _loc2_:int = 0;
         if(param1 < 0)
         {
            return null;
         }
         if(param1 > this._frames.length - 1)
         {
            return null;
         }
         _loc2_ = param1;
         while(_loc2_ > -1)
         {
            if(this._frames[_loc2_].label)
            {
               return this._frames[_loc2_];
            }
            _loc2_--;
         }
         return null;
      }
      
      public function getNextLabel(param1:int) : FrameData
      {
         var _loc2_:int = 0;
         if(param1 < 0)
         {
            return null;
         }
         if(param1 > this._frames.length - 1)
         {
            return null;
         }
         _loc2_ = param1;
         while(_loc2_ < this._frames.length)
         {
            if(this._frames[_loc2_].label)
            {
               return this._frames[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

