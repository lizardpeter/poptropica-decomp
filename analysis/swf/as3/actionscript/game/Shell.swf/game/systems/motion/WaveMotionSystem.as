package game.systems.motion
{
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.nodes.motion.WaveMotionNode;
   import game.systems.GameSystem;
   
   public class WaveMotionSystem extends GameSystem
   {
      
      public function WaveMotionSystem()
      {
         super(WaveMotionNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:WaveMotionNode, param2:Number) : void
      {
         var _loc3_:WaveMotionData = null;
         var _loc7_:uint = 0;
         var _loc6_:Spatial = param1.spatial;
         var _loc4_:WaveMotion = param1.waveMotion;
         var _loc5_:SpatialAddition = param1.spatialAddition;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.data.length)
         {
            _loc3_ = _loc4_.data[_loc7_];
            if(_loc5_ != null)
            {
               _loc5_[_loc3_.property] = Math[_loc3_.type](_loc3_.radians) * _loc3_.magnitude;
            }
            else
            {
               var _loc8_:String = _loc3_.property;
               var _loc9_:Number = _loc6_[_loc8_] + Math[_loc3_.type](_loc3_.radians) * _loc3_.magnitude;
               _loc6_[_loc8_] = _loc9_;
            }
            _loc3_.radians += _loc3_.useTime ? _loc3_.rate * param2 : _loc3_.rate;
            if(_loc4_.subside)
            {
               if(!isNaN(_loc3_.normalValue))
               {
                  if(Math.abs(_loc5_[_loc3_.property] - _loc3_.normalValue) < _loc3_.rate)
                  {
                     _loc4_.subside = false;
                     param1.entity.remove(WaveMotion);
                     (param1.entity.get(SpatialAddition) as SpatialAddition).reset();
                  }
               }
            }
            _loc7_++;
         }
      }
   }
}

