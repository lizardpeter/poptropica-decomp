package game.scenes.carrot.smelter.systems
{
   import ash.core.Engine;
   import engine.components.Motion;
   import game.components.hit.Mover;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.carrot.smelter.components.Conveyor;
   import game.scenes.carrot.smelter.components.ConveyorControlComponent;
   import game.scenes.carrot.smelter.nodes.ConveyorNode;
   import game.systems.GameSystem;
   
   public class ConveyorSystem extends GameSystem
   {
      
      private static const MAX_ROTATION:int = -250;
      
      private var _conveyorControl:ConveyorControlComponent;
      
      public function ConveyorSystem(conveyorControl:ConveyorControlComponent)
      {
         _conveyorControl = conveyorControl;
         super(ConveyorNode,updateNode);
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         super.addToEngine(systemManager);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(node:ConveyorNode, time:Number) : void
      {
         var motion:Motion = null;
         var mover:Mover = null;
         var conveyor:Conveyor = node.conveyor;
         if(conveyor.gears)
         {
            motion = conveyor.motion;
            if(_conveyorControl.moving)
            {
               if(motion.rotationVelocity > -250)
               {
                  motion.rotationVelocity -= conveyor.easing;
               }
               else
               {
                  motion.rotationVelocity = -250;
               }
            }
            else if(motion.rotationVelocity < 0)
            {
               motion.rotationVelocity += conveyor.easing;
            }
            else
            {
               motion.rotationVelocity = 0;
            }
         }
         else
         {
            mover = conveyor.mover;
            if(_conveyorControl.moving)
            {
               if(mover.velocity.x > -250)
               {
                  mover.velocity.x -= conveyor.easing;
               }
               else
               {
                  mover.velocity.x = -250;
               }
            }
            else if(mover.velocity.x < 0)
            {
               mover.velocity.x += conveyor.easing;
            }
            else
            {
               mover.velocity.x = 0;
            }
         }
      }
   }
}

