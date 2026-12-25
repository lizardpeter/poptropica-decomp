package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.monsters.components.Spider;
   import game.scenes.lands.shared.monsters.nodes.SpiderNode;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class SpiderSystem extends System
   {
      
      private var spiderNodes:NodeList;
      
      private var gameData:LandGameData;
      
      private var treeMap:TileMap;
      
      private var webTile:uint = 8388608;
      
      public function SpiderSystem(landGroup:LandGroup)
      {
         super();
         landGroup.onBiomeChanged.add(this.biomeChanged);
         this.gameData = landGroup.gameData;
         this.treeMap = gameData.tileMaps["trees"];
      }
      
      override public function update(time:Number) : void
      {
         var tile:LandTile = null;
         var spider:Spider = null;
         var spatial:Spatial = null;
         var node:SpiderNode = null;
         var r:int = 0;
         var c:int = 0;
         var motion:Motion = null;
         var nx:Number = NaN;
         var ny:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d:Number = NaN;
         var dtheta:Number = NaN;
         node = this.spiderNodes.head;
         for(; node; node = node.next)
         {
            if(!node.entity.sleeping)
            {
               spider = node.spider;
               spatial = node.spatial;
               r = spatial.y / this.treeMap.tileSize;
               if(r >= this.treeMap.rows)
               {
                  this.systemManager.removeEntity(node.entity);
               }
               else
               {
                  c = (spatial.x - this.gameData.mapOffsetX) / this.treeMap.tileSize;
                  tile = this.treeMap.getTile(r,c);
                  if(spider.falling > 20)
                  {
                     if(!(tile.type & this.webTile))
                     {
                        continue;
                     }
                     spider.falling = 0;
                     node.entity.remove(Motion);
                  }
                  else if(!(tile.type & this.webTile))
                  {
                     if(++spider.falling > 20)
                     {
                        motion = new Motion();
                        motion.acceleration.y = 500;
                        node.entity.add(motion,Motion);
                        continue;
                     }
                  }
                  if(!spider.moving)
                  {
                     if(Math.random() < 0.02)
                     {
                        nx = spatial.x - 32 + 64 * Math.random();
                        ny = spatial.y - 32 + 64 * Math.random();
                        tile = this.treeMap.getTileAt(nx - this.gameData.mapOffsetX,ny);
                        if(tile.type & this.webTile)
                        {
                           spider.setDest(nx,ny);
                        }
                     }
                  }
                  else
                  {
                     dx = spider.targetX - spatial.x;
                     dy = spider.targetY - spatial.y;
                     d = Math.sqrt(dx * dx + dy * dy);
                     if(d < 4)
                     {
                        spider.moving = false;
                        spatial.x = spider.targetX;
                        spatial.y = spider.targetY;
                     }
                     else
                     {
                        dtheta = 180 / 3.141592653589793 * Math.atan2(dy,dx) - spatial.rotation;
                        if(dtheta > 180)
                        {
                           dtheta -= 360;
                        }
                        else if(dtheta < -180)
                        {
                           dtheta += 360;
                        }
                        spatial.rotation += dtheta / 8;
                        if(Math.abs(dtheta) < 20)
                        {
                           spatial.x += dx / d;
                           spatial.y += dy / d;
                        }
                     }
                  }
               }
            }
         }
      }
      
      public function biomeChanged() : void
      {
         this.treeMap = this.gameData.tileMaps["trees"];
      }
      
      private function nodeAdded(node:SpiderNode) : void
      {
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.spiderNodes = systemManager.getNodeList(SpiderNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.spiderNodes = null;
      }
   }
}

