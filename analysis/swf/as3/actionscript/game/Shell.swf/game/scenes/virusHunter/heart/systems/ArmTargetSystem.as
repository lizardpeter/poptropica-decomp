package game.scenes.virusHunter.heart.systems
{
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.components.RigidArm;
   import game.scenes.virusHunter.heart.nodes.ArmTargetNode;
   import game.systems.GameSystem;
   
   public class ArmTargetSystem extends GameSystem
   {
      
      private static const MIN_DIST_SQUARED:Number = 20;
      
      public function ArmTargetSystem()
      {
         super(ArmTargetNode,updateNode,nodeAddedFunction);
      }
      
      public function updateNode(node:ArmTargetNode, time:Number) : void
      {
         var segment:ArmSegment = null;
         var dy:Number = NaN;
         var dx:Number = NaN;
         var tx:Number = NaN;
         var ty:Number = NaN;
         var dtheta:Number = NaN;
         var cross:Number = NaN;
         var i:int = 0;
         if((node.mode.curMode & 1) == 0)
         {
            return;
         }
         var arm:RigidArm = node.arm;
         var segs:Vector.<ArmSegment> = arm.segments;
         var endX:Number = arm.endX;
         var endY:Number = arm.endY;
         var targetX:Number = node.target.targetX;
         var targetY:Number = node.target.targetY;
         if(isNaN(targetX) || isNaN(targetY))
         {
            return;
         }
         if(isNaN(endX) || isNaN(endY))
         {
            return;
         }
         for(i = segs.length - 1; i >= 0; )
         {
            segment = segs[i];
            dx = endX - segment.x;
            dy = endY - segment.y;
            tx = targetX - segment.x;
            ty = targetY - segment.y;
            cross = (dx * ty - dy * tx) / Math.sqrt((dx * dx + dy * dy) * (tx * tx + ty * ty));
            dtheta = Math.asin(cross) * time;
            segment.omega = 0;
            segment.theta += dtheta;
            segment.absTheta += dtheta;
            endX = segment.x + dx * Math.cos(dtheta) - dy * Math.sin(dtheta);
            endY = segment.y + dx * Math.sin(dtheta) + dy * Math.cos(dtheta);
            dx = targetX - endX;
            dy = targetY - endY;
            if(dx * dx + dy * dy < 20)
            {
               break;
            }
            i--;
         }
      }
      
      public function restore(segs:Vector.<ArmSegment>, time:Number) : void
      {
         var seg:ArmSegment = null;
         var dtheta:Number = NaN;
         var i:int = 0;
         for(i = segs.length - 1; i >= 0; )
         {
            seg = segs[i];
            dtheta = seg.baseTheta - seg.theta;
            if(dtheta > 3.141592653589793)
            {
               dtheta -= 2 * 3.141592653589793;
            }
            else if(dtheta < -3.141592653589793)
            {
               dtheta += 2 * 3.141592653589793;
            }
            seg.theta += dtheta * time;
            seg.omega *= 0.9;
            i--;
         }
      }
      
      public function nodeAdded(node:ArmTargetNode) : void
      {
      }
   }
}

