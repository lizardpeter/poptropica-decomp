package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.classes.TimedTile;
   import game.scenes.lands.shared.components.HitTileComponent;
   import game.scenes.lands.shared.nodes.LandColliderNode;
   import game.scenes.lands.shared.nodes.SpecialTilesNode;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.util.AudioUtils;
   
   public class SpecialTilesSystem extends System
   {
      
      private var colliderNodes:NodeList;
      
      private var specialNodes:NodeList;
      
      public function SpecialTilesSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var hitTile:HitTileComponent = null;
         var node:LandColliderNode = null;
         var special:TileTypeSpecial = null;
         var timer:TimedTile = null;
         var timer2:TimedTile = null;
         var curTile:TileSelector = null;
         var landGroup:LandGroup = null;
         var specNode:SpecialTilesNode = specialNodes.head;
         if(specNode == null)
         {
            return;
         }
         node = this.colliderNodes.head;
         while(node)
         {
            hitTile = node.hitTile;
            if(hitTile.hitChanged)
            {
               special = specNode.gameData.gameData.tileSpecials[hitTile.tileType];
               if(special)
               {
                  if(special.specialType == "crumble")
                  {
                     timer = new TimedTile(new TileSelector(hitTile.tile,hitTile.tileType,hitTile.tileMap),0.5);
                     timer.blastOnComplete = true;
                     specNode.timers.addTile(timer);
                  }
                  else if(special.specialType == "explode_trap")
                  {
                     timer2 = new TimedTile(new TileSelector(hitTile.tile,hitTile.tileType,hitTile.tileMap),0.1);
                     timer2.blastOnComplete = true;
                     timer2.crumble = false;
                     specNode.timers.addTile(timer2);
                  }
                  else if(special.specialType == "trap")
                  {
                     curTile = new TileSelector(hitTile.tile,hitTile.tileType,hitTile.tileMap);
                     landGroup = this.group as LandGroup;
                     (curTile.tileType as ClipTileType).swapClipTile(landGroup.gameData.getFGLayer(),curTile,special.swapTile,special.offsetX,special.offsetY);
                     if(special.sound != "")
                     {
                        AudioUtils.play(landGroup,"effects/" + special.sound,1,false,"effects");
                     }
                  }
               }
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.colliderNodes = systemManager.getNodeList(LandColliderNode);
         this.specialNodes = systemManager.getNodeList(SpecialTilesNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.colliderNodes = null;
         this.specialNodes = null;
      }
   }
}

