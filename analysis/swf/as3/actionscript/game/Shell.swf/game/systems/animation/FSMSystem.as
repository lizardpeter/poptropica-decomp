package game.systems.animation
{
   import game.components.animation.FSMControl;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.animation.FSMNode;
   import game.systems.GameSystem;
   
   public class FSMSystem extends GameSystem
   {
      
      public function FSMSystem()
      {
         super(FSMNode,updateNode);
         super._defaultPriority = 58;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(param1:FSMNode, param2:Number) : void
      {
         if(param1.fsmControl.active)
         {
            updateState(param1,param2);
         }
      }
      
      private function updateState(param1:FSMNode, param2:Number) : void
      {
         var _loc3_:FSMControl = param1.fsmControl;
         if(_loc3_._invalidate)
         {
            if(_loc3_.stateChange)
            {
               _loc3_.stateChange.dispatch(_loc3_.state.type,param1.entity);
               if(!_loc3_.active)
               {
                  return;
               }
            }
            _loc3_._invalidate = false;
            _loc3_.state.start();
            if(_loc3_._invalidate)
            {
               updateState(param1,param2);
               return;
            }
         }
         if(_loc3_.state)
         {
            _loc3_.state.update(param2);
            if(_loc3_._invalidate)
            {
               updateState(param1,param2);
               return;
            }
         }
      }
   }
}

