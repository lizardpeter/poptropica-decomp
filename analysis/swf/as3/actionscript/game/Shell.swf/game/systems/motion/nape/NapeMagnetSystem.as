package game.systems.motion.nape
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Spatial;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.nape.NapeMagnetNode;
   import game.nodes.motion.nape.NapeMagneticNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import nape.geom.Vec2;
   
   public class NapeMagnetSystem extends GameSystem
   {
      
      private var _magneticNodes:NodeList;
      
      public function NapeMagnetSystem()
      {
         super(NapeMagnetNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _magneticNodes = param1.getNodeList(NapeMagneticNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         super.removeFromEngine(param1);
         _magneticNodes = null;
         param1.releaseNodeList(NapeMagneticNode);
      }
      
      private function updateNode(param1:NapeMagnetNode, param2:Number) : void
      {
         var _loc14_:Spatial = null;
         var _loc4_:Number = NaN;
         var _loc6_:NapeMagneticNode = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc13_:Vec2 = null;
         var _loc16_:Spatial = param1.spatial;
         _loc6_ = _magneticNodes.head;
         while(_loc6_)
         {
            _loc14_ = _loc6_.spatial;
            _loc7_ = _loc16_.x - _loc14_.x;
            _loc8_ = _loc16_.y - _loc14_.y;
            _loc4_ = GeomUtils.distFromDelta(_loc7_,_loc8_);
            if(param1.magnet.active && param1.magnet.field > _loc4_)
            {
               _loc15_ = (param1.magnet.field - _loc4_) / param1.magnet.field;
               _loc17_ = 1;
               if(param1.magnet.polarity != _loc6_.magnetic.polarity)
               {
                  _loc17_ = -1;
               }
               _loc9_ = param1.magnet.force * _loc15_ * _loc17_;
               _loc12_ = Math.atan2(_loc8_,_loc7_);
               _loc3_ = Math.cos(_loc12_);
               _loc5_ = Math.sin(_loc12_);
               _loc10_ = _loc3_ * _loc9_;
               _loc11_ = _loc5_ * _loc9_;
               if(_loc6_.napeMotion == null)
               {
                  _loc6_.motion.acceleration.x = _loc10_ * param2;
                  _loc6_.motion.acceleration.y = _loc11_ * param2;
               }
               else
               {
                  _loc13_ = Vec2.weak(_loc10_,_loc11_);
                  _loc6_.napeMotion.body.applyImpulse(_loc13_.muleq(param2),null,true);
               }
            }
            _loc6_ = _loc6_.next;
         }
      }
   }
}

