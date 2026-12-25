package game.scenes.survival1.shared.systems
{
   import engine.components.Id;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.survival1.shared.nodes.TriggerHitNode;
   import game.systems.GameSystem;
   
   public class TriggerHitSystem extends GameSystem
   {
      
      public function TriggerHitSystem()
      {
         super(TriggerHitNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(node:TriggerHitNode, time:Number) : void
      {
         var name:String = null;
         var triggerId:String = null;
         var id:Id = null;
         var playerOff:Boolean = true;
         if(node.entityList.entities.length > 0)
         {
            if(!node.animatedHit.active)
            {
               for each(name in node.entityList.entities)
               {
                  for each(triggerId in node.animatedHit.validEntities)
                  {
                     if(triggerId == name)
                     {
                        node.animatedHit.active = true;
                        if(node.animatedHit.visualTimeline)
                        {
                           if(!node.animatedHit.visualTimeline.playing)
                           {
                              node.animatedHit.visualTimeline.play();
                           }
                        }
                        if(node.animatedHit.triggered)
                        {
                           node.animatedHit.triggered.dispatch();
                        }
                        if(Boolean(node.animatedHit.triggerAfterAnimation))
                        {
                           node.animatedHit.visualTimeline.handleLabel("ending",node.animatedHit.triggerAfterAnimation);
                        }
                     }
                  }
               }
            }
         }
         for each(name in node.entityList.entities)
         {
            if(name == "player")
            {
               playerOff = false;
            }
         }
         if(playerOff)
         {
            if(node.animatedHit.offTriggered && node.animatedHit.active)
            {
               id = node.entity.get(Id);
               node.animatedHit.offTriggered.dispatch();
               node.animatedHit.active = false;
            }
         }
         if(node.entityList.entities.length == 0)
         {
            if(node.animatedHit.active)
            {
               node.animatedHit.active = false;
               if(node.animatedHit.offTriggered)
               {
                  node.animatedHit.offTriggered.dispatch();
               }
            }
         }
      }
   }
}

