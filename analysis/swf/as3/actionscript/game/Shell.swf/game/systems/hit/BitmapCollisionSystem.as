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
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitData;
   import game.nodes.entity.collider.BitmapCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.systems.GameSystem;
   
   public class BitmapCollisionSystem extends GameSystem
   {
      
      private var _bitmapHitData:Dictionary;
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      public var canvas:Sprite;
      
      private var _wrapX:uint;
      
      public function BitmapCollisionSystem(param1:Dictionary, param2:uint)
      {
         super(BitmapCollisionNode,updateNode,null,null);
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
      
      private function updateNode(param1:BitmapCollisionNode, param2:Number) : void
      {
         var _loc4_:Motion = param1.motion;
         var _loc3_:Number = 0;
         if(_wrapX != 0)
         {
            _loc3_ -= Math.floor(_loc4_.x / _wrapX) * _wrapX;
         }
         var _loc6_:Number = _loc4_.totalVelocity.x;
         var _loc5_:Number = _loc4_.totalVelocity.y;
         if(param1.collider.addAccelerationToVelocityVector)
         {
            _loc6_ += _loc4_.acceleration.x;
            _loc5_ += _loc4_.acceleration.y;
         }
         checkHits(_loc4_.x + _loc3_,_loc4_.y,_loc6_ * param2,_loc5_ * param2,param1);
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _bitmapHitData = null;
         _hitAreaNode = null;
         _hitAreaNodes = null;
         param1.releaseNodeList(BitmapCollisionNode);
         param1.releaseNodeList(BitmapHitAreaNode);
         super.removeFromEngine(param1);
      }
      
      public function checkHits(param1:Number, param2:Number, param3:Number, param4:Number, param5:BitmapCollisionNode) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc10_:uint = 0;
         var _loc16_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc17_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc19_:Spatial = _hitAreaNode.spatial;
         var _loc12_:uint = _loc17_.getPixel(param1 * _loc19_.scale + _loc19_.x,param2 * _loc19_.scale + _loc19_.y);
         var _loc11_:HitData = _bitmapHitData[_loc12_];
         var _loc6_:BitmapCollider = param5.collider;
         var _loc15_:Boolean = false;
         if(_loc11_ != null)
         {
            _loc15_ = true;
            if(param5.validHit != null)
            {
               if(!param5.validHit.hitIds[_loc11_.id] && !param5.validHit.inverse || param5.validHit.hitIds[_loc11_.id] && param5.validHit.inverse)
               {
                  _loc15_ = false;
               }
            }
            if(_loc15_)
            {
               _loc6_.centerColor = _loc11_.color;
               _loc6_.centerHitX = param1;
               _loc6_.centerHitY = param2;
            }
         }
         if(param3 != 0 || param4 != 0)
         {
            _loc9_ = Math.sqrt(param3 * param3 + param4 * param4);
            _loc13_ = 0;
            _loc14_ = 0;
            _loc16_ = 0;
            _loc18_ = param3 / _loc9_;
            _loc20_ = param4 / _loc9_;
            if(param5.edge && param5.collider.useEdge)
            {
               _loc13_ = param5.edge.rectangle.right * _loc18_;
               _loc14_ = param5.edge.rectangle.bottom * _loc20_;
            }
            _loc10_ = 0;
            while(_loc10_ < _loc9_ + 1)
            {
               _loc8_ = param1 + _loc18_ * _loc10_ + _loc13_;
               _loc7_ = param2 + _loc20_ * _loc10_ + _loc14_;
               _loc12_ = _loc17_.getPixel(_loc8_ * _loc19_.scale + _loc19_.x,_loc7_ * _loc19_.scale + _loc19_.y);
               if(canvas != null)
               {
                  drawPoint(_loc8_,_loc7_);
               }
               _loc11_ = _bitmapHitData[_loc12_];
               if(_loc11_ != null)
               {
                  _loc15_ = true;
                  if(param5.validHit != null)
                  {
                     if(!param5.validHit.hitIds[_loc11_.id] && !param5.validHit.inverse || param5.validHit.hitIds[_loc11_.id] && param5.validHit.inverse)
                     {
                        _loc15_ = false;
                     }
                  }
                  if(_loc15_)
                  {
                     _loc6_.color = _loc11_.color;
                     _loc6_.hitX = _loc8_;
                     _loc6_.hitY = _loc7_;
                     _loc6_.ratioX = _loc18_;
                     _loc6_.ratioY = _loc20_;
                  }
                  return true;
               }
               _loc10_++;
            }
         }
         _loc6_.lastX = param1;
         _loc6_.lastY = param2;
         return false;
      }
      
      private function drawPoint(param1:Number, param2:Number) : void
      {
         canvas.graphics.lineStyle(4,255);
         canvas.graphics.moveTo(param1,param2);
         canvas.graphics.lineTo(param1 + 1,param2 + 1);
      }
   }
}

