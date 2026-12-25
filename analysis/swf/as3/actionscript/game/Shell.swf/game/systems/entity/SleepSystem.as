package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.motion.Edge;
   import game.nodes.entity.SleepNode;
   
   public class SleepSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _visibleArea:DisplayObjectContainer;
      
      private var _invalidateCurrentPause:Boolean = false;
      
      private var _awakeArea:Rectangle;
      
      public function SleepSystem()
      {
         super();
         super.fixedTimestep = 0.06666666666666667;
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         var _loc2_:SleepNode = null;
         _nodes = param1.getNodeList(SleepNode);
         _nodes.nodeRemoved.add(nodeRemoved);
         _nodes.nodeAdded.add(nodeAdded);
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            nodeAdded(_loc2_);
            _loc2_ = _loc2_.next;
         }
      }
      
      private function nodeRemoved(param1:SleepNode) : void
      {
         setSleep(param1.entity,false,false);
      }
      
      private function nodeAdded(param1:SleepNode) : void
      {
         setSleep(param1.entity,false,true);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:SleepNode = null;
         if(_awakeArea != null || _visibleArea != null)
         {
            _loc2_ = _nodes.head;
            while(_loc2_)
            {
               updateNode(_loc2_,param1);
               _loc2_ = _loc2_.next;
            }
         }
      }
      
      private function updateNode(param1:SleepNode, param2:Number) : void
      {
         var _loc4_:Entity = param1.entity;
         var _loc3_:Sleep = param1.sleep;
         if(_loc4_.group.paused && !_loc4_.ignoreGroupPause)
         {
            setSleep(_loc4_,true,true,true);
         }
         else if(!param1.sleep.ignoreOffscreenSleep)
         {
            checkVisibility(param1);
         }
         else
         {
            setSleep(_loc4_,param1.sleep.sleeping);
         }
      }
      
      private function checkVisibility(param1:SleepNode) : void
      {
         var _loc10_:Spatial = param1.spatial;
         var _loc6_:Display = param1.display;
         var _loc2_:Edge = param1.edge;
         var _loc3_:Number = 0;
         var _loc5_:Number = 0;
         var _loc4_:Number = 0;
         var _loc9_:Number = 0;
         var _loc7_:Number = _loc10_.x;
         var _loc8_:Number = _loc10_.y;
         if(param1.sleep.zone != null)
         {
            _loc7_ = param1.sleep.zone.x;
            _loc8_ = param1.sleep.zone.y;
            _loc3_ = 0;
            _loc5_ = param1.sleep.zone.height;
            _loc4_ = 0;
            _loc9_ = param1.sleep.zone.width;
         }
         else if(_loc6_ != null && !param1.sleep.useEdgeForBounds)
         {
            if(_loc6_.displayObject != null)
            {
               if(_loc6_.displayObject.width > 0 && _loc6_.displayObject.height > 0)
               {
                  if(_visibleArea.hitTestObject(_loc6_.displayObject))
                  {
                     param1.sleep.sleeping = false;
                     setSleep(param1.entity,param1.sleep.sleeping);
                     return;
                  }
                  param1.sleep.sleeping = true;
               }
            }
         }
         else if(_loc2_ != null)
         {
            _loc3_ = _loc2_.rectangle.top;
            _loc5_ = _loc2_.rectangle.bottom;
            _loc4_ = _loc2_.rectangle.left;
            _loc9_ = _loc2_.rectangle.right;
         }
         if(_loc7_ + _loc9_ >= _awakeArea.x && _loc7_ + _loc4_ <= _awakeArea.x + _awakeArea.width && _loc8_ + _loc5_ >= _awakeArea.y && _loc8_ + _loc3_ <= _awakeArea.y + _awakeArea.height)
         {
            param1.sleep.sleeping = false;
         }
         else
         {
            param1.sleep.sleeping = true;
         }
         setSleep(param1.entity,param1.sleep.sleeping);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         var _loc2_:SleepNode = null;
         if(_nodes != null)
         {
            _loc2_ = _nodes.head;
            while(_loc2_)
            {
               nodeRemoved(_loc2_);
               _loc2_ = _loc2_.next;
            }
            param1.releaseNodeList(SleepNode);
         }
         _nodes = null;
      }
      
      private function setSleep(param1:Entity, param2:Boolean, param3:Boolean = true, param4:Boolean = false) : void
      {
         var _loc6_:Children = null;
         var _loc7_:Vector.<Entity> = undefined;
         var _loc5_:Entity = null;
         var _loc8_:uint = 0;
         if(param2 != param1.sleeping)
         {
            param1.sleeping = param2;
            param1.managedSleep = param3;
            param1.paused = param4;
            _loc6_ = param1.get(Children);
            if(_loc6_)
            {
               _loc7_ = _loc6_.children;
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  _loc5_ = _loc7_[_loc8_];
                  if(!Entity(_loc5_).get(Sleep))
                  {
                     setSleep(_loc5_,param2,param3,param4);
                  }
                  _loc8_++;
               }
            }
         }
      }
      
      public function set awakeArea(param1:Rectangle) : void
      {
         _awakeArea = param1;
      }
      
      public function set visibleArea(param1:DisplayObjectContainer) : void
      {
         _visibleArea = param1;
      }
   }
}

