package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.nodes.LandMeteorNode;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.util.AudioUtils;
   
   public class LandMeteorSystem extends System
   {
      
      private var meteorNodes:NodeList;
      
      private var tileHits:TileBitmapHits;
      
      private var blastSystem:BlastTileSystem;
      
      private var fgLayer:TileLayer;
      
      public function LandMeteorSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var sp:Spatial = null;
         var node:LandMeteorNode = null;
         node = this.meteorNodes.head;
         while(node)
         {
            sp = node.spatial;
            if(sp.x < -40 || sp.x > 3000 || sp.y > 3000)
            {
               node.meteor.onRemoved.dispatch();
               this.group.removeEntity(node.entity,true);
            }
            else if(!this.tileHits.isEmpty(sp.x,sp.y))
            {
               if(this.blastSystem != null)
               {
                  this.blastSystem.doExplosion(sp.x,sp.y,this.fgLayer,180);
               }
               AudioUtils.play(this.group,"effects/explosion_01.mp3",1,false,"effects");
               if(node.meteor.spawnPoptanium)
               {
                  (this.group as LandGroup).spawnPoptanium(sp.x,sp.y,50);
               }
               node.meteor.onRemoved.dispatch();
               this.group.removeEntity(node.entity,true);
            }
            node = node.next;
         }
      }
      
      private function nodeRemoved(node:LandMeteorNode) : void
      {
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.meteorNodes = systemManager.getNodeList(LandMeteorNode);
         this.meteorNodes.nodeRemoved.add(this.nodeRemoved);
         var gameData:LandGameData = (this.group as LandGroup).gameData;
         this.tileHits = gameData.tileHits;
         this.fgLayer = gameData.getFGLayer();
         this.blastSystem = group.getSystem(BlastTileSystem) as BlastTileSystem;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.blastSystem = null;
         this.tileHits = null;
         this.meteorNodes.nodeRemoved.remove(this.nodeRemoved);
         this.meteorNodes = null;
      }
   }
}

