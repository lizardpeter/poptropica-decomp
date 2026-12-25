package engine.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Camera;
   import engine.components.Spatial;
   import engine.nodes.CameraLayerNode;
   import engine.nodes.CameraNode;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class CameraSystem extends System
   {
      
      public var updateCheckComplete:Signal;
      
      private var _totalUpdates:int = 0;
      
      private var _doUpdateCheck:Boolean = false;
      
      private var _nodes:NodeList;
      
      private var _cameraNodes:NodeList;
      
      private var _cameraNode:CameraNode;
      
      private var _camera:Camera;
      
      private var _pendingCameraTarget:Spatial;
      
      private var _jumpToTarget:Boolean = true;
      
      public function CameraSystem()
      {
         super();
         super._defaultPriority = 17;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(CameraLayerNode);
         _cameraNodes = param1.getNodeList(CameraNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(CameraLayerNode);
         param1.releaseNodeList(CameraNode);
         _cameraNodes = null;
         _cameraNode = null;
         _camera = null;
         _nodes = null;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc5_:Camera = null;
         var _loc6_:Spatial = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         _cameraNode = _cameraNodes.head;
         if(_cameraNode)
         {
            if(_pendingCameraTarget)
            {
               _cameraNode.target.target = _pendingCameraTarget;
               _pendingCameraTarget = null;
            }
            _loc5_ = _camera = _cameraNode.camera;
            _loc6_ = _cameraNode.target.target;
            _loc5_.update(_loc6_.x,_loc6_.y);
            _loc3_ = -_loc5_.viewportX - _loc5_.viewportWidth * 0.5 - _loc5_.layerOffsetX;
            _loc4_ = -_loc5_.viewportY - _loc5_.viewportHeight * 0.5 - _loc5_.layerOffsetY;
            _loc2_ = _loc5_.rate;
            if(_jumpToTarget)
            {
               _jumpToTarget = false;
               _loc2_ = 1;
            }
            else
            {
               _loc2_ = Utils.getVariableTimeEase(_loc5_.rate,param1);
            }
            if(Math.abs(_loc3_ * _loc2_) > _loc2_)
            {
               _loc3_ *= _loc2_;
            }
            else
            {
               _loc3_ = 0;
            }
            if(Math.abs(_loc4_ * _loc2_) > _loc2_)
            {
               _loc4_ *= _loc2_;
            }
            else
            {
               _loc4_ = 0;
            }
            if(_loc3_ != 0 || _loc4_ != 0)
            {
               _loc5_.layerOffsetX += _loc3_;
               _loc5_.layerOffsetY += _loc4_;
               updateNodes(param1,_cameraNode);
            }
            if(_doUpdateCheck)
            {
               _totalUpdates = _totalUpdates - 1;
               if(_totalUpdates == 0)
               {
                  _doUpdateCheck = false;
                  this.updateCheckComplete.dispatch();
               }
            }
         }
      }
      
      public function updateNodes(param1:Number, param2:CameraNode) : void
      {
         var _loc3_:CameraLayerNode = null;
         _loc3_ = _nodes.head;
         while(_loc3_)
         {
            updateNode(_loc3_,param2,param1);
            _loc3_ = _loc3_.next;
         }
      }
      
      public function updateNode(param1:CameraLayerNode, param2:CameraNode, param3:Number) : void
      {
         var _loc4_:Number = (1 - param1.cameraLayer.rate) * param2.camera.viewportWidth * 0.5;
         var _loc5_:Number = (1 - param1.cameraLayer.rate) * param2.camera.viewportHeight * 0.5;
         var _loc6_:Camera = param2.camera;
         param1.spatial.x = _loc6_.layerOffsetX * param1.cameraLayer.rate;
         param1.spatial.y = _loc6_.layerOffsetY * param1.cameraLayer.rate;
         param1.spatial.x -= _loc4_;
         param1.spatial.y -= _loc5_;
      }
      
      public function startUpdateCheck() : void
      {
         if(updateCheckComplete == null)
         {
            this.updateCheckComplete = new Signal();
         }
         _doUpdateCheck = true;
         _totalUpdates = 1;
      }
      
      public function resize(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         if(_cameraNode)
         {
            _cameraNode.camera.resize(param1,param2,param3,param4);
         }
      }
      
      public function get x() : Number
      {
         return _camera.layerOffsetX;
      }
      
      public function get y() : Number
      {
         return _camera.layerOffsetY;
      }
      
      public function get rate() : Number
      {
         return _camera.rate;
      }
      
      public function set rate(param1:Number) : void
      {
         _camera.rate = param1;
      }
      
      public function get scale() : Number
      {
         if(_cameraNode)
         {
            return _cameraNode.spatial.scale;
         }
         return 1;
      }
      
      public function set scale(param1:Number) : void
      {
         if(_cameraNode)
         {
            if(_cameraNode.spatial.scale != param1)
            {
               _cameraNode.spatial.scale = param1;
               _cameraNode.camera.updateLimits(param1);
            }
         }
      }
      
      public function get target() : Spatial
      {
         if(_cameraNode)
         {
            return _cameraNode.target.target;
         }
         return _pendingCameraTarget;
      }
      
      public function set target(param1:Spatial) : void
      {
         if(_cameraNode == null)
         {
            _pendingCameraTarget = param1;
         }
         else
         {
            _cameraNode.target.target = param1;
         }
      }
      
      public function get viewportWidth() : Number
      {
         return _camera.viewportWidth;
      }
      
      public function get viewportHeight() : Number
      {
         return _camera.viewportHeight;
      }
      
      public function get areaWidth() : Number
      {
         return _camera.areaWidth;
      }
      
      public function get areaHeight() : Number
      {
         return _camera.areaHeight;
      }
      
      public function set jumpToTarget(param1:Boolean) : void
      {
         _jumpToTarget = param1;
      }
      
      public function get center() : Point
      {
         return _camera.center;
      }
      
      public function get viewport() : Rectangle
      {
         return _camera.viewport;
      }
      
      public function get targetDeltaX() : Number
      {
         return _camera.targetDeltaX;
      }
      
      public function get targetDeltaY() : Number
      {
         return _camera.targetDeltaY;
      }
      
      public function get camera() : Camera
      {
         return _camera;
      }
      
      public function set camera(param1:Camera) : void
      {
         _camera = param1;
      }
   }
}

