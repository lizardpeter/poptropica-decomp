package game.creators.scene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.MotionMaster;
   import game.components.entity.Sleep;
   import game.components.motion.Looper;
   import game.components.motion.LoopingSegment;
   import game.components.motion.MotionWrap;
   import game.components.motion.SegmentPattern;
   import game.data.scene.CameraLayerData;
   import game.data.scene.hit.HitData;
   import game.data.scene.hit.LooperHitData;
   import game.util.DataUtils;
   
   public class MotionLayerCreator
   {
      
      private var tileControl:Vector.<Object>;
      
      public function MotionLayerCreator()
      {
         super();
      }
      
      public function addLayerMotion(param1:Scene, param2:MotionMaster, param3:Entity, param4:CameraLayerData, param5:Boolean = false) : void
      {
         var _loc9_:Number = NaN;
         var _loc13_:Object = null;
         var _loc8_:MotionWrap = null;
         var _loc12_:uint = 0;
         var _loc15_:Point = null;
         var _loc14_:SegmentPattern = null;
         var _loc11_:Sleep = null;
         var _loc16_:Spatial = null;
         var _loc7_:Display = param3.get(Display);
         var _loc10_:Number = -1;
         if(param2.velocity || param2.acceleration)
         {
            _loc8_ = param3.get(MotionWrap);
            if(!_loc8_)
            {
               _loc8_ = new MotionWrap(_loc7_.displayObject,param4.align,param4.subGroup,param4.motionRate,param4.autoStart);
               param3.add(_loc8_).add(new Motion());
            }
            _loc8_.velocity = new Point(param2.velocity.x * param4.motionRate,param2.velocity.y * param4.motionRate);
            _loc8_.maxVelocity = new Point(param2.minVelocity.x * param4.motionRate,param2.minVelocity.y * param4.motionRate);
            _loc8_.maxVelocity = new Point(param2.maxVelocity.x * param4.motionRate,param2.maxVelocity.y * param4.motionRate);
            _loc8_.acceleration = new Point(param2.acceleration.x * param4.motionRate,param2.acceleration.y * param4.motionRate);
            _loc11_ = param3.get(Sleep);
            if(!_loc11_)
            {
               _loc11_ = new Sleep(true,true);
               param3.add(_loc11_);
            }
            if(!tileControl)
            {
               tileControl = new Vector.<Object>();
            }
            _loc12_ = 0;
            while(_loc12_ < tileControl.length)
            {
               _loc13_ = tileControl[_loc12_];
               if(_loc8_.subGroup == _loc13_[0])
               {
                  _loc10_ = _loc12_;
               }
               _loc12_++;
            }
            _loc16_ = param3.get(Spatial);
            if(_loc10_ < 0)
            {
               _loc8_.active = true;
               _loc11_.sleeping = false;
               if(_loc8_.velocity.x != 0)
               {
                  _loc9_ = param1.sceneData.bounds.right;
                  if(_loc7_.displayObject.width > _loc9_)
                  {
                     tileControl.push([_loc8_.subGroup,true,_loc7_.displayObject.width,param3]);
                     _loc8_.isLast = true;
                  }
                  else
                  {
                     tileControl.push([_loc8_.subGroup,false,_loc7_.displayObject.width,param3]);
                  }
               }
               else
               {
                  _loc9_ = param1.sceneData.bounds.bottom;
                  if(_loc8_.velocity.y > 0)
                  {
                     _loc16_.y = param1.shellApi.camera.viewportHeight - _loc16_.height;
                  }
                  if(_loc7_.displayObject.height > _loc9_)
                  {
                     tileControl.push([_loc8_.subGroup,true,_loc7_.displayObject.height,param3]);
                     _loc8_.isLast = true;
                  }
                  else
                  {
                     tileControl.push([_loc8_.subGroup,false,_loc7_.displayObject.height,param3]);
                  }
               }
            }
            else
            {
               _loc13_ = tileControl[_loc10_];
               if(_loc8_.velocity.x != 0)
               {
                  _loc9_ = param1.sceneData.bounds.right;
                  checkWrapWake(param3,_loc7_.displayObject.width,_loc9_,_loc13_);
               }
               else
               {
                  _loc9_ = param1.sceneData.bounds.bottom;
                  checkWrapWake(param3,_loc7_.displayObject.height,_loc9_,_loc13_);
               }
            }
         }
         if(tileControl)
         {
            _loc10_ = 0;
            while(_loc10_ < tileControl.length)
            {
               _loc13_ = tileControl[_loc10_];
               if(!_loc13_[1])
               {
                  param3 = _loc13_[3];
                  _loc8_ = param3.get(MotionWrap);
                  _loc11_ = param3.get(Sleep);
                  _loc8_.active = true;
                  _loc11_.sleeping = false;
                  _loc8_.isLast = true;
                  _loc13_[1] = true;
               }
               _loc10_++;
            }
         }
         var _loc6_:LoopingSegment = param3.get(LoopingSegment);
         if(_loc6_)
         {
            if(param5)
            {
               _loc14_ = _loc6_.staticHitPattern;
               if(_loc14_.obstacleSleeps.length > 0)
               {
                  _loc12_ = 0;
                  while(_loc12_ < _loc14_.obstacleSleeps.length)
                  {
                     _loc11_ = _loc14_.obstacleSleeps[_loc12_];
                     _loc16_ = _loc14_.obstacleSpatials[_loc12_];
                     _loc15_ = _loc14_.obstaclePlacements[_loc12_];
                     _loc16_.x = _loc15_.x;
                     _loc16_.y = _loc15_.y;
                     _loc11_.sleeping = false;
                     _loc12_++;
                  }
               }
               if(_loc6_.obstaclePattern.length > 0)
               {
                  _loc14_ = _loc6_.obstaclePattern[0];
                  if(_loc14_.obstacleSleeps.length > 0)
                  {
                     _loc12_ = 0;
                     while(_loc12_ < _loc14_.obstacleSleeps.length)
                     {
                        _loc11_ = _loc14_.obstacleSleeps[_loc12_];
                        _loc16_ = _loc14_.obstacleSpatials[_loc12_];
                        _loc15_ = _loc14_.obstaclePlacements[_loc12_];
                        _loc16_.x = _loc15_.x;
                        _loc16_.y = _loc15_.y;
                        _loc11_.sleeping = false;
                        _loc12_++;
                     }
                  }
               }
            }
         }
         _loc8_.isFirst = param5;
      }
      
      private function checkWrapWake(param1:Entity, param2:Number, param3:Number, param4:Object) : void
      {
         var _loc7_:Number = NaN;
         var _loc9_:Spatial = param1.get(Spatial);
         var _loc6_:Motion = param1.get(Motion);
         var _loc8_:MotionWrap = param1.get(MotionWrap);
         var _loc5_:Sleep = param1.get(Sleep);
         if(_loc8_.align)
         {
            if(_loc8_.velocity.x != 0)
            {
               if(_loc8_.velocity.x < 0)
               {
                  _loc9_.x = param4[2];
               }
               else
               {
                  _loc9_.x = -_loc9_.width;
               }
            }
            else if(_loc8_.velocity.y < 0)
            {
               _loc9_.y = param4[2];
            }
            else
            {
               _loc9_.y = -param4[2];
            }
            var _loc10_:int = 2;
            var _loc11_:Number = param4[_loc10_] + param2;
            param4[_loc10_] = _loc11_;
         }
         else
         {
            _loc7_ = 480;
            _loc9_.x = _loc7_;
            _loc9_.y = Math.random() * 640;
            param4[2] += _loc7_;
         }
         param4[3] = param1;
         if(param4[2] < param3)
         {
            _loc8_.active = true;
            _loc5_.sleeping = false;
         }
         else if(!param4[1])
         {
            _loc8_.active = true;
            _loc5_.sleeping = false;
            _loc8_.isLast = true;
            param4[1] = true;
         }
      }
      
      public function addLoopingHitMotion(param1:Scene, param2:MotionMaster, param3:Entity, param4:LooperHitData = null) : void
      {
         var _loc6_:HitData = null;
         var _loc7_:Id = param3.get(Id);
         var _loc5_:Looper = param3.get(Looper);
         var _loc8_:Spatial = param3.get(Spatial);
         if(!param4)
         {
            _loc6_ = param3.get(HitData);
            param4 = _loc6_.components["looper"];
         }
         _loc5_.acceleration = new Point(param2.acceleration.x,param2.acceleration.y);
         _loc5_.velocity = new Point(param2.velocity.x,param2.velocity.y);
         _loc5_.minVelocity = new Point(param2.minVelocity.x,param2.minVelocity.y);
         _loc5_.maxVelocity = new Point(param2.maxVelocity.x,param2.maxVelocity.y);
         _loc5_.visualHeight = param4.visualHeight;
         _loc5_.visualWidth = param4.visualWidth;
         _loc5_.event = param4.event;
      }
      
      public function createMotionMaster(param1:Scene, param2:XML, param3:MovieClip = null, param4:MovieClip = null) : MotionMaster
      {
         var _loc6_:MotionMaster = null;
         var _loc5_:Number = NaN;
         if(param2)
         {
            _loc6_ = new MotionMaster();
            _loc6_.direction = DataUtils.getString(param2.direction);
            _loc6_.axis = DataUtils.getString(param2.axis);
            _loc5_ = _loc6_.direction == "+" ? 1 : -1;
            if(_loc6_.axis == "x")
            {
               _loc6_.velocity = new Point(DataUtils.useNumber(param2.velocity,0) * _loc5_,0);
               _loc6_.minVelocity = new Point(DataUtils.useNumber(param2.minVelocity,0),0);
               _loc6_.maxVelocity = new Point(DataUtils.useNumber(param2.maxVelocity,0),0);
               _loc6_.acceleration = new Point(DataUtils.useNumber(param2.acceleration,0) * _loc5_,0);
            }
            else
            {
               _loc6_.velocity = new Point(0,DataUtils.useNumber(param2.velocity,0) * _loc5_);
               _loc6_.minVelocity = new Point(0,DataUtils.useNumber(param2.minVelocity,0));
               _loc6_.maxVelocity = new Point(0,DataUtils.useNumber(param2.maxVelocity,0));
               _loc6_.acceleration = new Point(0,DataUtils.useNumber(param2.acceleration,0) * _loc5_);
            }
            _loc6_.goalDistance = DataUtils.useNumber(param2.goalDistance,NaN);
            if(param3)
            {
               _loc6_.progressDisplayX = param3;
               _loc6_.progressLength = param3.width;
            }
            else if(param4)
            {
               _loc6_.progressDisplayY = param4;
               _loc6_.progressLength = param4.height;
            }
         }
         return _loc6_;
      }
   }
}

