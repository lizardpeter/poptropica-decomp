package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.nodes.LandCollectibleNode;
   import org.osflash.signals.Signal;
   
   public class LandCollectibleSystem extends System
   {
      
      private var _collectibles:NodeList;
      
      public var onCollected:Signal;
      
      public function LandCollectibleSystem(landGroup:LandGroup)
      {
         super();
         landGroup.onLeaveScene.add(this.destroyCollectibles);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this.onCollected = new Signal(Entity);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         this._collectibles = systemManager.getNodeList(LandCollectibleNode);
      }
      
      override public function update(time:Number) : void
      {
         var node:LandCollectibleNode = null;
         node = this._collectibles.head;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               if(node.hit.isHit)
               {
                  node.entity.sleeping = true;
                  this.onCollected.dispatch(node.entity,node.collectible);
                  this.group.removeEntity(node.entity,true);
               }
            }
            node = node.next;
         }
      }
      
      public function destroyCollectibles() : void
      {
         var node:LandCollectibleNode = null;
         node = this._collectibles.head;
         while(node)
         {
            this.group.removeEntity(node.entity,true);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(LandCollectibleNode);
      }
   }
}

