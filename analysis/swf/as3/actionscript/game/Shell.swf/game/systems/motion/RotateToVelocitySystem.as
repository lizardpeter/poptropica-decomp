package game.systems.motion
{
   import game.nodes.motion.RotateToVelocityNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.TweenUtils;
   
   public class RotateToVelocitySystem extends GameSystem
   {
      
      public function RotateToVelocitySystem()
      {
         super(RotateToVelocityNode,updateNode,addNode);
         this._defaultPriority = 114;
      }
      
      private function addNode(param1:RotateToVelocityNode) : void
      {
         if(param1.rotate.mirrorHorizontal)
         {
            if(param1.spatial.rotation > 90 || param1.spatial.rotation < -90)
            {
               if(param1.rotate.originY)
               {
                  param1.spatial.scaleY = -param1.rotate.originY;
               }
            }
            else if(param1.rotate.originY)
            {
               param1.spatial.scaleY = param1.rotate.originY;
            }
         }
      }
      
      public function updateNode(param1:RotateToVelocityNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.rotate.mirrorHorizontal)
         {
            if(param1.spatial.rotation > 90 || param1.spatial.rotation < -90)
            {
               if(param1.rotate.originY)
               {
                  param1.spatial.scaleY = -param1.rotate.originY;
               }
            }
            else if(param1.rotate.originY)
            {
               param1.spatial.scaleY = param1.rotate.originY;
            }
         }
         if(!param1.rotate.pause)
         {
            _loc4_ = Math.atan2(param1.motion.velocity.y,param1.motion.velocity.x);
            _loc4_ = GeomUtils.radianToDegree(_loc4_) + param1.rotate.offset;
            _loc4_ = this.toRotation(_loc4_);
            if(param1.rotate.rotateEase > 0)
            {
               TweenUtils.globalTo(param1.entity.group,param1.spatial,param1.rotate.rotateEase,{"rotation":_loc4_});
            }
            else
            {
               param1.spatial.rotation = _loc4_;
            }
            if(param1.rotate.limitRotation)
            {
               _loc3_ = -this.toRotation(param1.spatial.rotation - param1.rotate.angle);
               if(Math.abs(_loc3_) > param1.rotate.range)
               {
                  if(_loc3_ > param1.rotate.range)
                  {
                     param1.spatial.rotation = param1.rotate.angle - param1.rotate.range;
                  }
                  else if(_loc3_ < -param1.rotate.range)
                  {
                     param1.spatial.rotation = param1.rotate.angle + param1.rotate.range;
                  }
               }
            }
         }
      }
      
      private function toRotation(param1:Number) : Number
      {
         if(Math.abs(param1) > 180)
         {
            if(param1 > 180)
            {
               while(param1 > 180)
               {
                  param1 -= 360;
               }
            }
            else if(param1 < -180)
            {
               while(param1 < -180)
               {
                  param1 += 360;
               }
            }
         }
         return param1;
      }
   }
}

