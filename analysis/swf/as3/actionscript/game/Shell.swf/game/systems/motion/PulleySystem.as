package game.systems.motion
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.hit.EntityIdList;
   import game.components.motion.Mass;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.MassNode;
   import game.nodes.motion.PulleyObjectNode;
   import game.nodes.motion.PulleyRopeNode;
   import game.systems.GameSystem;
   
   public class PulleySystem extends GameSystem
   {
      
      private var _massList:NodeList;
      
      private var _ropeList:NodeList;
      
      public function PulleySystem()
      {
         super(PulleyObjectNode,updateNode,addedNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 6;
      }
      
      private function addedNode(param1:PulleyObjectNode) : void
      {
         var _loc2_:PulleyRopeNode = null;
         _massList = systemManager.getNodeList(MassNode);
         _ropeList = systemManager.getNodeList(PulleyRopeNode);
         _loc2_ = this._ropeList.head;
         while(_loc2_)
         {
            _loc2_.spatial.scaleX = _loc2_.spatial.scaleY = 1;
            _loc2_.pulleyRope.originalHeight = _loc2_.spatial.height;
            _loc2_ = _loc2_.next;
         }
      }
      
      private function updateNode(param1:PulleyObjectNode, param2:Number) : void
      {
         var _loc3_:MassNode = null;
         var _loc6_:String = null;
         var _loc5_:PulleyRopeNode = null;
         var _loc7_:EntityIdList = param1.entityIdList;
         if(_loc7_ != null)
         {
            _loc3_ = this._massList.head;
            while(_loc3_)
            {
               _loc6_ = _loc3_.id.id;
               if(_loc7_.entities.indexOf(_loc6_) != -1)
               {
                  if(param1.pulleyObject.currentCollisions.indexOf(_loc6_) == -1)
                  {
                     param1.mass.mass += _loc3_.mass.mass;
                     param1.pulleyObject.currentCollisions.push(_loc6_);
                  }
               }
               else if(param1.pulleyObject.currentCollisions.indexOf(_loc6_) != -1)
               {
                  param1.mass.mass -= _loc3_.mass.mass;
                  param1.pulleyObject.currentCollisions.splice(param1.pulleyObject.currentCollisions.indexOf(_loc6_),1);
               }
               _loc3_ = _loc3_.next;
            }
         }
         var _loc4_:Number = Number(param1.pulleyObject.opposite.get(Mass).mass);
         if(param1.mass.mass > _loc4_)
         {
            if(param1.pulleyObject.maxY > param1.spatial.y)
            {
               param1.motion.velocity.y = param1.mass.mass - _loc4_;
               param1.pulleyConnector.currentSpeed = param1.motion.velocity.y;
            }
            else
            {
               param1.spatial.y = param1.pulleyObject.maxY;
               param1.pulleyConnector.currentSpeed = 0;
               param1.motion.velocity.y = 0;
            }
         }
         else if(param1.mass.mass == _loc4_)
         {
            param1.pulleyConnector.currentSpeed = 0;
            param1.motion.velocity.y = 0;
         }
         else
         {
            param1.motion.velocity.y = -param1.pulleyConnector.currentSpeed;
         }
         if(param1.motion.velocity.y != 0 && !param1.pulleyObject.moving)
         {
            param1.pulleyObject.moving = true;
            param1.pulleyObject.startMoving.dispatch(param1.entity);
         }
         else if(param1.motion.velocity.y == 0 && param1.pulleyObject.moving)
         {
            param1.pulleyObject.moving = false;
            param1.pulleyObject.stopMoving.dispatch(param1.entity);
         }
         if(param1.pulleyObject.wheel != null)
         {
            param1.pulleyObject.wheel.rotation += param1.motion.velocity.y * param1.pulleyObject.wheelSpeedMultiplier;
         }
         _loc5_ = this._ropeList.head;
         while(_loc5_)
         {
            if(_loc5_.pulleyRope.lastEndY != _loc5_.pulleyRope.endSpatial.y)
            {
               _loc5_.spatial.scaleY = 1 + (_loc5_.pulleyRope.endSpatial.y - (_loc5_.pulleyRope.originalHeight + _loc5_.spatial.y)) / _loc5_.pulleyRope.originalHeight;
               _loc5_.spatial.x = _loc5_.pulleyRope.startSpatial.x;
               _loc5_.spatial.y = _loc5_.pulleyRope.startSpatial.y;
               _loc5_.pulleyRope.lastEndY = _loc5_.pulleyRope.endSpatial.y;
            }
            _loc5_ = _loc5_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(MassNode);
         param1.releaseNodeList(PulleyRopeNode);
         this._massList = null;
         this._ropeList = null;
         super.removeFromEngine(param1);
      }
   }
}

