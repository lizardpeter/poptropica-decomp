package game.systems.render
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import engine.nodes.CameraNode;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import game.nodes.render.LightNode;
   import game.nodes.render.LightOverlayNode;
   import game.util.EntityUtils;
   
   public class LightSystem extends System
   {
      
      private const THIRTY_FPS:Number = 0.03333333333333333;
      
      private var _lightOverlayNodes:NodeList;
      
      private var _lightOverlayNode:LightOverlayNode;
      
      private var _cameraNodes:NodeList;
      
      private var _cameraNode:CameraNode;
      
      private var _lightNodes:NodeList;
      
      private var _timeSinceLastUpdate:Number = 0;
      
      public function LightSystem()
      {
         super();
         super._defaultPriority = 15;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc5_:Sprite = null;
         var _loc4_:Spatial = null;
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:LightNode = null;
         var _loc3_:Matrix = null;
         if(param1 > 0.03333333333333333)
         {
            if(_timeSinceLastUpdate < param1 * 2)
            {
               _timeSinceLastUpdate += param1;
               return;
            }
         }
         _timeSinceLastUpdate = 0;
         _lightOverlayNode = _lightOverlayNodes.head;
         _cameraNode = _cameraNodes.head;
         if(_lightOverlayNode != null)
         {
            _loc5_ = _lightOverlayNode.display.displayObject;
            _loc4_ = _lightOverlayNode.spatial;
            _loc5_.graphics.clear();
            _loc5_.graphics.beginFill(_lightOverlayNode.lightOverlay.color,_lightOverlayNode.lightOverlay.darkAlpha);
            _loc5_.graphics.drawRect(0,0,_loc4_.width,_loc4_.height);
            _loc2_ = _lightNodes.head;
            while(_loc2_)
            {
               if(!EntityUtils.sleeping(_loc2_.entity))
               {
                  _loc9_ = _loc2_.light.radius;
                  _loc7_ = super.group.shellApi.sceneToGlobal(_loc2_.spatial.x,"x");
                  _loc6_ = super.group.shellApi.sceneToGlobal(_loc2_.spatial.y,"y");
                  if(_cameraNode.spatial.scale != 1)
                  {
                     _loc9_ *= _cameraNode.spatial.scale;
                  }
                  _loc5_.graphics.drawCircle(_loc7_,_loc6_,_loc9_);
               }
               _loc2_ = _loc2_.next;
            }
            _loc2_ = _lightNodes.head;
            while(_loc2_)
            {
               if(!EntityUtils.sleeping(_loc2_.entity))
               {
                  if(_loc2_.light.gradient)
                  {
                     _loc9_ = _loc2_.light.radius;
                     _loc8_ = _loc2_.light.darkAlpha;
                     _loc7_ = super.group.shellApi.sceneToGlobal(_loc2_.spatial.x,"x");
                     _loc6_ = super.group.shellApi.sceneToGlobal(_loc2_.spatial.y,"y");
                     if(_cameraNode.spatial.scale != 1)
                     {
                        _loc9_ *= _cameraNode.spatial.scale;
                     }
                     _loc3_ = new Matrix();
                     _loc3_.createGradientBox(_loc9_ * 2,_loc9_ * 2,0,_loc7_ - _loc9_,_loc6_ - _loc9_);
                     _loc5_.graphics.beginGradientFill("radial",[_loc2_.light.color,_loc2_.light.color2],[_loc2_.light.lightAlpha,_loc8_],[0,255],_loc3_);
                     _loc5_.graphics.drawCircle(_loc7_,_loc6_,_loc9_);
                  }
               }
               _loc2_ = _loc2_.next;
            }
            _loc5_.graphics.endFill();
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         super.removeFromEngine(param1);
         param1.releaseNodeList(LightNode);
         param1.releaseNodeList(LightOverlayNode);
         _lightOverlayNodes = null;
         _lightOverlayNode = null;
         _lightNodes = null;
         _cameraNodes = null;
         _cameraNode = null;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _lightOverlayNodes = param1.getNodeList(LightOverlayNode);
         _cameraNodes = param1.getNodeList(CameraNode);
         _lightNodes = param1.getNodeList(LightNode);
         super.addToEngine(param1);
      }
   }
}

