package game.scene.template.topDown.boatScene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import game.managers.EntityPool;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class BoatWakeSystem extends GameSystem
   {
      
      private var _pool:EntityPool;
      
      private var _baseTime:Number = 0.016666666666666666;
      
      public function BoatWakeSystem(param1:EntityPool)
      {
         super(BoatWakeNode,updateNode);
         _pool = param1;
         super._defaultPriority = 15;
      }
      
      private function updateNode(param1:BoatWakeNode, param2:Number) : void
      {
         var _loc4_:Number = 1 - Math.min(1,param2 / _baseTime);
         param1.boatWake.waitTime += param2;
         var _loc5_:Number = (param1.motion.maxVelocity.length - param1.motion.velocity.length) / param1.motion.maxVelocity.length;
         _loc5_ = Math.max(0,_loc5_);
         var _loc3_:Number = param1.boatWake.baseWaitTime + param1.boatWake.motionBasedWaitTime * _loc5_ + _loc4_;
         if(param1.boatWake.waitTime > _loc3_)
         {
            param1.boatWake.waitTime = 0;
            addRipple(param1,_loc5_);
         }
      }
      
      private function addRipple(param1:BoatWakeNode, param2:Number) : void
      {
         var _loc5_:* = null;
         var _loc7_:Spatial = null;
         var _loc4_:* = null;
         var _loc6_:Display = null;
         var _loc8_:WaterRipple = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc9_:Entity = _pool.request("wake");
         if(_loc9_ == null)
         {
            _loc9_ = new Entity();
            _loc8_ = new WaterRipple();
            _loc7_ = new Spatial();
            _loc9_.add(_loc8_);
            _loc9_.add(_loc7_);
            EntityUtils.loadAndSetToDisplay(param1.boatWake.container,param1.boatWake.url,_loc9_,DisplayGroup(super.group));
            super.group.addEntity(_loc9_);
         }
         else
         {
            _loc6_ = _loc9_.get(Display);
            _loc7_ = _loc9_.get(Spatial);
            _loc8_ = _loc9_.get(WaterRipple);
            _loc9_.sleeping = false;
            _loc9_.ignoreGroupPause = true;
            _loc6_.displayObject.visible = false;
            _loc6_.alpha = 1;
            _loc3_ = _loc6_.displayObject.parent;
            _loc3_.setChildIndex(_loc6_.displayObject,_loc3_.numChildren - 1);
         }
         _loc8_.motionFactor = param2;
         _loc7_.x = param1.spatial.x;
         _loc7_.y = param1.spatial.y;
         _loc7_.rotation = param1.spatial.rotation;
         _loc7_.scaleX = param1.boatWake.rippleScaleX;
         _loc7_.scaleY = param1.boatWake.rippleScaleY;
      }
   }
}

