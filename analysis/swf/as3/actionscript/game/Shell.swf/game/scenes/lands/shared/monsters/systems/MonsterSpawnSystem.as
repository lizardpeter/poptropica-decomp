package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.components.SpawnerComponent;
   import game.scenes.lands.shared.monsters.PixieSpawner;
   import game.scenes.lands.shared.monsters.SpawnerBase;
   import game.scenes.lands.shared.monsters.SpiderSpawner;
   import game.scenes.lands.shared.monsters.components.Wildlife;
   import game.scenes.lands.shared.monsters.nodes.MonsterSpawnNode;
   import game.scenes.lands.shared.monsters.nodes.WildlifeNode;
   
   public class MonsterSpawnSystem extends System
   {
      
      private const TEST_SIZE:int = 512;
      
      private var spawnerList:NodeList;
      
      private var landGroup:LandGroup;
      
      private var gameData:LandGameData;
      
      private var masterNode:MonsterSpawnNode;
      
      private var viewport:Rectangle;
      
      private var sceneRect:Rectangle;
      
      private var spawners:Vector.<SpawnerBase>;
      
      private var wildlife:NodeList;
      
      public function MonsterSpawnSystem(landGroup:LandGroup, viewRect:Rectangle)
      {
         super();
         this.landGroup = landGroup;
         landGroup.onLeaveScene.add(this.destroyMonsters);
         this.gameData = this.landGroup.gameData;
         this.sceneRect = this.landGroup.sceneBounds;
         this.viewport = viewRect;
         this.spawners = new Vector.<SpawnerBase>(2,true);
         this.spawners[0] = new SpiderSpawner(this.gameData);
         this.spawners[1] = new PixieSpawner(this.gameData);
      }
      
      override public function update(time:Number) : void
      {
         var y0:int = 0;
         var x1:int = 0;
         var y1:int = 0;
         var x0:int = 0;
         var i:int = 0;
         var y:Number = NaN;
         var x:int = 0;
         if(this.masterNode == null || this.masterNode.entity.sleeping)
         {
            return;
         }
         var spawner:SpawnerComponent = this.masterNode.spawner;
         if(spawner.waitTime-- > 0 || spawner.monsterCount >= spawner.maxMonsters)
         {
            return;
         }
         spawner.waitTime = spawner.spawnTestRate;
         if(this.viewport.right <= this.sceneRect.width / 2)
         {
            x0 = this.viewport.right + Math.random() * (this.sceneRect.right - 512 - this.viewport.right);
         }
         else
         {
            x0 = Math.random() * (this.viewport.left - 512);
            if(x0 < 0)
            {
               x0 = 0;
            }
         }
         x1 = x0 + 512;
         y0 = Math.random() * (this.sceneRect.bottom - 512);
         y1 = y0 + 512;
         for(var numSpawners:int,i = numSpawners = this.spawners.length - 1; i >= 0; )
         {
            if(this.spawners[i].isActive(this.gameData))
            {
               for(y = y0; y0 <= y1; )
               {
                  for(x = x0; x <= x1; )
                  {
                     if(this.spawners[i].canSpawn(x,y,this.gameData))
                     {
                        this.spawners[i].spawn(this.landGroup,new Spatial(x,y)).add(new Wildlife(),Wildlife);
                        spawner.monsterCount++;
                        return;
                     }
                     x += 32;
                  }
                  y0 += 32;
               }
            }
            i--;
         }
      }
      
      private function onWildlifeRemoved(node:WildlifeNode) : void
      {
         if(this.masterNode)
         {
            this.masterNode.spawner.monsterCount--;
         }
      }
      
      private function onNodeAdded(node:MonsterSpawnNode) : void
      {
         this.setSpawnerNode(this.spawnerList.head);
      }
      
      private function onNodeRemoved(node:MonsterSpawnNode) : void
      {
         if(node == this.masterNode)
         {
            this.setSpawnerNode(this.spawnerList.head);
         }
      }
      
      public function destroyMonsters() : void
      {
         var e:Entity = null;
         var node:WildlifeNode = this.wildlife.head;
         while(node)
         {
            e = node.entity;
            node = node.next;
            group.removeEntity(e);
         }
      }
      
      private function setSpawnerNode(node:MonsterSpawnNode) : void
      {
         this.masterNode = node;
         if(node != null)
         {
            node.spawner.waitTime = node.spawner.spawnTestRate;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.spawnerList = systemManager.getNodeList(MonsterSpawnNode);
         this.spawnerList.nodeAdded.add(this.onNodeAdded);
         this.spawnerList.nodeRemoved.add(this.onNodeRemoved);
         this.setSpawnerNode(this.spawnerList.head);
         this.wildlife = systemManager.getNodeList(WildlifeNode);
         this.wildlife.nodeRemoved.add(this.onWildlifeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.spawnerList.nodeAdded.remove(this.onNodeAdded);
         this.spawnerList.nodeRemoved.remove(this.onNodeRemoved);
         systemManager.releaseNodeList(WildlifeNode);
         systemManager.releaseNodeList(MonsterSpawnNode);
      }
   }
}

