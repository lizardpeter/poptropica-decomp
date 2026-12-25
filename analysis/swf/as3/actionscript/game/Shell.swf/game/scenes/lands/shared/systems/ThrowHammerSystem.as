package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.lands.shared.nodes.ThrowHammerNode;
   
   public class ThrowHammerSystem extends System
   {
      
      private var nodeList:NodeList;
      
      private var autoRemoveCount:int = 0;
      
      public function ThrowHammerSystem()
      {
         super();
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function update(time:Number) : void
      {
         var spatial:Spatial = null;
         var target:Spatial = null;
         var motion:Motion = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d:Number = NaN;
         var node:ThrowHammerNode = this.nodeList.head;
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
            spatial = node.spatial;
            target = node.target.target;
            dx = target.x - spatial.x;
            dy = target.y - spatial.y;
            d = dx * dx + dy * dy;
            if(++node.hammer.waitCount > 30 && d < 6400)
            {
               if(Boolean(node.hammer.onHammerReturn))
               {
                  node.hammer.onHammerReturn(node.entity);
               }
            }
            else
            {
               d = Math.sqrt(d);
               dx /= d;
               dy /= d;
               motion = node.motion;
               motion.velocity.x += 800 * dx * time;
               motion.velocity.y += 800 * dy * time;
               motion.velocity.x *= 0.98;
               motion.velocity.y *= 0.98;
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.nodeList = systemManager.getNodeList(ThrowHammerNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.nodeList = null;
      }
   }
}

