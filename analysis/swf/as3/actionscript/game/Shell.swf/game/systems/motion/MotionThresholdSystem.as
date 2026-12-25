package game.systems.motion
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Motion;
   import game.components.motion.MotionThreshold;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.MotionThresholdNode;
   
   public class MotionThresholdSystem extends ListIteratingSystem
   {
      
      public const WITHIN:String = "<>";
      
      public const EQUALS:String = "==";
      
      public const GREATER:String = ">";
      
      public const LESS:String = "<";
      
      public const GREATER_EQUALS:String = ">=";
      
      public const LESS_EQUALS:String = "<=";
      
      public function MotionThresholdSystem()
      {
         super(MotionThresholdNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(param1:MotionThresholdNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:MotionThreshold = param1.motionThreshold;
         var _loc3_:Motion = param1.motion;
         var _loc8_:Motion = param1.motionThreshold.target;
         var _loc5_:String = param1.motionThreshold.axisValue;
         if(_loc8_)
         {
            if(_loc5_)
            {
               _loc4_ = _loc8_[_loc6_.property][_loc5_] + _loc6_.offset;
               _loc7_ = Number(_loc3_[_loc6_.property][_loc5_]);
            }
            else
            {
               _loc4_ = _loc8_[_loc6_.property] + _loc6_.offset;
               _loc7_ = Number(_loc3_[_loc6_.property]);
            }
         }
         else
         {
            _loc4_ = _loc6_.threshold + _loc6_.offset;
            if(_loc5_)
            {
               _loc7_ = Number(_loc3_[_loc6_.property][_loc5_]);
            }
            else
            {
               _loc7_ = Number(_loc3_[_loc6_.property]);
            }
         }
         if(_loc6_.operator == "==")
         {
            trigger(param1,_loc7_ == _loc4_);
         }
         else if(_loc6_.operator == ">")
         {
            trigger(param1,_loc7_ > _loc4_);
         }
         else if(_loc6_.operator == "<")
         {
            trigger(param1,_loc7_ < _loc4_);
         }
         else if(_loc6_.operator == ">=")
         {
            trigger(param1,_loc7_ >= _loc4_);
         }
         else if(_loc6_.operator == "<=")
         {
            trigger(param1,_loc7_ <= _loc4_);
         }
         else if(_loc6_.operator == "<>")
         {
            if(_loc8_)
            {
               if(_loc4_ == 0 && _loc7_ == 0)
               {
                  return;
               }
               trigger(param1,Math.abs(_loc4_ - _loc7_) < _loc6_.offset);
            }
            else
            {
               if(_loc6_.threshold == 0 && _loc7_ == 0)
               {
                  return;
               }
               trigger(param1,Math.abs(_loc6_.threshold - _loc7_) < _loc6_.offset);
            }
         }
      }
      
      private function trigger(param1:MotionThresholdNode, param2:Boolean) : void
      {
         if(!param1.motionThreshold._firstCheck)
         {
            if(param2)
            {
               if(!param1.motionThreshold.isInside)
               {
                  param1.motionThreshold.isInside = true;
                  if(param1.motionThreshold.entered.numListeners > 0)
                  {
                     param1.motionThreshold.entered.dispatch();
                  }
               }
            }
            else if(param1.motionThreshold.isInside)
            {
               param1.motionThreshold.isInside = false;
               if(param1.motionThreshold.exitted.numListeners > 0)
               {
                  param1.motionThreshold.exitted.dispatch();
               }
            }
         }
         else
         {
            param1.motionThreshold._firstCheck = false;
            if(param2)
            {
               param1.motionThreshold.isInside = true;
               if(param1.motionThreshold.entered.numListeners > 0)
               {
                  param1.motionThreshold.entered.dispatch();
               }
            }
            else
            {
               param1.motionThreshold.isInside = false;
               if(param1.motionThreshold.exitted.numListeners > 0)
               {
                  param1.motionThreshold.exitted.dispatch();
               }
            }
         }
      }
   }
}

