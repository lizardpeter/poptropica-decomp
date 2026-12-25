package game.scenes.shrink.bedroomShrunk02.SeaMonkeySystem
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.systems.GameSystem;
   
   public class SeaMonkeySystem extends GameSystem
   {
      
      public function SeaMonkeySystem()
      {
         super(SeaMonkeyNode,updateNode);
      }
      
      public function updateNode(node:SeaMonkeyNode, time:Number) : void
      {
         var target:Point = null;
         var targetZone:Rectangle = null;
         node.monkey.moveTime -= time;
         if(node.monkey.moveTime <= 0)
         {
            setNewDirection(node);
         }
         if(node.spatial.x > node.monkey.tank.right && node.motion.velocity.x > 0 || node.spatial.x < node.monkey.tank.left && node.motion.velocity.x < 0)
         {
            node.motion.velocity.x *= -1;
         }
         if(node.spatial.y > node.monkey.tank.bottom && node.motion.velocity.y > 0 || node.spatial.y < node.monkey.tank.top && node.motion.velocity.y < 0)
         {
            node.motion.velocity.y *= -1;
         }
         if(node.motion.velocity.x > 0)
         {
            node.spatial.scaleX = -1;
         }
         else
         {
            node.spatial.scaleX = 1;
         }
         if(node.monkey.target == null)
         {
            node.monkey.moveToTarget = false;
         }
         else
         {
            target = new Point(node.monkey.target.x,node.monkey.target.y);
            targetZone = new Rectangle(node.monkey.tank.left - node.monkey.tank.width,node.monkey.tank.top,node.monkey.tank.width * 3,node.monkey.tank.height * 2);
            if(targetZone.containsPoint(target))
            {
               node.monkey.moveToTarget = true;
            }
            else
            {
               node.monkey.moveToTarget = false;
            }
         }
      }
      
      private function setNewDirection(node:SeaMonkeyNode) : void
      {
         var direction:Number = NaN;
         var monkeyPos:Point = null;
         var targetPos:Point = null;
         var difference:Point = null;
         var velY:Number = NaN;
         var times:Point = node.monkey.directionTime;
         var diff:Number = times.y - times.x;
         node.monkey.moveTime = times.x + Math.random() * diff;
         if(node.monkey.moveToTarget)
         {
            monkeyPos = new Point(node.spatial.x,node.spatial.y);
            targetPos = new Point(node.monkey.target.x,node.monkey.target.y);
            difference = new Point(targetPos.x - monkeyPos.x,targetPos.y - monkeyPos.y);
            direction = Math.atan2(difference.y,difference.x);
            velY = Math.random() * node.monkey.speed * 2 - node.monkey.speed;
            node.motion.velocity = new Point(Math.cos(direction) * node.monkey.speed,velY);
         }
         else
         {
            direction = Math.random() * 3.141592653589793 * 2;
            node.motion.velocity = new Point(Math.cos(direction) * Math.random() * node.monkey.speed,Math.sin(direction) * Math.random() * node.monkey.speed);
         }
      }
   }
}

