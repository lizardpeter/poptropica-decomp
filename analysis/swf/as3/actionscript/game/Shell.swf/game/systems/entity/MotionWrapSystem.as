package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.MotionMaster;
   import game.components.entity.Sleep;
   import game.components.motion.LoopingSegment;
   import game.components.motion.MotionWrap;
   import game.components.motion.SegmentPattern;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.MotionWrapNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class MotionWrapSystem extends GameSystem
   {
      
      private var _camera:Camera;
      
      private var _head:MotionWrapNode;
      
      private var _motionMaster:MotionMaster;
      
      public var finalTile:Signal;
      
      public function MotionWrapSystem()
      {
         super(MotionWrapNode,updateNode,nodeAdded);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 7;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _camera = group.shellApi.camera.camera;
         _head = param1.getNodeList(MotionWrapNode).head as MotionWrapNode;
         var _loc2_:Entity = group.shellApi.player;
         _motionMaster = _loc2_.get(MotionMaster);
         finalTile = new Signal();
         super.addToEngine(param1);
      }
      
      private function nodeAdded(param1:MotionWrapNode) : void
      {
         param1.motionWrap.createMotion(param1);
      }
      
      private function updateNode(param1:MotionWrapNode, param2:Number) : void
      {
         var _loc7_:LoopingSegment = null;
         var _loc8_:SegmentPattern = null;
         var _loc4_:uint = 0;
         var _loc9_:MotionWrap = param1.motionWrap;
         var _loc5_:Motion = param1.motion;
         var _loc3_:Sleep = param1.sleep;
         var _loc10_:Spatial = param1.spatial;
         var _loc6_:Number = 0;
         if(_loc9_.axis == "x")
         {
            if(_loc5_.velocity.x != _motionMaster.velocity.x)
            {
               _loc5_.velocity.x = _motionMaster.velocity.x * _loc9_.motionRate;
            }
         }
         else if(_loc5_.velocity.y != _motionMaster.velocity.y)
         {
            _loc5_.velocity.y = _motionMaster.velocity.y * _loc9_.motionRate;
         }
         if(_loc9_.reposition)
         {
            if(_loc9_.axis == "x")
            {
               if(_loc5_.velocity.x < 0)
               {
                  if(_loc9_.previousMotion)
                  {
                     _loc10_.x = _loc9_.previousMotion.x + _loc9_.previousSpatial.width + 0.25 * _loc9_.previousMotion.acceleration.x;
                     _loc10_.y = _loc9_.previousSpatial.y;
                  }
               }
               else
               {
                  trace("trying to use a +x on reposition");
               }
            }
            else if(_loc5_.velocity.y < 0)
            {
               trace("negative y reposition");
            }
            else
            {
               if(_loc9_.previousMotion)
               {
                  _loc10_.x = _loc9_.previousSpatial.x;
                  _loc10_.y = _loc9_.previousMotion.y - _loc10_.height + _loc9_.previousMotion.acceleration.y;
               }
               trace("positive y reposition");
            }
            if(param1.loopingSegment)
            {
               _loc7_ = param1.loopingSegment;
               if(_loc7_.patternNumber < _loc7_.obstaclePattern.length)
               {
                  _loc8_ = _loc7_.staticHitPattern;
                  _loc4_ = 0;
                  while(_loc4_ < _loc8_.obstacleSpatials.length)
                  {
                     if(_loc8_.obstacleDisplays.length > _loc4_)
                     {
                        if(_loc8_.obstacleDisplays[_loc4_].alpha == 0)
                        {
                           _loc8_.obstacleDisplays[_loc4_].alpha = 1;
                        }
                     }
                     if(_loc9_.axis == "x")
                     {
                        if(_loc5_.velocity.x < 0)
                        {
                           _loc8_.obstacleSpatials[_loc4_].x = _loc10_.x + _loc8_.obstaclePlacements[_loc4_].x;
                           _loc8_.obstacleSpatials[_loc4_].y = _loc10_.y + _loc8_.obstaclePlacements[_loc4_].y;
                        }
                     }
                     _loc4_++;
                  }
               }
            }
            _loc9_.reposition = false;
         }
         else
         {
            if(_loc9_.isLast)
            {
               checkPosition(param1);
            }
            if(_loc9_.axis == "x")
            {
               _loc6_ = _camera.areaWidth + _camera.viewportWidth * 0.5 + _camera.layerOffsetX;
               if(_loc5_.velocity.x > 0 && _motionMaster.direction == "+")
               {
                  if(_loc10_.x > _loc6_ + _loc10_.width)
                  {
                     setSleep(param1);
                  }
               }
               else if(_loc5_.velocity.x < 0 && _motionMaster.direction == "-")
               {
                  if(_loc10_.x < -(_loc6_ + _loc10_.width))
                  {
                     setSleep(param1);
                  }
               }
            }
            else
            {
               _loc6_ = 1.5 * _camera.viewportHeight + _camera.layerOffsetY;
               if(_loc5_.velocity.y > 0)
               {
                  if(_loc10_.y > _loc6_ + _loc10_.height)
                  {
                     setSleep(param1);
                  }
               }
               else if(_loc10_.y < -(_loc6_ + _loc10_.height))
               {
                  setSleep(param1);
               }
            }
         }
      }
      
      private function checkPosition(param1:MotionWrapNode) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc10_:* = null;
         var _loc6_:* = null;
         var _loc12_:* = null;
         var _loc11_:* = null;
         var _loc7_:* = null;
         var _loc9_:Spatial = param1.spatial;
         var _loc5_:Motion = param1.motion;
         var _loc8_:Number = 40;
         if(param1.motionWrap.axis == "x")
         {
            _loc3_ = _camera.areaWidth + _loc8_;
            _loc4_ = _loc9_.width;
            _loc2_ = _loc5_.x + _loc5_.acceleration.x;
            if(_loc5_.velocity.x > 0 && _motionMaster.direction == "+")
            {
               _loc3_ = -_loc8_;
               if(_loc2_ > _loc3_)
               {
                  wakeNextWrap(param1,_loc3_);
               }
            }
            else if(_loc5_.velocity.x < 0 && _motionMaster.direction == "-")
            {
               if(_loc2_ + _loc4_ < _loc3_)
               {
                  wakeNextWrap(param1,_loc3_);
               }
            }
         }
         else
         {
            _loc3_ = _camera.areaHeight + _loc8_;
            _loc4_ = _loc9_.height;
            _loc2_ = _loc5_.y + _loc5_.acceleration.y;
            if(_loc5_.velocity.y > 0 && _motionMaster.direction == "+")
            {
               _loc3_ = -_loc8_;
               if(_loc2_ > _loc3_)
               {
                  wakeNextWrap(param1,_loc3_);
               }
            }
            else if(_loc2_ + _loc4_ < _loc3_)
            {
               wakeNextWrap(param1,_loc3_);
            }
         }
      }
      
      private function wakeNextWrap(param1:MotionWrapNode, param2:Number = NaN) : void
      {
         var _loc12_:MotionWrapNode = null;
         var _loc16_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:LoopingSegment = null;
         var _loc14_:uint = 0;
         var _loc15_:LoopingSegment = null;
         var _loc18_:Spatial = null;
         var _loc9_:Motion = null;
         var _loc10_:MotionWrap = null;
         var _loc4_:Sleep = null;
         var _loc7_:SegmentPattern = null;
         var _loc11_:uint = 0;
         var _loc13_:Array = [];
         var _loc17_:Spatial = param1.spatial;
         var _loc8_:MotionWrap = param1.motionWrap;
         var _loc3_:Motion = param1.motion;
         if(!param1.loopingSegment)
         {
            _loc12_ = _head;
            do
            {
               if(_loc12_.motionWrap.subGroup == _loc8_.subGroup && !_loc12_.motionWrap.active)
               {
                  _loc13_.push(_loc12_);
               }
            }
            while(_loc12_ = _loc12_.next, _loc12_);
            if(_loc13_.length > 0)
            {
               _loc12_ = _loc13_[Math.round(Math.random() * (_loc13_.length - 1))];
               if(_loc8_.align)
               {
                  if(_loc8_.axis == "x")
                  {
                     _loc16_ = _loc17_.width;
                     _loc12_.spatial.x = _loc3_.x + _loc16_;
                     _loc12_.spatial.y = _loc3_.y;
                     _loc12_.motion.velocity.x = _motionMaster.velocity.x * _loc12_.motionWrap.motionRate;
                  }
                  else
                  {
                     _loc16_ = _loc17_.height;
                     if(_loc3_.velocity.y > 0)
                     {
                        _loc16_ *= -1;
                     }
                     _loc12_.spatial.y = _loc3_.y + _loc16_;
                     _loc12_.spatial.x = _loc3_.x;
                     _loc12_.motion.velocity.y = _motionMaster.velocity.y * _loc12_.motionWrap.motionRate;
                  }
                  _loc12_.motionWrap.reposition = true;
                  _loc12_.motionWrap.previousMotion = _loc3_;
                  _loc12_.motionWrap.previousSpatial = _loc17_;
               }
               else if(_loc8_.axis == "x")
               {
                  if(_loc3_.velocity.x < 0)
                  {
                     _loc12_.spatial.x = param2 + _loc12_.spatial.width;
                     _loc12_.spatial.y = Math.random() * _camera.areaHeight - _camera.areaHeight * 0.5;
                  }
                  else
                  {
                     _loc12_.spatial.x = param2 - _loc12_.spatial.width;
                     _loc12_.spatial.y = Math.random() * _camera.areaHeight - _camera.areaHeight * 0.5;
                  }
               }
               else if(_loc3_.velocity.y < 0)
               {
                  _loc12_.spatial.y = param2 - _loc12_.spatial.height;
               }
               else
               {
                  _loc5_ = _camera.viewportHeight + _camera.viewportHeight * 0.5 + _camera.layerOffsetY;
                  _loc12_.spatial.y = param2 - _loc12_.spatial.height - _loc5_;
               }
               _loc8_.isLast = false;
               _loc12_.motionWrap.isLast = true;
               _loc12_.motionWrap.active = true;
               _loc12_.sleep.sleeping = false;
            }
         }
         else
         {
            _loc6_ = param1.loopingSegment;
            if(_loc6_.patternNumber < _loc6_.nextSegment.length)
            {
               _loc14_ = _loc6_.nextSegment[_loc6_.patternNumber].patternNumber;
               if(_loc14_ < _loc6_.nextSegment[_loc6_.patternNumber].obstaclePattern.length)
               {
                  _loc15_ = _loc6_.nextSegment[_loc6_.patternNumber];
                  _loc18_ = _loc6_.nextSpatial[_loc6_.patternNumber];
                  _loc9_ = _loc6_.nextMotion[_loc6_.patternNumber];
                  _loc10_ = _loc6_.nextWrap[_loc6_.patternNumber];
                  if(_loc8_.axis == "x")
                  {
                     if(_loc8_.velocity.x < 0)
                     {
                        _loc18_.x = param1.motion.x + param1.spatial.width;
                     }
                     else
                     {
                        _loc18_.x = param1.motion.x - _loc18_.width;
                     }
                     _loc18_.y = 0;
                     _loc9_.velocity.x = _motionMaster.velocity.x * _loc10_.motionRate;
                  }
                  else
                  {
                     if(_loc8_.velocity.y < 0)
                     {
                        _loc18_.y = param1.motion.y + param1.spatial.height;
                     }
                     else
                     {
                        _loc18_.y = param1.motion.y - _loc18_.height;
                     }
                     _loc18_.x = 0;
                     _loc9_.velocity.y = _motionMaster.velocity.y * _loc10_.motionRate;
                  }
                  _loc4_ = _loc6_.nextSleep[_loc6_.patternNumber];
                  _loc4_.sleeping = false;
                  _loc7_ = _loc15_.obstaclePattern[_loc14_];
                  _loc11_ = 0;
                  while(_loc11_ < _loc7_.obstacleSpatials.length)
                  {
                     if(_loc7_.obstacleDisplays.length > _loc11_)
                     {
                        if(_loc7_.obstacleDisplays[_loc11_].alpha == 0)
                        {
                           _loc7_.obstacleDisplays[_loc11_].alpha = 1;
                        }
                     }
                     if(_loc8_.axis == "x")
                     {
                        if(_loc3_.velocity.x < 0)
                        {
                           _loc7_.obstacleSpatials[_loc11_].x = param1.motion.x + param1.spatial.width + _loc7_.obstaclePlacements[_loc11_].x;
                           _loc7_.obstacleSpatials[_loc11_].y = param1.motion.y + _loc7_.obstaclePlacements[_loc11_].y;
                           _loc7_.obstacleSleeps[_loc11_].sleeping = false;
                        }
                        else
                        {
                           trace("reposition static segment obstacles on +x");
                        }
                     }
                     else if(_loc3_.velocity.y < 0)
                     {
                        trace("reposition static segment obstacles on -y");
                     }
                     else
                     {
                        _loc7_.obstacleSpatials[_loc11_].x = param1.motion.x + _loc7_.obstaclePlacements[_loc11_].x;
                        _loc7_.obstacleSpatials[_loc11_].y = param1.motion.y - param1.spatial.height + _loc7_.obstaclePlacements[_loc11_].y;
                        _loc7_.obstacleSleeps[_loc11_].sleeping = false;
                     }
                     _loc11_++;
                  }
                  _loc7_ = _loc15_.staticHitPattern;
                  _loc11_ = 0;
                  while(_loc11_ < _loc7_.obstacleSpatials.length)
                  {
                     if(_loc7_.obstacleDisplays.length > _loc11_)
                     {
                        if(_loc7_.obstacleDisplays[_loc11_].alpha == 0)
                        {
                           _loc7_.obstacleDisplays[_loc11_].alpha = 1;
                        }
                     }
                     if(_loc8_.axis == "x")
                     {
                        if(_loc3_.velocity.x < 0)
                        {
                           _loc7_.obstacleSpatials[_loc11_].x = param1.motion.x + param1.spatial.width + _loc7_.obstaclePlacements[_loc11_].x;
                           _loc7_.obstacleSpatials[_loc11_].y = param1.motion.y + _loc7_.obstaclePlacements[_loc11_].y;
                           _loc7_.obstacleSleeps[_loc11_].sleeping = false;
                        }
                        else
                        {
                           trace("reposition dynamic segment obstacles on +x");
                        }
                     }
                     _loc11_++;
                  }
                  _loc6_.patternNumber++;
                  _loc10_.reposition = true;
                  _loc10_.previousMotion = _loc3_;
                  _loc10_.previousSpatial = _loc17_;
                  _loc8_.isLast = false;
                  _loc10_.isLast = true;
                  _loc10_.active = true;
               }
            }
            else
            {
               _loc8_.isLast = false;
               finalTile.dispatch();
            }
         }
      }
      
      private function setSleep(param1:MotionWrapNode) : void
      {
         param1.motionWrap.active = false;
         param1.sleep.sleeping = true;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(MotionWrapNode);
         _head = null;
         super.removeFromEngine(param1);
      }
   }
}

