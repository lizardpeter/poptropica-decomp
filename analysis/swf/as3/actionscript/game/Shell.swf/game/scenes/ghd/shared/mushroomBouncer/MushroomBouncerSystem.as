package game.scenes.ghd.shared.mushroomBouncer
{
   import engine.components.Id;
   import game.data.motion.time.FixedTimestep;
   import game.systems.GameSystem;
   
   public class MushroomBouncerSystem extends GameSystem
   {
      
      public function MushroomBouncerSystem()
      {
         super(MushroomBouncerNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 10;
      }
      
      private function updateNode(node:MushroomBouncerNode, time:Number) : void
      {
         var id:Id = null;
         if(node.currentHit.hit)
         {
            id = node.currentHit.hit.get(Id);
            if(id && id.id.indexOf("mushroom") > -1)
            {
               if(!node.mushroom.bouncing)
               {
                  node.mushroom.bouncing = true;
                  node.motionControl.lockInput = true;
               }
            }
            else if(node.mushroom.bouncing)
            {
               node.mushroom.bouncing = false;
               node.motionControl.lockInput = false;
            }
         }
      }
   }
}

