package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.geom.Point;
   import game.components.audio.HitAudio;
   import game.components.hit.BounceWire;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitAudioData;
   import game.data.sound.SoundData;
   import game.nodes.entity.collider.BounceWireCollisionNode;
   import game.nodes.hit.BounceWireHitNode;
   import game.systems.GameSystem;
   import game.util.MotionUtils;
   
   public class BounceWireSystem extends GameSystem
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private var _hits:NodeList;
      
      public function BounceWireSystem()
      {
         super(BounceWireCollisionNode,updateNode,addNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(BounceWireHitNode);
      }
      
      private function updateNode(param1:BounceWireCollisionNode, param2:Number) : void
      {
         var _loc5_:BounceWireHitNode = null;
         var _loc4_:DisplayObject = null;
         var _loc6_:Motion = param1.motion;
         var _loc3_:Display = param1.display;
         if(!param1.collider.colliding)
         {
            _loc4_ = DisplayObjectContainer(param1.display.displayObject).getChildByName("colliderBottom");
            _loc5_ = _hits.head;
            while(_loc5_)
            {
               if(_loc6_.velocity.y > 0 && _loc5_.display.displayObject.hitTestObject(_loc4_))
               {
                  param1.currentHit.hit = _loc5_.entity;
                  playAudio(param1.entity);
                  param1.collider.colliding = true;
                  param1.collider.collider = _loc5_.entity;
                  updateWire(param1,_loc5_.entity);
                  break;
               }
               _loc5_ = _loc5_.next;
            }
         }
         else
         {
            updateWire(param1,param1.collider.collider);
         }
      }
      
      private function updateWire(param1:BounceWireCollisionNode, param2:Entity) : void
      {
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc7_:uint = 0;
         var _loc16_:DisplayObject = null;
         var _loc8_:uint = 0;
         var _loc17_:DisplayObject = null;
         var _loc15_:Motion = param1.motion;
         var _loc4_:Spatial = param1.spatial;
         var _loc13_:Edge = param1.edge;
         var _loc14_:Display = param1.display;
         var _loc10_:Spatial = param2.get(Spatial);
         var _loc5_:Display = param2.get(Display);
         var _loc11_:BounceWire = param2.get(BounceWire);
         var _loc12_:MovieClip = MovieClip(_loc5_.displayObject.getChildByName(_loc11_.hitChild));
         if(_loc14_.displayObject.hitTestObject(_loc12_))
         {
            param1.platformCollider.isHit = true;
            _loc6_ = -(_loc10_.x - _loc4_.x);
            _loc3_ = -(_loc10_.y - (_loc4_.y + _loc13_.rectangle.bottom));
            _loc9_ = param1.collider.spread;
            if(_loc15_.acceleration == null)
            {
               _loc15_.acceleration = new Point(0,0);
            }
            _loc15_.acceleration.y = -_loc3_ * _loc11_.tension * 100 - MotionUtils.GRAVITY;
            if(!isNaN(_loc11_.dampening))
            {
               _loc15_.acceleration.y *= 1 - _loc11_.dampening;
            }
            _loc12_.graphics.clear();
            _loc12_.graphics.lineStyle(_loc11_.lineSize,_loc11_.lineColor);
            _loc12_.graphics.beginFill(_loc11_.lineColor,0);
            _loc12_.graphics.moveTo(-_loc11_.radius,0);
            _loc12_.graphics.lineTo((_loc6_ - _loc9_ - _loc11_.radius) / 2,(_loc3_ + 2) / 2);
            _loc12_.graphics.curveTo(_loc6_ - _loc9_,_loc3_ + 2,_loc6_,_loc3_ + 2);
            _loc12_.graphics.curveTo(_loc6_ + _loc9_,_loc3_ + 2,(_loc6_ + _loc9_ + _loc11_.radius) / 2,(_loc3_ + 2) / 2);
            _loc12_.graphics.lineTo(_loc11_.radius,0);
            _loc12_.graphics.lineStyle(_loc11_.lineSize,_loc11_.lineColor,0);
            _loc12_.graphics.endFill();
            _loc7_ = 0;
            while(_loc7_ < _loc5_.displayObject.numChildren)
            {
               _loc16_ = _loc5_.displayObject.getChildAt(_loc7_);
               if(_loc16_ is MovieClip && _loc16_ != _loc12_)
               {
                  if(_loc16_.x < _loc6_)
                  {
                     _loc16_.y = _loc3_ * (_loc16_.x + _loc11_.radius) / (_loc6_ + _loc11_.radius);
                     _loc16_.rotation = Math.atan(_loc3_ / (_loc6_ + _loc11_.radius)) * 180 / 3.141592653589793;
                  }
                  else
                  {
                     _loc16_.y = _loc3_ * (_loc16_.x - _loc11_.radius) / (_loc6_ - _loc11_.radius);
                     _loc16_.rotation = Math.atan(_loc3_ / (_loc6_ - _loc11_.radius)) * 180 / 3.141592653589793;
                  }
               }
               _loc7_++;
            }
         }
         else
         {
            _loc12_.graphics.clear();
            _loc12_.graphics.lineStyle(_loc11_.lineSize,_loc11_.lineColor);
            _loc12_.graphics.moveTo(-_loc11_.radius,0);
            _loc12_.graphics.lineTo(_loc11_.radius,0);
            _loc8_ = 0;
            while(_loc8_ < _loc5_.displayObject.numChildren)
            {
               _loc17_ = _loc5_.displayObject.getChildAt(_loc8_);
               if(_loc17_ is MovieClip && _loc17_ != _loc12_)
               {
                  _loc17_.y = 0;
                  _loc17_.rotation = 0;
               }
               _loc8_++;
            }
            param1.currentHit.hit = param2;
            playImpact(param1.entity);
            param1.platformCollider.isHit = false;
            param1.collider.colliding = false;
            param1.collider.collider = null;
         }
      }
      
      private function playAudio(param1:Entity) : void
      {
         var _loc2_:HitAudio = param1.get(HitAudio);
         if(_loc2_ != null)
         {
            _loc2_.active = true;
            _loc2_.action = "wireBounce";
         }
      }
      
      private function playImpact(param1:Entity) : void
      {
         var _loc4_:SoundData = null;
         var _loc5_:Audio = null;
         var _loc3_:HitAudio = param1.get(HitAudio);
         var _loc2_:HitAudioData = _loc3_.hitEntity.get(HitAudioData);
         if(_loc2_ != null)
         {
            _loc4_ = _loc2_.currentActions["impact"];
            _loc5_ = param1.get(Audio);
            if(_loc5_ != null)
            {
               _loc5_.playFromSoundData(_loc4_);
            }
         }
      }
      
      private function addNode(param1:BounceWireCollisionNode) : void
      {
         var _loc4_:BounceWireHitNode = null;
         var _loc6_:MovieClip = null;
         var _loc5_:Number = param1.spatial.scaleX;
         var _loc3_:Number = param1.spatial.scaleY;
         var _loc2_:Shape = new Shape();
         _loc2_.name = "colliderBottom";
         param1.spatial.scaleX = param1.spatial.scaleY = 1;
         _loc2_.graphics.beginFill(13421772,0);
         _loc2_.graphics.drawRect(0,0,param1.spatial.width / 2,20);
         _loc2_.graphics.endFill();
         _loc2_.x = param1.edge.rectangle.left;
         _loc2_.y = param1.edge.rectangle.bottom;
         param1.spatial.scaleX = _loc5_;
         param1.spatial.scaleY = _loc3_;
         param1.display.displayObject.addChild(_loc2_);
         _loc4_ = _hits.head;
         while(_loc4_)
         {
            _loc6_ = MovieClip(_loc4_.display.displayObject.getChildByName(_loc4_.hit.hitChild));
            _loc6_.graphics.clear();
            _loc6_.graphics.lineStyle(_loc4_.hit.lineSize,_loc4_.hit.lineColor);
            _loc6_.graphics.moveTo(-_loc4_.hit.radius,0);
            _loc6_.graphics.lineTo(_loc4_.hit.radius,0);
            _loc4_ = _loc4_.next;
         }
      }
   }
}

