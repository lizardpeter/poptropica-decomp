package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Spatial;
   import game.components.hit.EntityIdList;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.SeeSawNode;
   import game.nodes.motion.MassNode;
   import game.systems.GameSystem;
   
   public class SeeSawSystem extends GameSystem
   {
      
      private var _massList:NodeList;
      
      public function SeeSawSystem()
      {
         super(SeeSawNode,updateNode,addedNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function addedNode(param1:SeeSawNode) : void
      {
         _massList = systemManager.getNodeList(MassNode);
      }
      
      private function updateNode(param1:SeeSawNode, param2:Number) : void
      {
         var _loc3_:MassNode = null;
         var _loc8_:Number = NaN;
         var _loc5_:Spatial = null;
         var _loc7_:EntityIdList = param1.entityIdList;
         var _loc4_:Boolean = false;
         var _loc6_:Number = param1.seeSaw.leftMass;
         var _loc9_:Number = param1.seeSaw.rightMass;
         if(_loc7_ != null)
         {
            _loc3_ = _massList.head;
            while(_loc3_)
            {
               if(_loc7_.entities.indexOf(_loc3_.id.id) != -1)
               {
                  _loc4_ = true;
                  _loc8_ = _loc3_.spatial.x - param1.spatial.x;
                  if(_loc8_ < 0)
                  {
                     _loc8_ *= -1;
                     _loc6_ += _loc3_.mass.mass * (_loc8_ / -param1.edge.rectangle.left);
                  }
                  else
                  {
                     _loc9_ += _loc3_.mass.mass * (_loc8_ / param1.edge.rectangle.right);
                  }
               }
               _loc3_ = _loc3_.next;
            }
         }
         var _loc10_:Number = _loc9_ - _loc6_;
         if(_loc4_)
         {
            if(param1.motion.rotationVelocity < 0)
            {
               if(param1.motion.rotation > param1.seeSaw.leftMaxAngle)
               {
                  param1.motion.rotationAcceleration = _loc10_;
                  param1.seeSaw.maxedLeft = param1.seeSaw.maxedRight = false;
               }
               else
               {
                  if(!param1.seeSaw.maxedLeft)
                  {
                     param1.seeSaw.maxTiltReached.dispatch(param1.entity,false);
                     param1.seeSaw.maxedLeft = true;
                  }
                  param1.motion.rotationAcceleration = 0;
                  param1.motion.rotationVelocity = 0;
                  param1.motion.rotation = param1.seeSaw.leftMaxAngle;
               }
            }
            else if(param1.motion.rotationVelocity > 0)
            {
               if(param1.motion.rotation < param1.seeSaw.rightMaxAngle)
               {
                  param1.motion.rotationAcceleration = _loc10_;
                  param1.seeSaw.maxedLeft = param1.seeSaw.maxedRight = false;
               }
               else
               {
                  if(!param1.seeSaw.maxedRight)
                  {
                     param1.seeSaw.maxTiltReached.dispatch(param1.entity,true);
                     param1.seeSaw.maxedRight = true;
                  }
                  param1.motion.rotationAcceleration = 0;
                  param1.motion.rotationVelocity = 0;
                  param1.motion.rotation = param1.seeSaw.rightMaxAngle;
               }
            }
            else if(param1.motion.rotationVelocity == 0)
            {
               if(_loc10_ < 0 && param1.motion.rotation > param1.seeSaw.leftMaxAngle || _loc10_ > 0 && param1.motion.rotation < param1.seeSaw.rightMaxAngle)
               {
                  param1.motion.rotationAcceleration = _loc10_;
                  param1.seeSaw.maxedLeft = param1.seeSaw.maxedRight = false;
               }
            }
         }
         else if(param1.motion.rotation + _loc10_ * param2 > param1.seeSaw.leftMaxAngle && param1.motion.rotation + _loc10_ * param2 < param1.seeSaw.rightMaxAngle)
         {
            param1.motion.rotationAcceleration = _loc10_;
            param1.seeSaw.maxedLeft = param1.seeSaw.maxedRight = false;
         }
         else if(param1.motion.rotation < param1.seeSaw.leftMaxAngle)
         {
            if(!param1.seeSaw.maxedLeft)
            {
               param1.seeSaw.maxTiltReached.dispatch(param1.entity,false);
               param1.seeSaw.maxedLeft = true;
            }
            param1.motion.rotationAcceleration = 0;
            param1.motion.rotationVelocity = 0;
            param1.motion.rotation = param1.seeSaw.leftMaxAngle;
         }
         else if(param1.motion.rotation > param1.seeSaw.rightMaxAngle)
         {
            if(!param1.seeSaw.maxedRight)
            {
               param1.seeSaw.maxTiltReached.dispatch(param1.entity,true);
               param1.seeSaw.maxedRight = true;
            }
            param1.motion.rotationAcceleration = 0;
            param1.motion.rotationVelocity = 0;
            param1.motion.rotation = param1.seeSaw.rightMaxAngle;
         }
         if(param1.seeSaw.tiltingRight != param1.motion.rotationVelocity > 0 && param1.motion.rotationVelocity != 0)
         {
            param1.seeSaw.tiltingRight = param1.motion.rotationVelocity > 0;
            param1.seeSaw.changedDirections.dispatch(param1.entity,param1.seeSaw.tiltingRight);
         }
         if(param1.seeSaw.follow != null)
         {
            _loc5_ = param1.seeSaw.follow.get(Spatial);
            _loc5_.rotation = param1.spatial.rotation;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(MassNode);
         _massList = null;
      }
   }
}

