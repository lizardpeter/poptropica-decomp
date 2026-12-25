package game.systems.entity
{
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.AlertSoundNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class AlertSoundSystem extends GameSystem
   {
      
      public var triggered:Signal;
      
      public var reset:Signal;
      
      public function AlertSoundSystem()
      {
         super(AlertSoundNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         triggered = new Signal();
         reset = new Signal();
      }
      
      private function updateNode(param1:AlertSoundNode, param2:Number) : void
      {
         if(param1.entityList.entities.length > 0)
         {
            if(!param1.alert.checkReset)
            {
               triggered.dispatch();
            }
            else if(param1.alert.active)
            {
               triggered.dispatch();
               param1.alert.active = false;
            }
         }
         else if(param1.alert.checkReset)
         {
            param1.alert.active = true;
            reset.dispatch();
         }
      }
   }
}

