package game.scenes.shrink.bedroomShrunk02.PendulumSystem
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.systems.GameSystem;
   
   public class PendulumSystem extends GameSystem
   {
      
      private var waitTime:Number = 0.25;
      
      private var dampening:Number = 0.95;
      
      public function PendulumSystem()
      {
         super(PendulumNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(node:PendulumNode, time:Number) : void
      {
         var pendulum:PendulumNode = null;
         var myBallsPoint:Point = null;
         var theirBall:Spatial = null;
         var theirBallsPoint:Point = null;
         var difference:Number = NaN;
         var myVel:Number = NaN;
         var rotation:Number = node.spatial.rotation;
         var ball:Spatial = node.pendulum.renderNode.spatial;
         ball.x = node.spatial.x + Math.sin(-rotation * 3.141592653589793 / 180) * node.pendulum.radius;
         ball.y = node.spatial.y + Math.cos(-rotation * 3.141592653589793 / 180) * node.pendulum.radius;
         if(node.pendulum.lastCollision != null)
         {
            node.pendulum.lasHitTime += time;
            if(node.pendulum.lasHitTime >= waitTime)
            {
               node.pendulum.lastCollision = null;
            }
         }
         pendulum = super.nodeList.head;
         while(pendulum)
         {
            if(!(node == pendulum || node.pendulum.lastCollision == pendulum.pendulum.renderNode.entity))
            {
               myBallsPoint = new Point(ball.x,ball.y);
               theirBall = pendulum.pendulum.renderNode.spatial;
               theirBallsPoint = new Point(theirBall.x,theirBall.y);
               difference = Point.distance(myBallsPoint,theirBallsPoint);
               if(difference < ball.width * 4 / 5)
               {
                  myVel = node.motion.rotationVelocity * dampening;
                  node.motion.rotationVelocity -= myVel;
                  pendulum.motion.rotationVelocity += myVel;
                  node.pendulum.lastCollision = pendulum.pendulum.renderNode.entity;
                  pendulum.pendulum.lastCollision = node.pendulum.renderNode.entity;
                  node.pendulum.lasHitTime = 0;
                  pendulum.pendulum.lasHitTime = 0;
                  pendulum.spatial.rotation += pendulum.motion.rotationVelocity * 3.141592653589793 / 180;
                  node.pendulum.hit.dispatch();
                  break;
               }
            }
            pendulum = pendulum.next;
         }
      }
   }
}

