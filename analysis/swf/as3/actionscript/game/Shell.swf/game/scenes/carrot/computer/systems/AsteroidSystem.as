package game.scenes.carrot.computer.systems
{
   import game.scenes.carrot.computer.components.Asteroid;
   import game.scenes.carrot.computer.nodes.AsteroidNode;
   import game.systems.GameSystem;
   
   public class AsteroidSystem extends GameSystem
   {
      
      public function AsteroidSystem()
      {
         super(AsteroidNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(node:AsteroidNode, time:Number) : void
      {
         var asteroid:Asteroid = node.asteroid;
         if(!asteroid.paused)
         {
            if(asteroid.waitTime > 0)
            {
               asteroid.waitTime -= time;
            }
            else if(!asteroid.active)
            {
               start(node);
            }
            else
            {
               checkCollision(node);
               checkBelowBounds(node);
            }
         }
      }
      
      private function start(node:AsteroidNode) : void
      {
         var asteroid:Asteroid = node.asteroid;
         node.display.visible = true;
         node.spatial.x = node.spatial.width * 0.5 + Math.random() * (asteroid.bounds.width - node.spatial.width);
         node.spatial.y = -node.spatial.height;
         node.motion.velocity.y = asteroid.velYMin + Math.random() * asteroid.velYRange;
         asteroid.active = true;
      }
      
      private function checkCollision(node:AsteroidNode) : void
      {
         if(node.display.displayObject.hitTestObject(node.asteroid.target))
         {
            node.asteroid.hitSignal.dispatch();
            reset(node);
            node.asteroid.paused = true;
         }
      }
      
      private function checkBelowBounds(node:AsteroidNode) : void
      {
         if(node.spatial.y - node.spatial.height / 2 > node.asteroid.bounds.height)
         {
            reset(node);
         }
      }
      
      private function reset(node:AsteroidNode) : void
      {
         var asteroid:Asteroid = node.asteroid;
         asteroid.active = false;
         node.display.visible = false;
         node.motion.velocity.y = 0;
         asteroid.waitTime = asteroid.minWaitTime + Math.random() * asteroid.rangeWaitTime;
      }
   }
}

