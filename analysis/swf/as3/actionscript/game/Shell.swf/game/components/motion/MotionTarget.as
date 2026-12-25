package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class MotionTarget extends Component
   {
      
      public var targetOffset:Point;
      
      public var targetDeltaX:Number;
      
      public var targetDeltaY:Number;
      
      public var _targetX:Number = 0;
      
      public var _targetY:Number = 0;
      
      public var checkReached:Boolean = false;
      
      public var targetReached:Boolean = false;
      
      public var hasNextTarget:Boolean = false;
      
      public var minTargetDelta:Point;
      
      public var minTargetPreciseDelta:Number;
      
      private var _targetSpatial:Spatial;
      
      public var useSpatial:Boolean = false;
      
      public function MotionTarget()
      {
         super();
      }
      
      public function set targetX(param1:Number) : void
      {
         _targetX = param1;
         this.useSpatial = false;
      }
      
      public function get targetX() : Number
      {
         if(this.useSpatial)
         {
            return targetSpatial.x;
         }
         return _targetX;
      }
      
      public function set targetY(param1:Number) : void
      {
         _targetY = param1;
         this.useSpatial = false;
      }
      
      public function get targetY() : Number
      {
         if(this.useSpatial)
         {
            return targetSpatial.y;
         }
         return _targetY;
      }
      
      public function set targetSpatial(param1:Spatial) : void
      {
         useSpatial = param1 != null;
         _targetSpatial = param1;
      }
      
      public function get targetSpatial() : Spatial
      {
         return _targetSpatial;
      }
   }
}

