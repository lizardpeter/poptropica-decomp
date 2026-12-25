package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.collider.BitmapCollider;
   import game.components.hit.BitmapHitArea;
   import game.components.hit.Radial;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.RadialCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.nodes.hit.RadialBitmapHitNode;
   import game.nodes.hit.RadialHitNode;
   import game.systems.GameSystem;
   import game.util.ColorUtil;
   import game.util.EntityUtils;
   
   public class RadialHitSystem extends GameSystem
   {
      
      public var canvas:Sprite;
      
      public var colors:Vector.<Vector.<uint>>;
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      private var _bitmapHits:NodeList;
      
      private var _lineCounter:int = 0;
      
      private var _lines:Array;
      
      private var _hits:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function RadialHitSystem()
      {
         super(RadialCollisionNode,updateNode,nodeAdded,null);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function nodeAdded(param1:RadialCollisionNode) : void
      {
         param1.bitmapCollider.lastRadialX = param1.motion.x;
         param1.bitmapCollider.lastRadialY = param1.motion.y;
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
      
      private function updateNode(param1:RadialCollisionNode, param2:Number) : void
      {
         var _loc6_:RadialBitmapHitNode = null;
         var _loc7_:RadialHitNode = null;
         var _loc3_:Display = null;
         var _loc5_:Motion = param1.motion;
         var _loc8_:BitmapCollider = param1.bitmapCollider;
         var _loc4_:Boolean = false;
         param1.collider.isHit = true;
         if(_loc8_.color != 0)
         {
            _loc6_ = _bitmapHits.head;
            while(_loc6_)
            {
               if(_loc8_.color == _loc6_.bitmapHit.color)
               {
                  reactToBitmapCollision(param1,_loc6_,param2);
                  param1.currentHit.hit = _loc6_.entity;
                  EntityUtils.playAudioAction(param1.hitAudio,_loc6_.hitAudioData);
                  _loc4_ = true;
                  return;
               }
               _loc6_ = _loc6_.next;
            }
         }
         _loc8_.lastRadialX = param1.motion.x;
         _loc8_.lastRadialY = param1.motion.y;
         _loc7_ = _hits.head;
         for(; _loc7_; _loc7_ = _loc7_.next)
         {
            if(!EntityUtils.sleeping(_loc7_.entity))
            {
               if(param1.validHit != null)
               {
                  if(_loc7_.id != null)
                  {
                     if(!param1.validHit.hitIds[_loc7_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc7_.id.id] && param1.validHit.inverse)
                     {
                        continue;
                     }
                  }
               }
               _loc3_ = _loc7_.display;
               if(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(param1.motion.x),_shellApi.offsetY(param1.motion.y),true))
               {
                  reactToCollision(param1,_loc7_);
                  param1.currentHit.hit = _loc7_.entity;
                  EntityUtils.playAudioAction(param1.hitAudio,_loc7_.hitAudioData);
                  return;
               }
            }
         }
         param1.collider.isHit = false;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _bitmapHits = param1.getNodeList(RadialBitmapHitNode);
         _hits = param1.getNodeList(RadialHitNode);
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _hitAreaNode = null;
         _hitAreaNodes = null;
         _bitmapHits = null;
         _hits = null;
         param1.releaseNodeList(RadialCollisionNode);
         param1.releaseNodeList(RadialBitmapHitNode);
         param1.releaseNodeList(RadialHitNode);
         param1.releaseNodeList(BitmapHitAreaNode);
         super.removeFromEngine(param1);
      }
      
      private function reactToBitmapCollision(param1:RadialCollisionNode, param2:RadialBitmapHitNode, param3:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc14_:Motion = param1.motion;
         var _loc24_:BitmapCollider = param1.bitmapCollider;
         var _loc9_:Radial = param2.hit;
         var _loc17_:Point = _loc14_.velocity;
         var _loc10_:Number = -1;
         var _loc15_:Number = _loc24_.hitX + _loc24_.ratioX * _loc10_;
         var _loc16_:Number = _loc24_.hitY + _loc24_.ratioY * _loc10_;
         var _loc25_:Number = _loc24_.hitX + _loc24_.ratioX * -_loc10_;
         var _loc12_:Number = _loc24_.hitY + _loc24_.ratioY * -_loc10_;
         var _loc21_:Boolean = true;
         var _loc23_:Boolean = false;
         var _loc22_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc13_:Spatial = _hitAreaNode.spatial;
         while(_loc21_)
         {
            if(_loc10_ < -10)
            {
               _loc23_ = true;
               break;
            }
            _loc10_--;
            _loc21_ = true;
            if(_loc22_.getPixel(_loc15_ * _loc13_.scale + _loc13_.x,_loc16_ * _loc13_.scale + _loc13_.y) == _loc24_.color)
            {
               _loc15_ = _loc24_.hitX + _loc24_.ratioX * _loc10_;
               _loc16_ = _loc24_.hitY + _loc24_.ratioY * _loc10_;
            }
            else
            {
               _loc21_ = false;
            }
            if(_loc21_)
            {
               if(_loc22_.getPixel(_loc25_ * _loc13_.scale + _loc13_.x,_loc12_ * _loc13_.scale + _loc13_.y) == _loc24_.color)
               {
                  _loc25_ = _loc24_.hitX + _loc24_.ratioX * -_loc10_;
                  _loc12_ = _loc24_.hitY + _loc24_.ratioY * -_loc10_;
               }
               else
               {
                  _loc21_ = false;
                  _loc15_ = _loc25_;
                  _loc16_ = _loc12_;
               }
            }
         }
         if(_loc23_)
         {
            _loc14_.zeroAcceleration();
            _loc14_.x = _loc24_.lastRadialX;
            _loc14_.y = _loc24_.lastRadialY;
         }
         else
         {
            _loc5_ = _loc15_ - _loc24_.hitX;
            _loc6_ = _loc16_ - _loc24_.hitY;
            _loc24_.hitX = _loc15_;
            _loc24_.hitY = _loc16_;
            _loc14_.x += _loc5_;
            _loc14_.y += _loc6_;
            _loc24_.lastRadialX = _loc14_.x;
            _loc24_.lastRadialY = _loc14_.y;
         }
         var _loc7_:Number = getCollisionAngle(_loc24_.hitX,_loc24_.hitY,_loc22_,_loc24_.color);
         var _loc11_:Number = Math.cos(_loc7_);
         var _loc4_:Number = Math.sin(_loc7_);
         var _loc19_:Number = _loc17_.x;
         var _loc18_:Number = _loc17_.y;
         var _loc20_:Number = _loc11_ * _loc19_ + _loc4_ * _loc18_;
         var _loc8_:Number = _loc11_ * _loc18_ - _loc4_ * _loc19_;
         _loc8_ = _loc8_ * -(_loc9_.rebound + param1.collider.rebound);
         _loc17_.x = _loc11_ * _loc20_ - _loc4_ * _loc8_;
         _loc17_.y = _loc11_ * _loc8_ + _loc4_ * _loc20_;
         param1.collider.angle = _loc7_;
         if(canvas != null)
         {
            drawLine(_loc24_.hitX,_loc24_.hitY,180 * _loc7_ / 3.141592653589793);
         }
      }
      
      private function getCollisionAngle(param1:Number, param2:Number, param3:BitmapData, param4:uint) : Number
      {
         var _loc13_:Number = 0;
         var _loc14_:BitmapHitArea = _hitAreaNode.bitmapHitArea;
         var _loc11_:Number = param1 + _loc14_.hitTestRadius * Math.cos(_loc13_);
         var _loc12_:Number = param2 + _loc14_.hitTestRadius * Math.sin(_loc13_);
         var _loc9_:Boolean = isRadialHit(_loc11_,_loc12_);
         var _loc10_:Number = 0;
         var _loc5_:Number = 0;
         var _loc7_:Number = 0;
         var _loc8_:Number = 0;
         var _loc6_:Number = 0;
         while(_loc13_ < 2 * 3.141592653589793)
         {
            _loc13_ += 2 * 3.141592653589793 / _loc14_.hitTestRadialSteps;
            _loc11_ = param1 + _loc14_.hitTestRadius * Math.cos(_loc13_);
            _loc12_ = param2 + _loc14_.hitTestRadius * Math.sin(_loc13_);
            if(_loc9_ != isRadialHit(_loc11_,_loc12_))
            {
               _loc9_ = !_loc9_;
               if(++_loc10_ > 2)
               {
                  break;
               }
               if(_loc10_ > 1)
               {
                  _loc8_ = _loc11_;
                  _loc6_ = _loc12_;
               }
               else
               {
                  _loc5_ = _loc11_;
                  _loc7_ = _loc12_;
               }
            }
         }
         return Math.atan2(_loc6_ - _loc7_,_loc8_ - _loc5_);
      }
      
      private function reactToCollision(param1:RadialCollisionNode, param2:RadialHitNode) : void
      {
         var _loc8_:Number = param2.spatial.rotation * 3.141592653589793 / 180;
         var _loc6_:Number = Math.cos(_loc8_);
         var _loc9_:Number = Math.sin(_loc8_);
         var _loc11_:Point = param1.motion.velocity;
         var _loc10_:Number = param1.motion.x - param2.spatial.x;
         var _loc7_:Number = param1.motion.y - param2.spatial.y;
         var _loc5_:Point = new Point();
         rotate(_loc5_,_loc10_,_loc7_,_loc9_,_loc6_,true);
         var _loc3_:Point = new Point();
         rotate(_loc3_,_loc11_.x,_loc11_.y,_loc9_,_loc6_,true);
         var _loc4_:Number = param2.hit.height;
         if(_loc5_.y < 0 && _loc3_.y >= 0)
         {
            _loc5_.y = -_loc4_;
         }
         else
         {
            if(!(_loc5_.y > 0 && _loc3_.y <= 0))
            {
               return;
            }
            _loc5_.y = _loc4_;
         }
         _loc3_.y *= -(param2.hit.rebound + param1.collider.rebound);
         rotate(_loc11_,_loc3_.x,_loc3_.y,_loc9_,_loc6_);
         _loc10_ = _loc6_ * _loc5_.x - _loc9_ * _loc5_.y;
         _loc7_ = _loc6_ * _loc5_.y + _loc9_ * _loc5_.x;
         param1.motion.x = param2.spatial.x + _loc10_;
         param1.motion.y = param2.spatial.y + _loc7_;
      }
      
      private function rotate(param1:*, param2:Number, param3:Number, param4:Number, param5:Number, param6:Boolean = false) : *
      {
         if(param6)
         {
            param1.x = param2 * param5 + param3 * param4;
            param1.y = param3 * param5 - param2 * param4;
         }
         else
         {
            param1.x = param2 * param5 - param3 * param4;
            param1.y = param3 * param5 + param2 * param4;
         }
         return param1;
      }
      
      private function drawLine(param1:Number, param2:Number, param3:Number) : void
      {
         if(_lines == null)
         {
            _lines = [];
         }
         if(_lines[_lineCounter])
         {
            canvas.removeChild(_lines[_lineCounter]);
         }
         var _loc4_:Sprite = new Sprite();
         _loc4_.x = param1;
         _loc4_.y = param2;
         _loc4_.rotation = param3;
         _loc4_.graphics.lineStyle(2,16711680);
         _loc4_.graphics.moveTo(-10,0);
         _loc4_.graphics.lineTo(10,0);
         canvas.addChild(_loc4_);
         _lines[_lineCounter] = _loc4_;
         _lineCounter = _lineCounter + 1;
         if(_lineCounter > 10)
         {
            _lineCounter = 0;
         }
      }
      
      private function drawPoint(param1:Number, param2:Number) : void
      {
         canvas.graphics.lineStyle(4,255);
         canvas.graphics.moveTo(param1,param2);
         canvas.graphics.lineTo(param1 + 1,param2 + 1);
      }
      
      private function isRadialHit(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:RadialBitmapHitNode = null;
         var _loc4_:uint = 0;
         var _loc5_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc6_:Spatial = _hitAreaNode.spatial;
         var _loc7_:uint = _loc5_.getPixel(param1 * _loc6_.scale + _loc6_.x,param2 * _loc6_.scale + _loc6_.y);
         if(_loc7_ != 0)
         {
            if(this.colors)
            {
               _loc4_ = ColorUtil.rgbVectorToHex(ColorUtil.getClosestColor(ColorUtil.hexToRgb(_loc7_),this.colors));
            }
            else
            {
               _loc4_ = _loc7_;
            }
            _loc3_ = _bitmapHits.head;
            while(_loc3_)
            {
               if(_loc4_ == _loc3_.bitmapHit.color)
               {
                  return true;
               }
               _loc3_ = _loc3_.next;
            }
         }
         return false;
      }
   }
}

