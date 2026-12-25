package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   
   public class RigidArm extends Component
   {
      
      public static const DEG_PER_RAD:Number = 57.29577951308232;
      
      public static const RAD_PER_DEG:Number = 0.017453292519943295;
      
      public var maxSegmentOmega:Number = 0.5235987755982988;
      
      public var maxSegmentVelocity:Number = 10;
      
      public var segments:Vector.<ArmSegment>;
      
      public var endX:Number;
      
      public var endY:Number;
      
      public var startX:Number;
      
      public var startY:Number;
      
      public var maxSegments:int = 8;
      
      public var followParents:Boolean = false;
      
      public function RigidArm()
      {
         super();
      }
      
      public function unshiftSegment(seg:ArmSegment) : void
      {
         if(segments.length == 0)
         {
            segments.unshift(seg);
            return;
         }
         var first:ArmSegment = segments[0];
         seg.x = first.x;
         seg.y = first.y;
         seg.baseTheta = seg.theta = seg.absTheta = first.theta;
         seg.omega = first.omega;
         first.baseTheta = first.theta = 0;
         segments.unshift(seg);
      }
      
      public function stop() : void
      {
         var seg:ArmSegment = null;
         var i:int = 0;
         for(i = segments.length - 1; i >= 0; )
         {
            seg = segments[i];
            seg.omega = 0;
            seg.theta = seg.baseTheta;
            i--;
         }
      }
      
      public function saveAngles() : void
      {
         var i:int = 0;
         for(i = segments.length - 1; i >= 0; )
         {
            segments[i].baseTheta = segments[i].theta;
            i--;
         }
      }
      
      public function shiftSegment() : void
      {
         var last:ArmSegment = segments.shift();
         if(segments.length == 0)
         {
            return;
         }
         var first:ArmSegment = segments[0];
         first.x = last.x;
         first.y = last.y;
         first.theta = first.absTheta = last.theta;
      }
      
      public function cutTo(segmentIndex:int) : Vector.<ArmSegment>
      {
         return segments.splice(0,segmentIndex);
      }
   }
}

