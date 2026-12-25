package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.ui.HUDIcon;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.ui.HUDIconNode;
   import game.util.MotionUtils;
   import org.osflash.signals.Signal;
   
   public class HUDIconSystem extends System
   {
      
      private const NOMINAL_FRAME_DURATION:Number = 0.01666666;
      
      public var onComplete:Signal;
      
      private var _nodes:NodeList;
      
      private var _iconNum:uint;
      
      private var _active:Boolean = false;
      
      public var spillFlag:Boolean;
      
      public function HUDIconSystem()
      {
         super();
         onComplete = new Signal();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function get isActive() : Boolean
      {
         return _active;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(HUDIconNode);
         reset();
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         onComplete.removeAll();
         param1.releaseNodeList(HUDIconNode);
         _nodes = null;
      }
      
      public function reset() : void
      {
         spillFlag = true;
         this.onComplete.removeAll();
      }
      
      public function reverse() : void
      {
         spillFlag = !spillFlag;
      }
      
      public function start() : void
      {
         _active = true;
      }
      
      override public function update(param1:Number) : void
      {
         if(_active)
         {
            if(spillFlag)
            {
               spill();
            }
            else
            {
               retract();
            }
         }
      }
      
      private function spill() : void
      {
         var _loc2_:HUDIcon = null;
         var _loc5_:Spatial = null;
         var _loc3_:Motion = null;
         var _loc1_:HUDIconNode = null;
         var _loc4_:Boolean = true;
         _loc1_ = _nodes.head;
         while(null != _loc1_)
         {
            _loc2_ = _loc1_.icon;
            _loc5_ = _loc1_.spatial;
            _loc3_ = _loc1_.motion;
            if(_loc5_.x != _loc2_.targetX)
            {
               if(!_loc2_.isSpillStart)
               {
                  _loc3_.zeroMotion();
                  _loc2_.isSpillStart = true;
                  _loc2_.isRetractStart = false;
                  _loc5_.scale = 0.3;
                  _loc3_.velocity.y = _loc2_.vyStart;
               }
               _loc3_.velocity.x = (_loc2_.targetX - _loc5_.x) * 3;
               _loc3_.acceleration.y = MotionUtils.GRAVITY;
               if(_loc3_.y > _loc2_.ground)
               {
                  _loc5_.y = _loc2_.ground;
                  _loc3_.velocity.y = -_loc3_.velocity.y * 0.85;
               }
               if(_loc5_.scale < 1)
               {
                  _loc5_.scale += (1 - _loc5_.scale) / 8;
               }
               if(Math.abs(_loc5_.x - _loc2_.targetX) < 1)
               {
                  _loc3_.zeroMotion();
                  _loc5_.x = _loc2_.targetX;
                  _loc5_.y = _loc2_.ground;
                  _loc5_.scale = 1;
                  _loc2_.isSpillStart = false;
               }
               else
               {
                  _loc4_ = false;
               }
            }
            _loc1_ = _loc1_.next;
         }
         if(_loc4_)
         {
            complete();
         }
      }
      
      private function retract() : void
      {
         var _loc2_:HUDIcon = null;
         var _loc6_:Spatial = null;
         var _loc3_:Motion = null;
         var _loc1_:HUDIconNode = null;
         var _loc4_:Number = NaN;
         var _loc5_:Boolean = true;
         _loc1_ = _nodes.head;
         while(null != _loc1_)
         {
            _loc2_ = _loc1_.icon;
            _loc6_ = _loc1_.spatial;
            _loc3_ = _loc1_.motion;
            if(!_loc2_.isRetractStart)
            {
               _loc2_.isRetractStart = true;
               _loc2_.isSpillStart = false;
               _loc3_.zeroMotion();
               _loc3_.velocity.x = 0;
            }
            if(_loc6_.x != _loc2_.startX)
            {
               _loc3_.acceleration.x = _loc2_.retractYAccel;
               if(_loc6_.scale > 0.3)
               {
                  _loc6_.scale -= (1 - (_loc2_.startX - _loc3_.x) / _loc2_.maxDeltaX) * 0.03;
               }
               else
               {
                  _loc6_.scale = 0.3;
               }
               if(_loc3_.y != _loc2_.ground)
               {
                  _loc4_ = _loc2_.ground - _loc3_.y;
                  if(_loc4_ > 0.5)
                  {
                     _loc3_.y += _loc4_ * 0.2;
                  }
                  else
                  {
                     _loc6_.y = _loc2_.ground;
                  }
               }
               if(_loc3_.x >= _loc2_.startX)
               {
                  _loc3_.zeroMotion();
                  _loc6_.x = _loc2_.startX;
                  _loc6_.y = _loc2_.ground;
                  _loc1_.display.visible = false;
                  _loc2_.isRetractStart = false;
               }
               else
               {
                  _loc5_ = false;
               }
            }
            _loc1_ = _loc1_.next;
         }
         if(_loc5_)
         {
            complete();
         }
      }
      
      private function complete() : void
      {
         reverse();
         _active = false;
         onComplete.dispatch();
      }
   }
}

