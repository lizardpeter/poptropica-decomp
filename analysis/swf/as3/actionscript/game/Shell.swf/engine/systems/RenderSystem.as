package engine.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.SpatialOffset;
   import engine.nodes.RenderNode;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import game.data.display.BitmapWrapper;
   import game.util.EntityUtils;
   
   public class RenderSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function RenderSystem()
      {
         super();
         super._defaultPriority = 92;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         var _loc2_:RenderNode = null;
         _nodes = param1.getNodeList(RenderNode);
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            addToDisplay(_loc2_);
            _loc2_ = _loc2_.next;
         }
         _nodes.nodeAdded.add(addToDisplay);
         _nodes.nodeRemoved.add(removeFromDisplay);
      }
      
      private function addToDisplay(param1:RenderNode) : void
      {
         if(param1.display.displayObject != null)
         {
            syncWithDisplay(param1.display,param1.spatial);
            if(!param1.display.isStatic)
            {
               syncWithSpatial(param1.display,param1.spatial,param1.spatialOffset,param1.spatialAddition);
            }
            if(param1.display.container == null)
            {
               param1.display.container = param1.display.displayObject.parent;
            }
         }
         else
         {
            setSpatialDefaults(param1.spatial);
         }
      }
      
      private function removeFromDisplay(param1:RenderNode) : void
      {
         var _loc3_:BitmapData = null;
         var _loc2_:DisplayObject = param1.display.displayObject;
         var _loc4_:BitmapWrapper = param1.display.bitmapWrapper;
         if(_loc2_)
         {
            if(_loc2_.parent)
            {
               if(_loc2_.parent is Loader)
               {
                  Loader(_loc2_.parent).unload();
               }
               else
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
         }
         if(_loc2_ != null)
         {
            if(_loc2_ is Bitmap)
            {
               _loc3_ = Bitmap(_loc2_).bitmapData;
               if(_loc3_)
               {
                  _loc3_.dispose();
                  _loc3_ = null;
               }
            }
         }
         if(_loc4_ != null)
         {
            _loc4_.destroy();
         }
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:RenderNode = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            updateNode(_loc2_,param1);
            _loc2_ = _loc2_.next;
         }
      }
      
      final private function updateNode(param1:RenderNode, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         if(param1.display.displayObject != null)
         {
            if(EntityUtils.sleeping(param1.entity))
            {
               if(!EntityUtils.paused(param1.entity))
               {
                  param1.display.displayObject.visible = false;
               }
               return;
            }
            param1.display.displayObject.visible = param1.display.visible;
            param1.display.displayObject.alpha = param1.display.alpha;
            _loc3_ = param1.spatial._invalidate;
            if(!_loc3_)
            {
               if(param1.spatialOffset)
               {
                  if(param1.spatialOffset._invalidate)
                  {
                     _loc3_ = true;
                  }
               }
               if(param1.spatialAddition)
               {
                  if(param1.spatialAddition._invalidate)
                  {
                     _loc3_ = true;
                  }
               }
            }
            if(!param1.display.isStatic && _loc3_)
            {
               syncWithSpatial(param1.display,param1.spatial,param1.spatialOffset,param1.spatialAddition);
               if(param1.spatial.componentManagers.length == 1)
               {
                  param1.spatial._invalidate = false;
               }
            }
         }
      }
      
      private function syncWithDisplay(param1:Display, param2:Spatial) : void
      {
         var _loc3_:* = param1.displayObject;
         if(isNaN(param2.x))
         {
            param2.x = _loc3_.x;
         }
         if(isNaN(param2.y))
         {
            param2.y = _loc3_.y;
         }
         if(isNaN(param2.rotation))
         {
            param2.rotation = _loc3_.rotation;
         }
         if(isNaN(param2.scaleX))
         {
            param2.scaleX = _loc3_.scaleX;
         }
         if(isNaN(param2.scaleY))
         {
            param2.scaleY = _loc3_.scaleY;
         }
         if(isNaN(param2.width))
         {
            param2.width = _loc3_.width;
            param2._updateWidth = false;
         }
         if(isNaN(param2.height))
         {
            param2.height = _loc3_.height;
            param2._updateHeight = false;
         }
      }
      
      final private function syncWithSpatial(param1:Display, param2:Spatial, param3:SpatialOffset = null, param4:SpatialAddition = null) : void
      {
         var _loc5_:* = param1.displayObject;
         var _loc9_:Number = param2.x;
         var _loc10_:Number = param2.y;
         var _loc8_:Number = param2.rotation;
         var _loc6_:Number = param2.scaleX;
         var _loc7_:Number = param2.scaleY;
         if(param3 != null)
         {
            _loc9_ += param3.x;
            _loc10_ += param3.y;
            _loc8_ += param3.rotation;
            _loc6_ += param3.scaleX;
            _loc7_ += param3.scaleY;
         }
         if(param4 != null)
         {
            _loc9_ += param4.x;
            _loc10_ += param4.y;
            _loc8_ += param4.rotation;
            _loc6_ += param4.scaleX;
            _loc7_ += param4.scaleY;
         }
         if(_loc8_ < -180)
         {
            _loc8_ += 360;
         }
         else if(_loc8_ >= 180)
         {
            _loc8_ -= 360;
         }
         _loc5_.x = _loc9_;
         _loc5_.y = _loc10_;
         _loc5_.rotation = _loc8_;
         _loc5_.scaleX = _loc6_;
         _loc5_.scaleY = _loc7_;
         if(param2._updateWidth)
         {
            _loc5_.width = param2.width;
            param2.scaleX = _loc5_.scaleX;
         }
         else
         {
            param2.width = _loc5_.width;
         }
         param2._updateWidth = false;
         if(param2._updateHeight)
         {
            _loc5_.height = param2.height;
            param2.scaleY = _loc5_.scaleY;
         }
         else
         {
            param2.height = _loc5_.height;
         }
         param2._updateHeight = false;
         param1.syncedWithSpatial = true;
      }
      
      private function setSpatialDefaults(param1:Spatial) : void
      {
         if(isNaN(param1.x))
         {
            param1.x = 0;
         }
         if(isNaN(param1.y))
         {
            param1.y = 0;
         }
         if(isNaN(param1.rotation))
         {
            param1.rotation = 0;
         }
         if(isNaN(param1.scaleX))
         {
            param1.scaleX = 1;
         }
         if(isNaN(param1.scaleY))
         {
            param1.scaleY = 1;
         }
      }
      
      private function syncProperty(param1:String, param2:Display, param3:Spatial) : void
      {
         var _loc4_:* = param3[param1];
         if(param3[param1] == null || isNaN(param3[param1]))
         {
            param3[param1] = param2[param1];
         }
         else
         {
            param2[param1] = param3[param1];
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(RenderNode);
         _nodes = null;
      }
   }
}

