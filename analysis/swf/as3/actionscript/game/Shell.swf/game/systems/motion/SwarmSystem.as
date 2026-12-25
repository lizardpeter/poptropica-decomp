package game.systems.motion
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Spatial;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.motion.Swarmer;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.SwarmNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   
   public class SwarmSystem extends GameSystem
   {
      
      public static const DEGRAD:Number = 0.017453292519943295;
      
      public static const RADDEG:Number = 57.29577951308232;
      
      public static const TOOCLOSE:Number = 10000;
      
      public function SwarmSystem()
      {
         super(SwarmNode,updateNode);
         if(PerformanceUtils.qualityLevel > 50)
         {
            super.fixedTimestep = FixedTimestep.MOTION_TIME;
         }
         else
         {
            super.fixedTimestep = 0.1;
         }
      }
      
      private function updateNode(param1:SwarmNode, param2:Number) : void
      {
         var _loc9_:Point = null;
         var _loc8_:Swarmer = param1.swarmer;
         var _loc7_:Point = new Point();
         var _loc4_:Point = separation(param1,nodeList);
         var _loc5_:Point = alignment(nodeList);
         var _loc6_:Point = cohesion(param1,nodeList);
         _loc7_ = _loc7_.add(multiply(wander(param1),_loc8_.wanderWeight));
         _loc7_ = _loc7_.add(multiply(_loc5_,_loc8_.alignWeight));
         _loc7_ = _loc7_.add(multiply(_loc4_,_loc8_.separationWeight));
         _loc7_ = _loc7_.add(multiply(_loc6_,_loc8_.cohesionWeight));
         _loc7_ = _loc7_.add(multiply(tether(param1,group.shellApi.currentScene.sceneData.bounds),_loc8_.tetherWeight));
         if(_loc8_.obstacles != null)
         {
            for each(var _loc10_:Entity in _loc8_.obstacles)
            {
               _loc9_ = avoid(param1,_loc10_.get(Spatial),150);
               if(_loc9_ != null)
               {
                  _loc7_ = _loc9_;
               }
            }
         }
         else if(_loc8_.followTarget != null)
         {
            _loc7_ = _loc7_.add(multiply(seek(param1,new Point(_loc8_.followTarget.target.x,_loc8_.followTarget.target.y)),_loc8_.followWeight));
         }
         var _loc3_:Number = _loc7_.length;
         if(_loc7_.length > param1.motion.maxVelocity.x)
         {
            _loc7_.x /= _loc3_;
            _loc7_.y /= _loc3_;
            _loc7_ = multiply(_loc7_,param1.motion.maxVelocity.x);
         }
         param1.motion.acceleration = _loc7_;
         param1.spatial.rotation = Math.atan2(-param1.motion.velocity.y,-param1.motion.velocity.x) * 57.29577951308232;
      }
      
      private function alignment(param1:NodeList) : Point
      {
         var _loc2_:SwarmNode = null;
         var _loc3_:Point = new Point();
         var _loc4_:int = 0;
         _loc2_ = param1.head;
         while(_loc2_)
         {
            _loc3_.x += _loc2_.motion.velocity.x;
            _loc3_.y += _loc2_.motion.velocity.y;
            _loc4_++;
            _loc2_ = _loc2_.next;
         }
         if(_loc4_ == 0)
         {
            return _loc3_;
         }
         _loc3_.x /= _loc4_;
         _loc3_.y /= _loc4_;
         return _loc3_;
      }
      
      private function separation(param1:SwarmNode, param2:NodeList) : Point
      {
         var _loc3_:SwarmNode = null;
         var _loc5_:Number = NaN;
         var _loc4_:Point = new Point();
         var _loc6_:Number = 10000000;
         _loc3_ = param2.head;
         while(_loc3_)
         {
            if(param1 != _loc3_)
            {
               _loc5_ = GeomUtils.distSquared(param1.spatial.x,param1.spatial.y,_loc3_.spatial.x,_loc3_.spatial.y);
               if(_loc5_ < 10000 && _loc5_ < _loc6_)
               {
                  _loc4_ = flee(param1,new Point(_loc3_.spatial.x,_loc3_.spatial.y));
                  _loc6_ = _loc5_;
               }
            }
            _loc3_ = _loc3_.next;
         }
         return _loc4_;
      }
      
      private function cohesion(param1:SwarmNode, param2:NodeList) : Point
      {
         var _loc3_:SwarmNode = null;
         var _loc4_:Point = new Point();
         var _loc5_:int = 0;
         _loc3_ = param2.head;
         while(_loc3_)
         {
            _loc4_.x += _loc3_.spatial.x;
            _loc4_.y += _loc3_.spatial.y;
            _loc5_++;
            _loc3_ = _loc3_.next;
         }
         if(_loc5_ == 0)
         {
            return _loc4_;
         }
         _loc4_.x /= _loc5_;
         _loc4_.y /= _loc5_;
         return seek(param1,_loc4_);
      }
      
      private function wander(param1:SwarmNode) : Point
      {
         var _loc6_:Swarmer = param1.swarmer;
         _loc6_.wanderAngle = _loc6_.wanderAngle + (Math.random() * _loc6_.wanderMax * 2 - _loc6_.wanderMax);
         if(_loc6_.wanderAngle > 360)
         {
            _loc6_.wanderAngle = 0;
         }
         if(_loc6_.wanderAngle < -360)
         {
            _loc6_.wanderAngle = 0;
         }
         var _loc7_:Point = new Point();
         _loc7_.x = param1.spatial.x + param1.motion.velocity.x * _loc6_.wanderDist;
         _loc7_.y = param1.spatial.y + param1.motion.velocity.y * _loc6_.wanderDist;
         var _loc2_:Point = new Point();
         _loc2_.x = param1.motion.velocity.x * _loc6_.wanderRadius;
         _loc2_.y = param1.motion.velocity.y * _loc6_.wanderRadius;
         var _loc3_:Number = _loc6_.wanderAngle * 0.017453292519943295;
         var _loc4_:Number = Math.cos(_loc3_);
         var _loc5_:Number = Math.sin(_loc3_);
         _loc2_.x = _loc2_.x * _loc4_ - _loc2_.y * _loc5_;
         _loc2_.y = _loc2_.y * _loc4_ - _loc2_.x * _loc5_;
         _loc7_ = _loc7_.add(_loc2_);
         return seek(param1,_loc7_);
      }
      
      private function avoid(param1:SwarmNode, param2:Spatial, param3:Number) : Point
      {
         var _loc4_:Point = new Point();
         var _loc10_:Point = new Point(param2.x,param2.y);
         var _loc5_:Number = Math.sqrt(param2.width * param2.width + param2.height * param2.height);
         var _loc7_:Point = _loc10_.subtract(new Point(param1.spatial.x,param1.spatial.y));
         if(_loc7_.length - _loc5_ > param3)
         {
            return null;
         }
         var _loc8_:Point = new Point(-param1.motion.velocity.y,param1.motion.velocity.x);
         var _loc6_:Number = dot(_loc7_,_loc8_);
         var _loc9_:Number = Math.sqrt(param1.spatial.width * param1.spatial.width + param1.spatial.height * param1.spatial.height);
         if(_loc5_ + _loc9_ < _loc6_)
         {
            return null;
         }
         if(_loc6_ < 0)
         {
            _loc4_.x = _loc8_.x * param1.motion.maxVelocity.x;
            _loc4_.y = _loc8_.y * param1.motion.maxVelocity.y;
         }
         else
         {
            _loc4_.x = _loc8_.x * -param1.motion.maxVelocity.x;
            _loc4_.y = _loc8_.y * -param1.motion.maxVelocity.y;
         }
         return _loc4_.subtract(param1.motion.velocity);
      }
      
      private function tether(param1:SwarmNode, param2:Rectangle) : Point
      {
         var _loc3_:Point = new Point(param2.width / 2,param2.height / 2);
         if(param1.spatial.x < param2.left + param1.swarmer.tether || param1.spatial.x > param2.right - param1.swarmer.tether || param1.spatial.y < param2.top + param1.swarmer.tether || param1.spatial.y > param2.bottom - param1.swarmer.tether)
         {
            return seek(param1,_loc3_);
         }
         return new Point();
      }
      
      private function flee(param1:SwarmNode, param2:Point) : Point
      {
         var _loc3_:Point = new Point(param1.spatial.x - param2.x,param1.spatial.y - param2.y);
         _loc3_.normalize(1);
         _loc3_.x *= param1.motion.maxVelocity.x;
         _loc3_.y *= param1.motion.maxVelocity.y;
         return _loc3_.subtract(param1.motion.velocity);
      }
      
      private function seek(param1:SwarmNode, param2:Point) : Point
      {
         var _loc3_:Point = new Point(param2.x - param1.spatial.x,param2.y - param1.spatial.y);
         _loc3_.normalize(1);
         _loc3_.x *= param1.motion.maxVelocity.x;
         _loc3_.y *= param1.motion.maxVelocity.y;
         return _loc3_.subtract(param1.motion.velocity);
      }
      
      private function multiply(param1:Point, param2:Number) : Point
      {
         return new Point(param1.x * param2,param1.y * param2);
      }
      
      private function dot(param1:Point, param2:Point) : Number
      {
         return param1.x * param2.x + param1.y * param2.y;
      }
   }
}

