package game.systems.render
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.nodes.render.VerticalDepthNode;
   
   public class VerticalDepthSystem extends System
   {
      
      private var nodes:NodeList;
      
      private var containers:Dictionary = new Dictionary(true);
      
      public function VerticalDepthSystem()
      {
         super();
         this._defaultPriority = 15;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:DisplayObjectContainer = null;
         var _loc6_:VerticalDepthNode = null;
         var _loc3_:VerticalDepthNode = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = this.nodes.head;
         while(_loc6_)
         {
            _loc2_ = _loc6_.display.displayObject.parent;
            if(!this.containers[_loc2_])
            {
               this.containers[_loc2_] = true;
               _loc3_ = _loc6_.next;
               while(_loc3_)
               {
                  if(_loc3_.display.displayObject.parent == _loc2_)
                  {
                     _loc4_ = _loc2_.getChildIndex(_loc6_.display.displayObject);
                     _loc5_ = _loc2_.getChildIndex(_loc3_.display.displayObject);
                     if(!(_loc4_ > _loc5_ && _loc6_.spatial.y + _loc6_.depth.offset > _loc3_.spatial.y + _loc3_.depth.offset))
                     {
                        if(!(_loc4_ < _loc5_ && _loc6_.spatial.y + _loc6_.depth.offset < _loc3_.spatial.y + _loc3_.depth.offset))
                        {
                           _loc2_.swapChildrenAt(_loc4_,_loc5_);
                        }
                     }
                  }
                  _loc3_ = _loc3_.next;
               }
            }
            _loc6_ = _loc6_.next;
         }
         for(_loc2_ in this.containers)
         {
            delete this.containers[_loc2_];
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         this.nodes = param1.getNodeList(VerticalDepthNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(VerticalDepthNode);
         this.nodes = null;
      }
   }
}

