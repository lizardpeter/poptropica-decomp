package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TimedTile;
   import game.scenes.lands.shared.nodes.TimedTilesNode;
   import org.osflash.signals.Signal;
   
   public class TimedTileSystem extends System
   {
      
      private var nodeList:NodeList;
      
      public var onTimerComplete:Signal;
      
      public function TimedTileSystem()
      {
         super();
         this.onTimerComplete = new Signal(TimedTile);
      }
      
      override public function update(time:Number) : void
      {
         var timedTile:TimedTile = null;
         var i:int = 0;
         var selector:TileSelector = null;
         var node:TimedTilesNode = this.nodeList.head;
         if(node == null || node.entity.sleeping)
         {
            return;
         }
         var timedTiles:Vector.<TimedTile> = node.timedList.timedTiles;
         for(i = timedTiles.length - 1; i >= 0; )
         {
            timedTile = timedTiles[i];
            timedTile.timer -= time;
            selector = timedTile.selector;
            if(timedTile.timer <= 0)
            {
               timedTiles[i] = timedTiles[timedTiles.length - 1];
               timedTiles.pop();
               this.onTimerComplete.dispatch(timedTile);
               if(timedTile.destroyOnComplete)
               {
                  selector.tileMap.clearType(selector.tile,selector.tileType.type);
               }
               else if(timedTile.blastOnComplete)
               {
                  node.blaster.addImmediate(selector);
               }
            }
            else if(timedTile.crumble)
            {
               node.blaster.crumble(selector.tileType,(selector.tile.col + 0.5) * selector.tileMap.tileSize,(selector.tile.row + 0.5) * selector.tileMap.tileSize);
            }
            i--;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.nodeList = systemManager.getNodeList(TimedTilesNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.onTimerComplete.removeAll();
         systemManager.releaseNodeList(TimedTilesNode);
      }
   }
}

