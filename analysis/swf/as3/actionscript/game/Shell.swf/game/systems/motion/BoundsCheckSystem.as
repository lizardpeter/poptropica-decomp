package game.systems.motion
{
   import ash.core.Engine;
   import engine.components.MotionBounds;
   import flash.geom.Rectangle;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.BoundsCheckNode;
   import game.systems.GameSystem;
   
   public class BoundsCheckSystem extends GameSystem
   {
      
      public function BoundsCheckSystem()
      {
         super(BoundsCheckNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 15;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(BoundsCheckNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:BoundsCheckNode, param2:Number) : void
      {
         var _loc7_:MotionBounds = param1.bounds;
         var _loc8_:Rectangle = _loc7_.box;
         var _loc10_:* = param1.spatial;
         var _loc4_:Number = 0;
         var _loc6_:Number = 0;
         var _loc5_:Number = 0;
         var _loc9_:Number = 0;
         var _loc3_:Edge = param1.edge;
         if(param1.motion)
         {
            _loc10_ = param1.motion;
         }
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.rectangle.top;
            _loc6_ = _loc3_.rectangle.bottom;
            _loc5_ = _loc3_.rectangle.left;
            _loc9_ = _loc3_.rectangle.right;
         }
         _loc7_.right = false;
         _loc7_.left = false;
         _loc7_.bottom = false;
         _loc7_.top = false;
         if(_loc10_.x + _loc9_ >= _loc8_.right)
         {
            if(_loc7_.reposition)
            {
               _loc10_.x = _loc8_.right - _loc9_;
            }
            _loc7_.right = true;
         }
         else if(_loc10_.x + _loc5_ <= _loc8_.x)
         {
            if(_loc7_.reposition)
            {
               _loc10_.x = _loc8_.left - _loc5_;
            }
            _loc7_.left = true;
         }
         if(_loc10_.y + _loc6_ >= _loc8_.bottom)
         {
            if(_loc7_.reposition)
            {
               _loc10_.y = _loc8_.bottom - _loc6_;
            }
            _loc7_.bottom = true;
         }
         else if(_loc10_.y + _loc4_ <= _loc8_.y)
         {
            if(_loc7_.reposition)
            {
               _loc10_.y = _loc8_.top - _loc4_;
            }
            _loc7_.top = true;
         }
      }
   }
}

