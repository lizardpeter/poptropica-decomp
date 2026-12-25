package game.systems.render
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.nodes.render.PlatformDepthColliderNode;
   import game.nodes.render.PlatformDepthCollisionNode;
   import game.util.EntityUtils;
   
   public class PlatformDepthCollisionSystem extends System
   {
      
      private var _colliders:NodeList;
      
      private var _collisions:NodeList;
      
      private var _containers:Dictionary = new Dictionary();
      
      public function PlatformDepthCollisionSystem()
      {
         super();
         this._defaultPriority = 92;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:PlatformDepthColliderNode = null;
         var _loc8_:PlatformDepthCollisionNode = null;
         var _loc10_:PlatformDepthColliderNode = null;
         var _loc4_:PlatformDepthColliderNode = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         _loc2_ = this._colliders.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               if(!_loc2_.platformDepthCollider.manualDepth)
               {
                  if(_loc2_.currentHit)
                  {
                     _loc2_.platformDepthCollider.depth = 0;
                     _loc8_ = this._collisions.head;
                     while(_loc8_)
                     {
                        if(_loc2_.currentHit.hit == _loc8_.entity)
                        {
                           break;
                        }
                        _loc8_ = _loc8_.next;
                     }
                     if(_loc8_)
                     {
                        _loc2_.platformDepthCollider.depth = _loc8_.platformDepthCollision.depth;
                     }
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
         var _loc3_:DisplayObjectContainer = null;
         _loc10_ = this._colliders.head;
         while(_loc10_)
         {
            _loc3_ = _loc10_.display.displayObject.parent;
            if(_loc10_.platformDepthCollider.depthInvalidated)
            {
               _loc4_ = this._colliders.head;
               while(_loc4_)
               {
                  if(_loc10_ != _loc4_)
                  {
                     if(_loc4_.display.displayObject.parent == _loc3_)
                     {
                        _loc5_ = _loc3_.getChildIndex(_loc10_.display.displayObject);
                        _loc9_ = _loc3_.getChildIndex(_loc4_.display.displayObject);
                        _loc6_ = _loc10_.platformDepthCollider.depth;
                        _loc7_ = _loc4_.platformDepthCollider.depth;
                        if(_loc6_ > _loc7_)
                        {
                           if(_loc5_ > _loc9_)
                           {
                              _loc3_.swapChildrenAt(_loc5_,_loc9_);
                           }
                        }
                        else if(_loc6_ < _loc7_)
                        {
                           if(_loc5_ < _loc9_)
                           {
                              _loc3_.swapChildrenAt(_loc5_,_loc9_);
                           }
                        }
                        else if(_loc10_.platformDepthCollider.priority != _loc4_.platformDepthCollider.priority)
                        {
                           if(_loc10_.platformDepthCollider.priority > _loc4_.platformDepthCollider.priority)
                           {
                              if(_loc5_ < _loc9_)
                              {
                                 _loc3_.swapChildrenAt(_loc5_,_loc9_);
                              }
                           }
                           else if(_loc5_ > _loc9_)
                           {
                              _loc3_.swapChildrenAt(_loc5_,_loc9_);
                           }
                        }
                     }
                  }
                  _loc4_ = _loc4_.next;
               }
               _loc10_.platformDepthCollider.depthInvalidated = false;
            }
            _loc10_ = _loc10_.next;
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         this._colliders = param1.getNodeList(PlatformDepthColliderNode);
         this._collisions = param1.getNodeList(PlatformDepthCollisionNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(PlatformDepthColliderNode);
         param1.releaseNodeList(PlatformDepthCollisionNode);
         this._colliders = null;
         this._collisions = null;
         super.removeFromEngine(param1);
      }
   }
}

