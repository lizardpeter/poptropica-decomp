package game.systems.entity
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.nodes.entity.FollowClipInTimelineNode;
   import game.systems.GameSystem;
   
   public class FollowClipInTimelineSystem extends GameSystem
   {
      
      public function FollowClipInTimelineSystem()
      {
         super(FollowClipInTimelineNode,updateNode);
      }
      
      private function updateNode(param1:FollowClipInTimelineNode, param2:Number) : void
      {
         var _loc8_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         if(param1.followClip.clip == null)
         {
            return;
         }
         var _loc4_:Spatial = param1.followClip.parent;
         var _loc7_:Point = new Point();
         var _loc9_:Point = new Point(1,1);
         if(_loc4_ != null)
         {
            _loc7_.x = _loc4_.x;
            _loc7_.y = _loc4_.y;
            _loc9_.x = _loc4_.scaleX;
            _loc9_.y = _loc4_.scaleY;
         }
         if(param1.followClip.followRotation)
         {
            _loc8_ = param1.followClip.clip.rotation + param1.followClip.rotationOffset;
            _loc3_ = 0;
            if(_loc4_ != null)
            {
               _loc3_ = _loc4_.rotation;
            }
            param1.spatial.rotation = _loc8_ + _loc3_;
            _loc5_ = rotatePoint(new Point(param1.followClip.clip.x,param1.followClip.clip.y),_loc3_);
            _loc6_ = rotatePoint(param1.followClip.offSet,_loc8_ + _loc3_);
            param1.spatial.x = _loc7_.x + _loc5_.x + _loc6_.x;
            param1.spatial.y = _loc7_.y + _loc5_.y + _loc6_.y;
         }
         else
         {
            param1.spatial.x = _loc7_.x + (param1.followClip.clip.x + param1.followClip.offSet.x) * _loc9_.x;
            param1.spatial.y = _loc7_.y + (param1.followClip.clip.y + param1.followClip.offSet.y) * _loc9_.y;
         }
      }
      
      private function rotatePoint(param1:Point, param2:Number) : Point
      {
         var _loc4_:Point = new Point();
         var _loc3_:Number = param2 * 3.141592653589793 / 180;
         _loc4_.x = Math.cos(_loc3_) * param1.x - Math.sin(_loc3_) * param1.y;
         _loc4_.y = Math.cos(_loc3_) * param1.y + Math.sin(_loc3_) * param1.x;
         return _loc4_;
      }
   }
}

