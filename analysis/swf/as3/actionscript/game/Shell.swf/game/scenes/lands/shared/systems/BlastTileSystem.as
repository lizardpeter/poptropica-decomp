package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.components.TileBlaster;
   import game.scenes.lands.shared.nodes.LandEditNode;
   import game.scenes.lands.shared.nodes.LandGameNode;
   import game.scenes.lands.shared.nodes.LandHazardNode;
   import game.scenes.lands.shared.particles.TileBlastEffect;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import org.flintparticles.twoD.renderers.DisplayObjectRenderer;
   
   public class BlastTileSystem extends System
   {
      
      private var blastEffect:TileBlastEffect;
      
      private var blastList:Vector.<TileSelector>;
      
      private var editNodeList:NodeList;
      
      private var masterEditNode:LandEditNode;
      
      private var specialTiles:Dictionary;
      
      private var gameNodeList:NodeList;
      
      private var hazardNodes:NodeList;
      
      public function BlastTileSystem(blastContainer:DisplayObjectContainer)
      {
         super();
         this.createBlastEffect(blastContainer);
      }
      
      override public function update(time:Number) : void
      {
         var size:int = 0;
         var i:int = 0;
         var select:TileSelector = null;
         var tile:LandTile = null;
         var special:TileTypeSpecial = null;
         if(this.masterEditNode == null || this.masterEditNode.entity.sleeping)
         {
            return;
         }
         this.blastEffect.update(time);
         if(this.blastList.length <= 0)
         {
            return;
         }
         var count:int = Math.min(4,this.blastList.length);
         this.blastEffect.setParticleScale(0.5,2);
         this.blastEffect.setCount(5);
         var updateRect:Rectangle = new Rectangle();
         for(i = count - 1; i >= 0; )
         {
            select = this.blastList[i];
            tile = select.tile;
            size = select.tileMap.tileSize;
            if((tile.type & select.tileType.type) == 0)
            {
               this.blastList[i] = null;
            }
            else
            {
               tile.type &= ~select.tileType.type;
               updateRect.setTo(tile.col * size,tile.row * size,size,size);
               select.tileMap.layer.renderArea(updateRect);
               this.blastEffect.bitmap = select.tileType.colorBitmap;
               this.blastEffect.setBlastCenter((tile.col + 0.5) * size,(tile.row + 0.5) * size);
               this.blastEffect.start();
            }
            i--;
         }
         this.masterEditNode.audio.playCurrentAction("destroy");
         for(i = count - 1; i >= 0; )
         {
            select = this.blastList[i];
            if(select != null)
            {
               special = this.specialTiles[select.tileType];
               if(special)
               {
                  if(special.specialType == "explode")
                  {
                     this.doTileExplosion(select.tile,select.tileMap,160);
                  }
                  else if(special.specialType == "explode_trap")
                  {
                     this.doTileExplosion(select.tile,select.tileMap,160);
                  }
               }
               this.masterEditNode.blaster.onTileBlasted.dispatch(select.tile,select.tileType,select.tileMap);
            }
            i--;
         }
         this.blastList.splice(0,count);
      }
      
      public function doTileExplosion(tile:LandTile, tileMap:TileMap, radius:Number) : void
      {
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d:Number = NaN;
         var node:LandHazardNode = null;
         var tx:Number = this.masterEditNode.game.gameData.mapOffsetX + tile.col * tileMap.tileSize;
         var ty:Number = tile.row * tileMap.tileSize;
         node = this.hazardNodes.head;
         while(node)
         {
            dx = node.spatial.x - tx;
            dy = node.spatial.y - ty;
            d = dx * dx + dy * dy;
            if(d < radius * radius)
            {
               if(d < 1)
               {
                  d = 1;
                  dx = 1;
               }
               d = Math.sqrt(d);
               dx /= d;
               dy /= d;
               node.life.forceHit(4000 / (d + 10));
               node.motion.velocity.x += 40000 * dx / d;
               node.motion.velocity.y += 40000 * dy / d;
            }
            node = node.next;
         }
         this.blastRadius(tileMap.layer,tx,ty,radius);
      }
      
      public function doExplosion(x:Number, y:Number, layer:TileLayer, radius:Number) : void
      {
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d:Number = NaN;
         var node:LandHazardNode = null;
         node = this.hazardNodes.head;
         while(node)
         {
            dx = node.spatial.x - x;
            dy = node.spatial.y - y;
            d = dx * dx + dy * dy;
            if(d < radius * radius)
            {
               if(d < 1)
               {
                  d = 1;
                  dx = 1;
               }
               d = Math.sqrt(d);
               dx /= d;
               dy /= d;
               node.life.forceHit(4000 / (d + 10));
               node.motion.velocity.x += 40000 * dx / d;
               node.motion.velocity.y += 40000 * dy / d;
            }
            node = node.next;
         }
         this.blastRadius(layer,x,y,radius);
      }
      
      public function blastRadius(layer:TileLayer, x:Number, y:Number, radius:Number) : void
      {
         var tmap:TileMap = null;
         var deltaXMax:Number = NaN;
         var row:int = 0;
         var maxRow:int = 0;
         var col:int = 0;
         var maxCol:int = 0;
         var tile:LandTile = null;
         var deltaY:Number = NaN;
         var i:int = 0;
         var maps:Vector.<TileMap> = layer.getMaps();
         x -= this.masterEditNode.game.gameData.mapOffsetX;
         var blaster:TileBlaster = this.masterEditNode.blaster;
         for(i = maps.length - 1; i >= 0; )
         {
            tmap = maps[i];
            deltaY = -radius;
            row = (y + deltaY) / tmap.tileSize;
            if(row < 0)
            {
               row = 0;
            }
            maxRow = (y + radius) / tmap.tileSize;
            if(maxRow >= tmap.rows)
            {
               maxRow = tmap.rows - 1;
            }
            while(row <= maxRow)
            {
               deltaXMax = Math.sqrt(radius * radius - deltaY * deltaY);
               deltaY += tmap.tileSize;
               col = (x - deltaXMax) / tmap.tileSize;
               if(col < 0)
               {
                  col = 0;
               }
               maxCol = (x + deltaXMax) / tmap.tileSize;
               if(maxCol >= tmap.cols)
               {
                  maxCol = tmap.cols - 1;
               }
               while(col <= maxCol)
               {
                  tile = tmap.getTile(row,col);
                  if(tile.type != 0)
                  {
                     blaster.addTile(new TileSelector(tile,tmap.getType(tile),tmap));
                  }
                  col++;
               }
               row++;
            }
            i--;
         }
      }
      
      public function blastSemiCircle(layer:TileLayer, x:Number, y:Number, radius:Number) : void
      {
         var tmap:TileMap = null;
         var deltaXMax:Number = NaN;
         var row:int = 0;
         var maxRow:int = 0;
         var col:int = 0;
         var maxCol:int = 0;
         var tile:LandTile = null;
         var deltaY:Number = NaN;
         var i:int = 0;
         var maps:Vector.<TileMap> = layer.getMaps();
         x -= this.masterEditNode.game.gameData.mapOffsetX;
         var blaster:TileBlaster = this.masterEditNode.blaster;
         for(i = maps.length - 1; i >= 0; )
         {
            tmap = maps[i];
            deltaY = 0;
            row = y / tmap.tileSize;
            if(row < 0)
            {
               row = 0;
            }
            maxRow = (y + radius) / tmap.tileSize;
            if(maxRow >= tmap.rows)
            {
               maxRow = tmap.rows - 1;
            }
            while(row <= maxRow)
            {
               deltaXMax = Math.sqrt(radius * radius - deltaY * deltaY);
               deltaY += tmap.tileSize;
               col = (x - deltaXMax) / tmap.tileSize;
               if(col < 0)
               {
                  col = 0;
               }
               maxCol = (x + deltaXMax) / tmap.tileSize;
               if(maxCol >= tmap.cols)
               {
                  maxCol = tmap.cols - 1;
               }
               while(col <= maxCol)
               {
                  tile = tmap.getTile(row,col);
                  if(tile.type != 0)
                  {
                     blaster.addTile(new TileSelector(tile,tmap.getType(tile),tmap));
                  }
                  col++;
               }
               row++;
            }
            i--;
         }
      }
      
      private function createBlastEffect(blastParent:DisplayObjectContainer) : void
      {
         this.blastEffect = new TileBlastEffect();
         this.blastEffect.init();
         var blastDisplay:DisplayObjectRenderer = new DisplayObjectRenderer();
         blastDisplay.mouseEnabled = blastDisplay.mouseChildren = false;
         blastDisplay.x = 0;
         blastDisplay.y = 0;
         blastDisplay.addEmitter(this.blastEffect);
         blastParent.addChild(blastDisplay);
      }
      
      private function gameNodeAdded(node:LandGameNode) : void
      {
         this.specialTiles = node.game.gameData.tileSpecials;
      }
      
      private function editNodeAdded(node:LandEditNode) : void
      {
         if(this.masterEditNode == null)
         {
            this.setMasterEditNode(node);
         }
      }
      
      private function editNodeRemoved(node:LandEditNode) : void
      {
         if(this.masterEditNode == node)
         {
            if(this.editNodeList.head)
            {
               this.setMasterEditNode(this.editNodeList.head);
            }
            else
            {
               this.masterEditNode = null;
            }
         }
      }
      
      private function setMasterEditNode(node:LandEditNode) : void
      {
         this.masterEditNode = node;
         this.blastList = node.blaster.blastTiles;
         node.blaster.blaster = this.blastEffect;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.hazardNodes = systemManager.getNodeList(LandHazardNode);
         this.gameNodeList = systemManager.getNodeList(LandGameNode);
         this.gameNodeList.nodeAdded.add(this.gameNodeAdded);
         if(this.gameNodeList.head)
         {
            this.gameNodeAdded(this.gameNodeList.head);
         }
         this.editNodeList = systemManager.getNodeList(LandEditNode);
         this.editNodeList.nodeAdded.add(this.editNodeAdded);
         this.editNodeList.nodeRemoved.add(this.editNodeRemoved);
         if(this.editNodeList.head)
         {
            this.setMasterEditNode(this.editNodeList.head);
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.gameNodeList.nodeAdded.remove(this.gameNodeAdded);
         this.gameNodeList = null;
         this.editNodeList.nodeAdded.remove(this.editNodeAdded);
         this.editNodeList.nodeRemoved.remove(this.editNodeRemoved);
         this.hazardNodes = null;
         this.editNodeList = null;
      }
   }
}

