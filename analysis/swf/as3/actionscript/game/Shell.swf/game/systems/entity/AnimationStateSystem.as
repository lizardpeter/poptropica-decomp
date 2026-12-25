package game.systems.entity
{
   import game.components.entity.State;
   import game.data.StateData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.StateNode;
   import game.systems.GameSystem;
   
   public class AnimationStateSystem extends GameSystem
   {
      
      public function AnimationStateSystem()
      {
         super(StateNode,updateNode,null,nodeRemoved);
         super._defaultPriority = 2;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function nodeRemoved(param1:StateNode) : void
      {
         param1.state.updateComplete.removeAll();
         param1.state.updateComplete = null;
      }
      
      private function updateNode(param1:StateNode, param2:Number) : void
      {
         var _loc3_:State = param1.state;
         if(_loc3_.invalidate)
         {
            if(updateValue(param1))
            {
               _loc3_.invalidate = false;
               _loc3_.hasChanged = true;
               return;
            }
         }
         if(_loc3_.hasChanged)
         {
            _loc3_.hasChanged = false;
            if(_loc3_.updateComplete)
            {
               _loc3_.updateComplete.dispatch(param1.entity);
            }
         }
      }
      
      private function updateValue(param1:StateNode) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:StateData = null;
         var _loc2_:Boolean = true;
         for each(var _loc6_:StateData in param1.state.states)
         {
            if(_loc6_.invalidate)
            {
               if(_loc6_.parentStateData)
               {
                  if(_loc6_.parentStateData.invalidate)
                  {
                     _loc2_ = false;
                     continue;
                  }
                  _loc6_.value = _loc6_.parentStateData.value;
               }
               if(_loc6_.childrenStates)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc6_.childrenStates.length)
                  {
                     _loc4_ = _loc6_.childrenStates[_loc5_];
                     _loc4_.value = _loc6_.value;
                     _loc4_.invalidate = true;
                     _loc5_++;
                  }
               }
               _loc6_.invalidate = false;
            }
         }
         return _loc2_;
      }
   }
}

