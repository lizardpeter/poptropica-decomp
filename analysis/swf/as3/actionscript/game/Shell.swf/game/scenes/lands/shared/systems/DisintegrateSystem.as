package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.components.Disintegrate;
   import game.scenes.lands.shared.nodes.DisintegrateNode;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   
   public class DisintegrateSystem extends System
   {
      
      private var nodeList:NodeList;
      
      private var blastSystem:BlastTileSystem;
      
      private var fgLayer:TileLayer;
      
      private var autoRemoveCount:int = 0;
      
      public function DisintegrateSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var sp:Spatial = null;
         var disintegrate:Disintegrate = null;
         var node:DisintegrateNode = this.nodeList.head;
         if(node == null)
         {
            if(++this.autoRemoveCount >= 180)
            {
               this.group.removeSystem(this,true);
            }
            return;
         }
         this.autoRemoveCount = 0;
         while(node)
         {
            disintegrate = node.disintegrate;
            if(disintegrate.timer++ >= disintegrate.waitFrames)
            {
               disintegrate.timer = 0;
               sp = node.spatial;
               if(this.blastSystem != null)
               {
                  this.blastSystem.blastRadius(this.fgLayer,sp.x,sp.y,disintegrate.radius);
               }
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.nodeList = systemManager.getNodeList(DisintegrateNode);
         var gameData:LandGameData = (this.group as LandGroup).gameData;
         this.fgLayer = gameData.getFGLayer();
         this.blastSystem = group.getSystem(BlastTileSystem) as BlastTileSystem;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.blastSystem = null;
         this.nodeList = null;
      }
   }
}

