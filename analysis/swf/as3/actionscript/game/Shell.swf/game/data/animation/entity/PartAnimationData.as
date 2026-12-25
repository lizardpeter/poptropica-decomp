package game.data.animation.entity
{
   import fl.motion.Motion;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PartAnimationData
   {
      
      private var _motion:Motion;
      
      private var _kframes:Array;
      
      public var name:String;
      
      public var x:int;
      
      public var y:int;
      
      public var rotation:int;
      
      public var xScale:int;
      
      public var yScale:int;
      
      public var transformPoint:Point;
      
      public var dimensions:Rectangle;
      
      public function PartAnimationData()
      {
         super();
      }
      
      public function createOffsets() : void
      {
      }
      
      public function set motion(param1:Motion) : void
      {
         var _loc2_:uint = 0;
         _motion = param1;
         _kframes = param1.keyframes;
         _loc2_ = 0;
         while(_loc2_ < _kframes.length)
         {
            if(isNaN(_kframes[_loc2_].rotation))
            {
               if(_loc2_ == 0)
               {
                  _kframes[_loc2_].rotation = _motion.source.rotation;
               }
               else
               {
                  _kframes[_loc2_].rotation = _kframes[_loc2_ - 1].rotation;
               }
            }
            _loc2_++;
         }
      }
      
      public function get motion() : Motion
      {
         return _motion;
      }
      
      public function get kframes() : Array
      {
         return _kframes;
      }
   }
}

