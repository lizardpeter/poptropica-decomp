package game.systems.motion
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.nodes.motion.FollowTargetNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class FollowTargetSystem extends GameSystem
   {
      
      private var _nodes:NodeList;
      
      private const PROPERTY_X:String = "x";
      
      private const PROPERTY_Y:String = "y";
      
      private const PROPERTY_ROTATION:String = "rotation";
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function FollowTargetSystem()
      {
         super(FollowTargetNode,updateNode,nodeAdded);
         super._defaultPriority = 10;
      }
      
      private function nodeAdded(param1:FollowTargetNode) : void
      {
         if(param1.followTarget.properties == null)
         {
            param1.followTarget.properties = new Vector.<String>();
            param1.followTarget.properties.push("x");
            param1.followTarget.properties.push("y");
         }
      }
      
      private function updateNode(param1:FollowTargetNode, param2:Number) : void
      {
         var _loc7_:Number = NaN;
         var _loc12_:String = null;
         var _loc11_:Number = NaN;
         var _loc13_:* = undefined;
         var _loc8_:uint = 0;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:Spatial = param1.follower;
         var _loc3_:Spatial = param1.followTarget.target;
         var _loc5_:Point = param1.followTarget.offset;
         var _loc10_:Number = Utils.getVariableTimeEase(param1.followTarget.rate,param2);
         if(param1.draggable)
         {
            if(!param1.draggable._active)
            {
               return;
            }
         }
         _loc8_ = 0;
         while(_loc8_ < param1.followTarget.properties.length)
         {
            _loc12_ = param1.followTarget.properties[_loc8_];
            if(_loc4_[_loc12_] != null && _loc3_[_loc12_] != null)
            {
               _loc11_ = 0;
               _loc13_ = _loc3_[_loc12_];
               if(_loc5_ || param1.followTarget.applyCameraOffset)
               {
                  _loc9_ = 0;
                  _loc6_ = -_loc3_.rotation * 3.141592653589793 / 180;
                  if(_loc12_ == "x")
                  {
                     if(_loc5_)
                     {
                        if(param1.followTarget.accountForRotation)
                        {
                           _loc11_ = _loc5_.x * Math.cos(_loc6_) + _loc5_.y * Math.sin(_loc6_);
                        }
                        else
                        {
                           _loc11_ = _loc5_.x;
                        }
                     }
                     if(param1.followTarget.applyCameraOffset && _shellApi.camera != null)
                     {
                        _loc13_ /= _shellApi.camera.scale;
                        _loc11_ += -_shellApi.camera.x - _shellApi.viewportWidth * (0.5 / _shellApi.camera.scale);
                     }
                     if(param1.followTarget.allowXFlip)
                     {
                        if(_loc3_.scaleX < 0)
                        {
                           _loc11_ *= 1;
                        }
                        else
                        {
                           _loc11_ *= -1;
                        }
                     }
                     if(param1.bounds != null)
                     {
                        if(param1.edge != null)
                        {
                           _loc9_ = param1.edge.rectangle.right;
                        }
                        if(_loc13_ + _loc11_ + _loc9_ > param1.bounds.box.right)
                        {
                           _loc11_ = param1.bounds.box.right - _loc13_ - _loc9_;
                        }
                        if(param1.edge != null)
                        {
                           _loc9_ = param1.edge.rectangle.left;
                        }
                        if(_loc13_ + _loc11_ + _loc9_ < param1.bounds.box.left)
                        {
                           _loc11_ = param1.bounds.box.left - _loc13_ - _loc9_;
                        }
                     }
                  }
                  if(_loc12_ == "y")
                  {
                     if(_loc5_)
                     {
                        if(param1.followTarget.accountForRotation)
                        {
                           _loc11_ = _loc5_.y * Math.cos(_loc6_) - _loc5_.x * Math.sin(_loc6_);
                        }
                        else
                        {
                           _loc11_ = _loc5_.y;
                        }
                     }
                     if(param1.followTarget.applyCameraOffset && _shellApi.camera != null)
                     {
                        _loc13_ /= _shellApi.camera.scale;
                        _loc11_ += -_shellApi.camera.y - _shellApi.viewportHeight * (0.5 / _shellApi.camera.scale);
                     }
                     if(param1.bounds != null)
                     {
                        if(param1.edge != null)
                        {
                           _loc9_ = param1.edge.rectangle.bottom;
                        }
                        if(_loc13_ + _loc11_ + _loc9_ > param1.bounds.box.bottom)
                        {
                           _loc11_ = param1.bounds.box.bottom - _loc13_ - _loc9_;
                        }
                        if(param1.edge != null)
                        {
                           _loc9_ = param1.edge.rectangle.top;
                        }
                        if(_loc13_ + _loc11_ + _loc9_ < param1.bounds.box.top)
                        {
                           _loc11_ = param1.bounds.box.top - _loc13_ - _loc9_;
                        }
                     }
                  }
                  if(_loc12_ == "rotation")
                  {
                     _loc11_ = param1.followTarget.rotationOffSet;
                  }
               }
               if(param1.followTarget.rate == 1)
               {
                  _loc4_[_loc12_] = _loc13_ + _loc11_;
               }
               else
               {
                  _loc7_ = _loc13_ + _loc11_ - _loc4_[_loc12_];
                  if(Math.abs(_loc7_) > _loc10_)
                  {
                     var _loc14_:String = _loc12_;
                     var _loc15_:Number = _loc4_[_loc14_] + _loc7_ * _loc10_;
                     _loc4_[_loc14_] = _loc15_;
                     reachedTarget(param1,false);
                  }
                  else
                  {
                     _loc4_[_loc12_] = _loc13_ + _loc11_;
                     reachedTarget(param1,true);
                  }
               }
            }
            _loc8_++;
         }
      }
      
      private function reachedTarget(param1:FollowTargetNode, param2:Boolean) : void
      {
         if(param1.followTarget.isTargetReached != param2)
         {
            param1.followTarget.isTargetReached = param2;
            if(param1.followTarget.reachSignal.numListeners > 0 && param2)
            {
               param1.followTarget.reachSignal.dispatch();
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(FollowTargetNode);
         super.removeFromEngine(param1);
      }
   }
}

