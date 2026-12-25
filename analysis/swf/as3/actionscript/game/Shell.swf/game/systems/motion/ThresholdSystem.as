package game.systems.motion
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Spatial;
   import game.components.motion.Threshold;
   import game.nodes.motion.ThresholdNode;
   
   public class ThresholdSystem extends ListIteratingSystem
   {
      
      public const WITHIN:String = "<>";
      
      public const EQUALS:String = "==";
      
      public const GREATER:String = ">";
      
      public const LESS:String = "<";
      
      public const GREATER_EQUALS:String = ">=";
      
      public const LESS_EQUALS:String = "<=";
      
      public function ThresholdSystem()
      {
         super(ThresholdNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:ThresholdNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Threshold = param1.threshold;
         var _loc5_:Spatial = param1.spatial;
         var _loc6_:Spatial = param1.threshold.target;
         if(_loc6_)
         {
            _loc3_ = _loc6_[_loc4_.property] + _loc4_.offset;
         }
         else
         {
            _loc3_ = _loc4_.threshold + _loc4_.offset;
         }
         if(_loc4_.operator == "==")
         {
            trigger(param1,_loc5_[_loc4_.property] == _loc3_);
         }
         else if(_loc4_.operator == ">")
         {
            trigger(param1,_loc5_[_loc4_.property] > _loc3_);
         }
         else if(_loc4_.operator == "<")
         {
            trigger(param1,_loc5_[_loc4_.property] < _loc3_);
         }
         else if(_loc4_.operator == ">=")
         {
            trigger(param1,_loc5_[_loc4_.property] >= _loc3_);
         }
         else if(_loc4_.operator == "<=")
         {
            trigger(param1,_loc5_[_loc4_.property] <= _loc3_);
         }
         else if(_loc4_.operator == "<>")
         {
            if(_loc6_)
            {
               if(_loc6_[_loc4_.property] == 0 && _loc5_[_loc4_.property] == 0)
               {
                  return;
               }
               trigger(param1,Math.abs(_loc6_[_loc4_.property] - _loc5_[_loc4_.property]) < _loc4_.offset);
            }
            else
            {
               if(_loc4_.threshold == 0 && _loc5_[_loc4_.property] == 0)
               {
                  return;
               }
               trigger(param1,Math.abs(_loc4_.threshold - _loc5_[_loc4_.property]) < _loc4_.offset);
            }
         }
      }
      
      private function trigger(param1:ThresholdNode, param2:Boolean) : void
      {
         if(!param1.threshold._firstCheck)
         {
            if(param2)
            {
               if(!param1.threshold.isInside)
               {
                  param1.threshold.isInside = true;
                  if(param1.threshold.entered.numListeners > 0)
                  {
                     param1.threshold.entered.dispatch();
                  }
               }
            }
            else if(param1.threshold.isInside)
            {
               param1.threshold.isInside = false;
               if(param1.threshold.exitted.numListeners > 0)
               {
                  param1.threshold.exitted.dispatch();
               }
            }
         }
         else
         {
            param1.threshold._firstCheck = false;
            if(param2)
            {
               param1.threshold.isInside = true;
               if(param1.threshold.entered.numListeners > 0)
               {
                  param1.threshold.entered.dispatch();
               }
            }
            else
            {
               param1.threshold.isInside = false;
               if(param1.threshold.exitted.numListeners > 0)
               {
                  param1.threshold.exitted.dispatch();
               }
            }
         }
      }
   }
}

