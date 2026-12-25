package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.nodes.LifeNode;
   import org.osflash.signals.Signal;
   
   public class LifeSystem extends System
   {
      
      private var lifeNodes:NodeList;
      
      public var onEntityDied:Signal;
      
      public function LifeSystem()
      {
         super();
         this.onEntityDied = new Signal(Entity);
      }
      
      override public function update(time:Number) : void
      {
         var life:Life = null;
         var node:LifeNode = null;
         node = this.lifeNodes.head as LifeNode;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               life = node.life;
               if(life.alive)
               {
                  if(life._resetting)
                  {
                     life._resetTimer -= time;
                     if(life._resetTimer <= 0)
                     {
                        life._hittable = true;
                        life._resetting = false;
                     }
                  }
                  if(life.curLife != life.targetLife)
                  {
                     life.curLife += (life.targetLife - life.curLife) * 0.1;
                     if(life.curLife <= 0)
                     {
                        life.curLife = 0;
                     }
                  }
                  if(life.curLife <= 0)
                  {
                     life._hittable = false;
                     life.alive = false;
                     life._resetting = false;
                     this.onEntityDied.dispatch(node.entity);
                  }
                  else if(life.regenRate > 0)
                  {
                     life.targetLife += life.regenRate * time;
                     if(life.targetLife > life.maxLife)
                     {
                        life.targetLife = life.maxLife;
                     }
                  }
               }
            }
            node = node.next;
         }
      }
      
      private function nodeRemoved(node:LifeNode) : void
      {
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.lifeNodes = systemManager.getNodeList(LifeNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.onEntityDied.removeAll();
         this.lifeNodes = null;
      }
   }
}

