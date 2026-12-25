package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.collider.BitmapCollider;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitData;
   import game.nodes.entity.collider.BitmapPlatformCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.systems.GameSystem;
   
   public class BitmapPlatformCollisionSystem extends GameSystem
   {
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      private var _bitmapHitData:Dictionary;
      
      private var _wrapX:uint;
      
      public var canvas:Sprite;
      
      public function BitmapPlatformCollisionSystem(param1:Dictionary, param2:uint)
      {
         super(BitmapPlatformCollisionNode,updateNode);
         _bitmapHitData = param1;
         _wrapX = param2;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function update(param1:Number) : void
      {
         if(canvas != null)
         {
            canvas.graphics.clear();
         }
         if(_hitAreaNode == null)
         {
            _hitAreaNode = _hitAreaNodes.head;
         }
         else
         {
            super.update(param1);
         }
      }
      
      private function updateNode(param1:BitmapPlatformCollisionNode, param2:Number) : void
      {
         var _loc6_:Motion = null;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:Edge = null;
         if(param1.bouncePlatformCollider || param1.platformCollider)
         {
            param1.bitmapCollider.platformColor = 0;
            param1.bitmapCollider.platformHitX = NaN;
            param1.bitmapCollider.platformHitY = NaN;
            _loc3_ = 0;
            _loc5_ = 0;
            _loc4_ = param1.edge;
            _loc6_ = param1.motion;
            if(_wrapX != 0)
            {
               _loc3_ -= Math.floor(_loc6_.x / _wrapX) * _wrapX;
            }
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_.rectangle.bottom;
            }
            checkHits(_loc6_.x,_loc6_.y,_loc6_.totalVelocity.x * param2,_loc6_.totalVelocity.y * param2,param1,_loc3_,_loc5_);
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _hitAreaNode = null;
         _hitAreaNodes = null;
         _bitmapHitData = null;
         canvas = null;
         systemManager.releaseNodeList(BitmapHitAreaNode);
         param1.releaseNodeList(BitmapPlatformCollisionNode);
         super.removeFromEngine(param1);
      }
      
      private function checkHits(param1:Number, param2:Number, param3:Number, param4:Number, param5:BitmapPlatformCollisionNode, param6:Number = 0, param7:Number = 0) : void
      {
         var _loc11_:Number = NaN;
         var _loc14_:HitData = null;
         var _loc13_:int = 0;
         var _loc18_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc19_:Spatial = _hitAreaNode.spatial;
         var _loc20_:uint = 10;
         var _loc16_:uint = 5 + _loc20_;
         var _loc9_:Number = param1 + param6;
         var _loc10_:Number = param2 + param7 + _loc20_;
         var _loc12_:Number = _loc16_ + (Math.abs(param3) + param4);
         var _loc15_:uint = 0;
         var _loc8_:BitmapCollider = param5.bitmapCollider;
         var _loc17_:Boolean = false;
         _loc13_ = _loc12_;
         while(_loc13_ > -1)
         {
            _loc11_ = _loc10_ - _loc13_;
            _loc15_ = _loc18_.getPixel(_loc9_ * _loc19_.scale + _loc19_.x,_loc11_ * _loc19_.scale + _loc19_.y);
            if(canvas != null)
            {
               drawPoint(_loc9_,_loc11_,_loc15_);
            }
            if(_loc15_ != 0)
            {
               _loc14_ = _bitmapHitData[_loc15_];
               if(_loc14_ != null)
               {
                  _loc17_ = true;
                  if(param5.validHit != null)
                  {
                     if(!param5.validHit.hitIds[_loc14_.id] && !param5.validHit.inverse || param5.validHit.hitIds[_loc14_.id] && param5.validHit.inverse)
                     {
                        _loc17_ = false;
                     }
                  }
                  if(_loc17_)
                  {
                     _loc8_.platformColor = _loc15_;
                     _loc8_.platformHitX = _loc9_ - param6;
                     _loc8_.platformHitY = _loc11_ - param7;
                     return;
                  }
               }
            }
            _loc13_--;
         }
      }
      
      private function drawPoint(param1:Number, param2:Number, param3:uint = 16711680) : void
      {
         canvas.graphics.lineStyle(4,param3);
         canvas.graphics.moveTo(param1,param2);
         canvas.graphics.lineTo(param1 + 1,param2 + 1);
      }
   }
}

