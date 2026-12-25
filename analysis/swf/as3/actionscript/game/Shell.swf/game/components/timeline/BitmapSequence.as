package game.components.timeline
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   import game.data.BitmapFrameData;
   
   public class BitmapSequence extends Component
   {
      
      public var frameData:Dictionary = new Dictionary();
      
      public var keyFrames:Vector.<uint> = new Vector.<uint>();
      
      public var quality:Number;
      
      public function BitmapSequence(param1:Number = 1)
      {
         super();
         this.quality = param1;
      }
      
      public function getFrameData(param1:uint) : BitmapFrameData
      {
         var _loc2_:BitmapFrameData = frameData[param1];
         if(_loc2_ == null)
         {
            return frameData[getKeyFrame(param1)];
         }
         return _loc2_;
      }
      
      public function getKeyFrame(param1:uint) : uint
      {
         var _loc3_:int = 0;
         var _loc2_:uint = keyFrames[keyFrames.length - 1];
         if(param1 >= _loc2_)
         {
            return _loc2_;
         }
         _loc3_ = keyFrames.length - 2;
         while(_loc3_ >= 0)
         {
            _loc2_ = keyFrames[_loc3_];
            if(param1 >= _loc2_)
            {
               return _loc2_;
            }
            _loc3_--;
         }
         return _loc2_;
      }
      
      override public function destroy() : void
      {
         for(var _loc1_ in frameData)
         {
            frameData[_loc1_].destroy();
            delete frameData[_loc1_];
         }
         super.destroy();
      }
   }
}

