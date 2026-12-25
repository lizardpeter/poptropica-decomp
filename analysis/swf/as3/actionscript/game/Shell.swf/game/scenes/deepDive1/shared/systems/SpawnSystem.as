package game.scenes.deepDive1.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.ShellApi;
   import flash.geom.Point;
   import game.scenes.deepDive1.shared.components.Spawn;
   import game.scenes.deepDive1.shared.creators.SpawnFishCreator;
   import game.scenes.deepDive1.shared.nodes.SpawnNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class SpawnSystem extends GameSystem
   {
      
      private var _creator:SpawnFishCreator;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function SpawnSystem(creator:SpawnFishCreator)
      {
         super(SpawnNode,updateNode);
         _creator = creator;
      }
      
      public function updateNode(node:SpawnNode, time:Number) : void
      {
         var x:Number = NaN;
         var y:Number = NaN;
         var randomPosition:Point = null;
         var entity:Entity = null;
         var spawn:Spawn = node.spawn;
         var reachedCap:Boolean = true;
         spawn._timeSinceLastSpawn += time;
         if(spawn.useSpawnCap)
         {
            if(spawn.totalFromThisSpawn < spawn.spawnCap)
            {
               reachedCap = false;
            }
         }
         else if(_creator.getTotal(spawn.type) < spawn.max)
         {
            reachedCap = false;
         }
         if(spawn._timeSinceLastSpawn >= spawn.rate && !reachedCap)
         {
            spawn._timeSinceLastSpawn = 0;
            if(spawn.area)
            {
               if(spawn.outsideArea)
               {
                  randomPosition = GeomUtils.getRandomPositionOutside(-spawn.distanceFromAreaEdge,-spawn.distanceFromAreaEdge,spawn.area.width + spawn.distanceFromAreaEdge,spawn.area.height + spawn.distanceFromAreaEdge);
                  if(spawn.offsetAreaByCameraPosition)
                  {
                     x = -_shellApi.camera.x - _shellApi.viewportWidth * 0.5 + randomPosition.x;
                     y = -_shellApi.camera.y - _shellApi.viewportHeight * 0.5 + randomPosition.y;
                  }
               }
            }
            else
            {
               x = node.spatial.x;
               y = node.spatial.y;
               if(spawn.createRange)
               {
                  x += spawn.createRange.x - Math.random() * (spawn.createRange.x * 2);
                  y += spawn.createRange.y - Math.random() * (spawn.createRange.y * 2);
               }
            }
            spawn.totalFromThisSpawn++;
            entity = _creator.createFromData(spawn.data,x,y);
            EntityUtils.addParentChild(entity,node.entity);
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SpawnNode);
         super.removeFromEngine(systemManager);
      }
   }
}

