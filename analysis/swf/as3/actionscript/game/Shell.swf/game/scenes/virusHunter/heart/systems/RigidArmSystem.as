package game.scenes.virusHunter.heart.systems
{
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.components.RigidArm;
   import game.scenes.virusHunter.heart.nodes.RigidArmNode;
   import game.systems.GameSystem;
   
   public class RigidArmSystem extends GameSystem
   {
      
      private static const RAD_PER_DEG:Number = 0.017453292519943295;
      
      private static const DEG_PER_RAD:Number = 57.29577951308232;
      
      public function RigidArmSystem()
      {
         super(RigidArmNode,updateNode,nodeAdded);
      }
      
      public function updateNode(node:RigidArmNode, time:Number) : void
      {
         var cur:ArmSegment = null;
         var i:int = 0;
         var arm:RigidArm = node.arm;
         var segs:Vector.<ArmSegment> = arm.segments;
         var prev:ArmSegment = segs[0];
         var tx:Number = prev.x;
         var ty:Number = prev.y;
         prev.theta += prev.omega * time;
         var thetaTotal:Number = prev.theta;
         prev.spatial.x = prev.x;
         prev.spatial.y = prev.y;
         prev.spatial.rotation = thetaTotal * 57.29577951308232;
         var len:int = segs.length - 1;
         for(i = 1; i <= len; )
         {
            cur = segs[i];
            if(arm.followParents)
            {
               cur.omega += 10 * (prev.omega - cur.omega) * time;
            }
            cur.theta += cur.omega * time;
            if(cur.theta > cur.maxTheta)
            {
               cur.theta = cur.maxTheta;
            }
            else if(cur.theta < -cur.maxTheta)
            {
               cur.theta = -cur.maxTheta;
            }
            cur.spatial.x = cur.x = tx += prev.radius * Math.cos(thetaTotal);
            cur.spatial.y = cur.y = ty += prev.radius * Math.sin(thetaTotal);
            cur.absTheta = thetaTotal += cur.theta;
            cur.spatial.rotation = thetaTotal * 57.29577951308232;
            prev = cur;
            i++;
         }
         arm.endX = tx + prev.radius * Math.cos(thetaTotal);
         arm.endY = ty + prev.radius * Math.sin(thetaTotal);
      }
      
      public function nodeAdded(node:RigidArmNode) : void
      {
         updateNode(node,0);
      }
   }
}

