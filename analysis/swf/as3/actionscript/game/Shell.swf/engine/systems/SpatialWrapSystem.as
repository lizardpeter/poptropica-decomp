package engine.systems
{
   import ash.core.Engine;
   import engine.components.Spatial;
   import engine.components.SpatialWrap;
   import engine.nodes.SpatialWrapNode;
   import game.systems.GameSystem;
   
   public class SpatialWrapSystem extends GameSystem
   {
      
      public function SpatialWrapSystem()
      {
         super(SpatialWrapNode,updateNode);
      }
      
      public function updateNode(param1:SpatialWrapNode, param2:Number) : void
      {
         var _loc6_:SpatialWrap = null;
         var _loc4_:Spatial = null;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.spatial._invalidate)
         {
            _loc6_ = param1.spatialWrap;
            _loc4_ = param1.spatial;
            _loc5_ = _loc4_.x + param1.spatialOffset.x + _loc6_.x + super.group.shellApi.viewportWidth / 2;
            if(_loc5_ < -_loc4_.width)
            {
               _loc6_.x += _loc6_.wrapX;
            }
            else if(_loc5_ > _loc4_.width)
            {
               _loc6_.x -= _loc6_.wrapX;
               if(_loc6_.x < 0)
               {
                  _loc6_.x = 0;
               }
            }
            if(_loc6_.x != 0)
            {
               _loc4_.x += _loc6_.x;
            }
            _loc3_ = _loc4_.y + param1.spatialOffset.y + _loc6_.y + super.group.shellApi.viewportHeight / 2;
            if(_loc3_ > _loc4_.height)
            {
               _loc6_.y -= _loc6_.wrapY;
            }
            else if(_loc3_ < -_loc4_.height)
            {
               _loc6_.y += _loc6_.wrapY;
            }
            if(_loc6_.y != 0)
            {
               _loc4_.y += _loc6_.y;
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SpatialWrapNode);
         super.removeFromEngine(param1);
      }
   }
}

