package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.components.HitTileComponent;
   import game.scenes.lands.shared.nodes.LandColliderNode;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class LandHitSystem extends System
   {
      
      private var colliderNodes:NodeList;
      
      private var tileOffsetX:int;
      
      private var hitLayer:TileLayer;
      
      public function LandHitSystem(hitLayer:TileLayer)
      {
         super();
         this.hitLayer = hitLayer;
         this.tileOffsetX = hitLayer.getRenderContext().mapOffsetX;
      }
      
      override public function update(time:Number) : void
      {
         var hitColor:uint = 0;
         var hitTile:HitTileComponent = null;
         var node:LandColliderNode = null;
         var tmap:TileMap = null;
         var tileX:Number = NaN;
         var tileY:Number = NaN;
         var tile:LandTile = null;
         var i:int = 0;
         var tileType:TileType = null;
         var tileMaps:Vector.<TileMap> = this.hitLayer.getMaps();
         if(tileMaps == null)
         {
            return;
         }
         node = this.colliderNodes.head;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               hitColor = node.bitmapCollider.platformColor;
               hitTile = node.hitTile;
               if(hitColor == 0)
               {
                  hitTile.setTile(null,null,null);
                  hitTile.hitChanged = false;
               }
               else
               {
                  tileX = node.bitmapCollider.platformHitX - this.tileOffsetX;
                  tileY = node.bitmapCollider.platformHitY + node.edge.rectangle.bottom + 6;
                  for(i = tileMaps.length - 1; i >= 0; )
                  {
                     tmap = tileMaps[i];
                     if(tmap.drawHits != false)
                     {
                        tile = tmap.getTileAt(tileX,tileY);
                        if(tile != null && tile.type != 0)
                        {
                           tileType = tmap.getType(tile);
                           if(tile == hitTile.tile && tileType == hitTile.tileType)
                           {
                              hitTile.hitChanged = false;
                           }
                           else if(tileType.hitGroundColor != 0)
                           {
                              hitTile.setTile(tile,tmap,tileType);
                              hitTile.hitChanged = true;
                              break;
                           }
                        }
                     }
                     i--;
                  }
               }
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.colliderNodes = systemManager.getNodeList(LandColliderNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(LandColliderNode);
      }
   }
}

