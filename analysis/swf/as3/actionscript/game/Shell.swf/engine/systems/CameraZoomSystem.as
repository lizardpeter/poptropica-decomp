package engine.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Camera;
   import engine.components.Motion;
   import engine.creators.CameraLayerCreator;
   import engine.nodes.CameraLayerNode;
   import engine.nodes.CameraNode;
   
   public class CameraZoomSystem extends System
   {
      
      private var _scaleDelay:Number = 0;
      
      private var _scaleWait:Number = 0.08;
      
      private var _cameraNodes:NodeList;
      
      private var _cameraNode:CameraNode;
      
      private var _cameraLayerNodes:NodeList;
      
      private const MINIMUM_SCALE_DELTA:Number = 0.002;
      
      public function CameraZoomSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _cameraLayerNodes = systemManager.getNodeList(CameraLayerNode);
         _cameraNodes = systemManager.getNodeList(CameraNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _cameraNodes = null;
         _cameraNode = null;
         _cameraLayerNodes = null;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:Camera = null;
         _cameraNode = _cameraNodes.head;
         if(_cameraNode)
         {
            _loc2_ = _cameraNode.camera;
            if(_loc2_.scaleByMotion)
            {
               if(Math.abs(_loc2_.scaleMotionTarget.acceleration.length) > 0)
               {
                  if(_scaleDelay < _scaleWait)
                  {
                     _scaleDelay += param1;
                  }
                  else
                  {
                     _loc2_.scaleTarget = this.minCameraScale;
                  }
               }
               else if(_loc2_.scaleMotionTarget.velocity.length <= _loc2_.zoomInVelocity)
               {
                  if(_scaleDelay > -_scaleWait)
                  {
                     _scaleDelay -= param1;
                  }
                  else
                  {
                     _loc2_.scaleTarget = this.maxCameraScale;
                  }
               }
            }
            if(_cameraNode.spatial.scale != _loc2_.scaleTarget)
            {
               setScale(_loc2_,_loc2_.scaleTarget - _cameraNode.spatial.scale);
            }
         }
      }
      
      private function setScale(param1:Camera, param2:Number) : void
      {
         var _loc3_:CameraLayerNode = null;
         var _loc4_:Number = 0;
         if(Math.abs(param2) > 0.002)
         {
            _loc4_ = param2 * param1.scaleRate;
            _cameraNode.spatial.scale += _loc4_;
            _loc4_ *= 4;
         }
         else
         {
            _cameraNode.spatial.scale = param1.scaleTarget;
         }
         _cameraNode.camera.updateLimits(_cameraNode.spatial.scale + _loc4_);
         _loc3_ = _cameraLayerNodes.head;
         while(_loc3_)
         {
            CameraLayerCreator.adjustScaleForRate(_loc3_.spatial,_cameraNode.spatial.scale,_loc3_.cameraLayer.rate,_cameraNode.camera.viewportWidth,_cameraNode.camera.viewportHeight,_cameraNode.camera.areaWidth,_cameraNode.camera.areaHeight);
            CameraLayerCreator.adjustOffsetForScaleAndRate(_loc3_.spatialOffset,_cameraNode.spatial.scale,_loc3_.cameraLayer.rate,_cameraNode.camera.viewportWidth,_cameraNode.camera.viewportHeight);
            _loc3_ = _loc3_.next;
         }
      }
      
      public function get target() : Motion
      {
         return _cameraNode.camera.scaleMotionTarget;
      }
      
      public function set target(param1:Motion) : void
      {
         _cameraNode.camera.scaleMotionTarget = param1;
         _cameraNode.camera.zoomInVelocity = param1.minVelocity.length * 2;
      }
      
      public function set scaleTarget(param1:Number) : void
      {
         _cameraNode.camera.scaleTarget = param1;
      }
      
      public function set scaleRate(param1:Number) : void
      {
         _cameraNode.camera.scaleRate = param1;
      }
      
      public function set minCameraScale(param1:Number) : void
      {
         _cameraNode.camera.minCameraScale = param1;
      }
      
      public function set maxCameraScale(param1:Number) : void
      {
         _cameraNode.camera.maxCameraScale = param1;
      }
      
      public function set scaleByMotion(param1:Boolean) : void
      {
         _cameraNode.camera.scaleByMotion = param1;
      }
      
      public function get minCameraScale() : Number
      {
         return _cameraNode.camera.minCameraScale;
      }
      
      public function get maxCameraScale() : Number
      {
         return _cameraNode.camera.maxCameraScale;
      }
      
      public function get scaleTarget() : Number
      {
         return _cameraNode.camera.scaleTarget;
      }
      
      public function get scaleRate() : Number
      {
         return _cameraNode.camera.scaleRate;
      }
      
      public function get scaleByMotion() : Boolean
      {
         return _cameraNode.camera.scaleByMotion;
      }
   }
}

