package game.systems.render
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import game.components.render.Reflection;
   import game.components.render.Reflective;
   import game.nodes.render.ReflectionNode;
   import game.nodes.render.ReflectiveNode;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   
   public class ReflectionSystem extends System
   {
      
      private var reflections:NodeList;
      
      private var reflectives:NodeList;
      
      public var sortWaitTime:Number;
      
      private var sortElapsedTime:Number = 0;
      
      public function ReflectionSystem(param1:Number = 0.5)
      {
         super();
         this.sortWaitTime = param1;
         this._defaultPriority = 93;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc10_:ReflectiveNode = null;
         var _loc3_:Reflective = null;
         var _loc6_:Bitmap = null;
         var _loc4_:BitmapData = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:ReflectionNode = null;
         var _loc5_:Reflection = null;
         var _loc7_:DisplayObject = null;
         var _loc11_:Point = null;
         this.sortElapsedTime += param1;
         if(this.sortElapsedTime >= this.sortWaitTime)
         {
            this.sortElapsedTime -= this.sortWaitTime;
            this.reflections.insertionSort(this.sortByIndex);
         }
         _loc10_ = this.reflectives.head;
         for(; _loc10_; _loc10_ = _loc10_.next)
         {
            if(EntityUtils.sleeping(_loc10_.entity))
            {
               continue;
            }
            _loc3_ = _loc10_.reflective;
            _loc3_.elapsedTime += param1;
            if(_loc3_.elapsedTime < _loc3_.waitTime)
            {
               continue;
            }
            _loc3_.elapsedTime = 0;
            _loc6_ = _loc10_.display.displayObject;
            _loc4_ = _loc6_.bitmapData;
            _loc4_.fillRect(_loc4_.rect,0);
            _loc8_ = _loc3_.offsetX;
            _loc9_ = _loc3_.offsetY;
            switch(_loc3_.surface)
            {
               case 0:
                  _loc2_ = this.reflections.tail;
                  while(_loc2_)
                  {
                     _loc5_ = _loc2_.reflection;
                     if(canDraw(_loc2_.entity,_loc5_,_loc3_))
                     {
                        _loc7_ = _loc2_.display.displayObject;
                        _loc11_ = DisplayUtils.localToLocal(_loc7_,_loc6_.parent);
                        this.draw(_loc7_,_loc5_,_loc4_,1,1,_loc11_.x - _loc6_.x + _loc8_,_loc11_.y - _loc6_.y + _loc9_);
                     }
                     _loc2_ = _loc2_.previous;
                  }
                  break;
               case 1:
                  _loc2_ = this.reflections.head;
                  while(_loc2_)
                  {
                     _loc5_ = _loc2_.reflection;
                     if(canDraw(_loc2_.entity,_loc5_,_loc3_))
                     {
                        _loc7_ = _loc2_.display.displayObject;
                        _loc11_ = DisplayUtils.localToLocal(_loc7_,_loc6_.parent);
                        this.draw(_loc7_,_loc5_,_loc4_,1,-1,_loc11_.x - _loc6_.x + _loc8_,_loc6_.y - _loc11_.y + _loc9_);
                     }
                     _loc2_ = _loc2_.next;
                  }
                  break;
               case 2:
                  _loc2_ = this.reflections.head;
                  while(_loc2_)
                  {
                     _loc5_ = _loc2_.reflection;
                     if(canDraw(_loc2_.entity,_loc5_,_loc3_))
                     {
                        _loc7_ = _loc2_.display.displayObject;
                        _loc11_ = DisplayUtils.localToLocal(_loc7_,_loc6_.parent);
                        this.draw(_loc7_,_loc5_,_loc4_,1,-1,_loc11_.x - _loc6_.x + _loc8_,_loc4_.height * 2 + (_loc6_.y - _loc11_.y) + _loc9_);
                     }
                     _loc2_ = _loc2_.next;
                  }
                  break;
               case 3:
                  _loc2_ = this.reflections.tail;
                  while(_loc2_)
                  {
                     _loc5_ = _loc2_.reflection;
                     if(canDraw(_loc2_.entity,_loc5_,_loc3_))
                     {
                        _loc7_ = _loc2_.display.displayObject;
                        _loc11_ = DisplayUtils.localToLocal(_loc7_,_loc6_.parent);
                        this.draw(_loc7_,_loc5_,_loc4_,-1,1,_loc4_.width * 2 - (_loc11_.x - _loc6_.x) + _loc8_,_loc11_.y - _loc6_.y + _loc9_);
                     }
                     _loc2_ = _loc2_.previous;
                  }
                  break;
               case 4:
                  _loc2_ = this.reflections.tail;
                  while(_loc2_)
                  {
                     _loc5_ = _loc2_.reflection;
                     if(this.canDraw(_loc2_.entity,_loc5_,_loc3_))
                     {
                        _loc7_ = _loc2_.display.displayObject;
                        _loc11_ = DisplayUtils.localToLocal(_loc7_,_loc6_.parent);
                        this.draw(_loc7_,_loc5_,_loc4_,-1,1,_loc6_.x - _loc11_.x + _loc8_,_loc11_.y - _loc6_.y + _loc9_);
                     }
                     _loc2_ = _loc2_.previous;
                  }
            }
         }
      }
      
      private function canDraw(param1:Entity, param2:Reflection, param3:Reflective) : Boolean
      {
         if(EntityUtils.sleeping(param1))
         {
            return false;
         }
         if(!param2.types[param3.type])
         {
            return false;
         }
         return true;
      }
      
      private function draw(param1:DisplayObject, param2:Reflection, param3:BitmapData, param4:int, param5:int, param6:Number, param7:Number) : void
      {
         var _loc8_:Matrix = param1.transform.matrix;
         _loc8_.scale(param4,param5);
         _loc8_.tx = param6;
         _loc8_.ty = param7;
         param3.draw(param1,_loc8_,param2.colorTransform,param2.blendMode,param2.clipRect);
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         this.reflections = param1.getNodeList(ReflectionNode);
         this.reflectives = param1.getNodeList(ReflectiveNode);
         this.reflections.insertionSort(this.sortByIndex);
         this.reflections.nodeAdded.add(this.reflectionNodeAdded);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ReflectionNode);
         param1.releaseNodeList(ReflectiveNode);
         this.reflections = null;
         this.reflectives = null;
      }
      
      private function reflectionNodeAdded(param1:ReflectionNode) : void
      {
         this.reflections.insertionSort(this.sortByIndex);
      }
      
      private function sortByIndex(param1:ReflectionNode, param2:ReflectionNode) : Number
      {
         var _loc3_:int = int(param1.display.displayObject.parent.getChildIndex(param1.display.displayObject));
         var _loc4_:int = int(param2.display.displayObject.parent.getChildIndex(param2.display.displayObject));
         return _loc3_ > _loc4_ ? -1 : 1;
      }
   }
}

