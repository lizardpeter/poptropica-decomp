package game.systems.smartFox
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.smartFox.SFAnt;
   import game.nodes.smartFox.SFAntNode;
   import game.scene.template.SFAntGroup;
   
   public class SFAntSystem extends ListIteratingSystem
   {
      
      public static var TRANSMIT_RATE:Number = 0.1;
      
      private var _smartFox:SmartFox;
      
      private var _group:SFAntGroup;
      
      private var _currentTimeBlock:Number = 0;
      
      private var _moveTime_SEND:Number = 0;
      
      private var _lastMoveToTarget:Boolean = false;
      
      public function SFAntSystem(param1:SmartFox, param2:SFAntGroup)
      {
         _smartFox = param1;
         _group = param2;
         super(SFAntNode,updateNode);
      }
      
      private function updateNode(param1:SFAntNode, param2:Number) : void
      {
         var _loc12_:ISFSObject = null;
         var _loc11_:ISFSObject = null;
         var _loc3_:ISFSObject = null;
         var _loc14_:* = null;
         var _loc4_:* = null;
         var _loc10_:MotionTarget = null;
         var _loc5_:ISFSObject = null;
         var _loc13_:Spatial = null;
         var _loc7_:Spatial = null;
         var _loc9_:Motion = null;
         var _loc6_:Motion = null;
         var _loc8_:MotionControl = param1.entity.get(MotionControl);
         if(_loc8_.moveToTarget)
         {
            _moveTime_SEND += param2;
         }
         _currentTimeBlock += param2;
         if(_currentTimeBlock >= TRANSMIT_RATE)
         {
            _currentTimeBlock = 0;
            _lastMoveToTarget = param1.motionControl.moveToTarget;
            _loc5_ = new SFSObject();
            if(newUpdate(param1.entity))
            {
               _loc13_ = param1.entity.get(Spatial);
               _loc12_ = new SFSObject();
               _loc12_.putFloat("x",_loc13_.x);
               _loc12_.putFloat("y",_loc13_.y);
               _loc7_ = new Spatial(_loc13_.x,_loc13_.y);
               SFAnt(param1.entity.get(SFAnt)).last_sent_spatial = _loc7_;
               _loc9_ = param1.entity.get(Motion);
               _loc11_ = new SFSObject();
               _loc11_.putFloat("x",_loc9_.velocity.x);
               _loc11_.putFloat("y",_loc9_.velocity.y);
               _loc11_.putFloat("a",_loc9_.acceleration.x);
               _loc11_.putFloat("b",_loc9_.acceleration.y);
               _loc6_ = new Motion();
               _loc6_.velocity.x = _loc9_.velocity.x;
               _loc6_.velocity.y = _loc9_.velocity.y;
               _loc6_.acceleration.x = _loc9_.acceleration.x;
               _loc6_.acceleration.y = _loc9_.acceleration.y;
               SFAnt(param1.entity.get(SFAnt)).last_sent_motion = _loc6_;
               _loc10_ = param1.entity.get(MotionTarget);
               _loc3_ = new SFSObject();
               _loc3_.putFloat("x",_loc10_.targetX);
               _loc3_.putFloat("y",_loc10_.targetY);
               _loc3_.putBool("m",_loc8_.moveToTarget);
               _loc3_.putFloat("t",_moveTime_SEND);
               _loc5_.putSFSObject("s",_loc12_);
               _loc5_.putSFSObject("m",_loc11_);
               if(_loc3_)
               {
                  _loc5_.putSFSObject("g",_loc3_);
               }
            }
            _smartFox.send(new ExtensionRequest("U",_group.stampObj(_loc5_),_smartFox.lastJoinedRoom));
            _moveTime_SEND = 0;
         }
      }
      
      private function newUpdate(param1:Entity) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Spatial = param1.get(Spatial);
         var _loc5_:Motion = param1.get(Motion);
         var _loc6_:Spatial = SFAnt(param1.get(SFAnt)).last_sent_spatial;
         var _loc4_:Motion = SFAnt(param1.get(SFAnt)).last_sent_motion;
         if(_loc6_ && _loc4_)
         {
            if(_loc3_.x != _loc6_.x || _loc3_.y != _loc6_.y)
            {
               _loc2_ = true;
            }
            if(_loc5_.velocity.x != _loc4_.velocity.x || _loc5_.velocity.y != _loc4_.velocity.y)
            {
               _loc2_ = true;
            }
            if(_loc5_.acceleration.x != _loc4_.acceleration.x || _loc5_.acceleration.y != _loc4_.acceleration.y)
            {
               _loc2_ = true;
            }
         }
         else
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
   }
}

