package game.systems.ui
{
   import flash.geom.Rectangle;
   import game.components.ui.ScrollBox;
   import game.nodes.ui.ScrollBoxNode;
   import game.systems.GameSystem;
   
   public class ScrollBoxSystem extends GameSystem
   {
      
      public function ScrollBoxSystem()
      {
         super(ScrollBoxNode,updateNode);
      }
      
      private function updateNode(param1:ScrollBoxNode, param2:Number) : void
      {
         var _loc4_:Rectangle = null;
         var _loc5_:Rectangle = null;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc8_:ScrollBox = param1.scrollBox;
         if(!_loc8_.disable)
         {
            _loc4_ = _loc8_.min;
            _loc5_ = _loc8_.max;
            _loc3_ = _loc8_.container.mouseX;
            _loc7_ = _loc8_.container.mouseY;
            _loc6_ = Number(_loc8_.reverse ? -_loc8_.rate : _loc8_.rate);
            if(_loc8_.isHorizontal)
            {
               if(_loc4_.contains(_loc3_,_loc7_))
               {
                  _loc9_ = 1 - (_loc3_ - _loc4_.x) / _loc4_.width;
                  _loc8_.velocity = -_loc6_ * _loc9_;
               }
               else if(_loc5_.contains(_loc3_,_loc7_))
               {
                  _loc9_ = (_loc3_ - _loc5_.x) / _loc5_.width;
                  _loc8_.velocity = _loc6_ * _loc9_;
               }
               else
               {
                  _loc8_.velocity = 0;
               }
            }
            else if(_loc4_.contains(_loc3_,_loc7_))
            {
               _loc9_ = 1 - (_loc7_ - _loc4_.y) / _loc4_.height;
               _loc8_.velocity = -_loc6_ * _loc9_;
            }
            else if(_loc5_.contains(_loc3_,_loc7_))
            {
               _loc9_ = (_loc7_ - _loc5_.y) / _loc5_.height;
               _loc8_.velocity = _loc6_ * _loc9_;
            }
            else
            {
               _loc8_.velocity = 0;
            }
         }
         else
         {
            _loc8_.velocity = 0;
         }
      }
   }
}

