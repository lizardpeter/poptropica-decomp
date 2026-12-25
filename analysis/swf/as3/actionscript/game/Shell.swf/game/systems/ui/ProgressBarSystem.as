package game.systems.ui
{
   import ash.core.Engine;
   import flash.display.DisplayObjectContainer;
   import game.components.ui.ProgressBar;
   import game.nodes.ui.ProgressBarNode;
   import game.systems.GameSystem;
   
   public class ProgressBarSystem extends GameSystem
   {
      
      public function ProgressBarSystem()
      {
         super(ProgressBarNode,updateNode,nodeAdded);
      }
      
      private function nodeAdded(param1:ProgressBarNode) : void
      {
         var _loc3_:ProgressBar = param1.progressBar;
         var _loc2_:DisplayObjectContainer = param1.display.displayObject[_loc3_.barAsset];
         _loc3_.barMaxScaleX = _loc2_.scaleX;
         if(_loc2_.scaleX != _loc3_.barMaxScaleX * _loc3_.percent)
         {
            _loc2_.scaleX = _loc3_.barMaxScaleX * _loc3_.percent;
         }
      }
      
      private function updateNode(param1:ProgressBarNode, param2:Number) : void
      {
         var _loc6_:Number = NaN;
         var _loc4_:ProgressBar = param1.progressBar;
         var _loc3_:DisplayObjectContainer = param1.display.displayObject[_loc4_.barAsset];
         if(_loc4_.sourceComponent != null)
         {
            _loc6_ = Number(_loc4_.sourceComponent[_loc4_.sourceProperty]);
            _loc4_.percent = (_loc4_.range - _loc6_) / _loc4_.range;
         }
         if(_loc4_.percent > _loc4_.range)
         {
            _loc4_.percent = _loc4_.range;
         }
         else if(_loc4_.percent < 0)
         {
            _loc4_.percent = 0;
         }
         var _loc5_:Number = _loc4_.barMaxScaleX * _loc4_.percent;
         if(_loc3_.scaleX != _loc5_)
         {
            if(Math.abs(_loc3_.scaleX - _loc5_) > _loc4_.scaleRate)
            {
               if(_loc3_.scaleX > _loc5_)
               {
                  _loc3_.scaleX -= _loc4_.scaleRate;
               }
               else if(_loc3_.scaleX < _loc5_)
               {
                  _loc3_.scaleX += _loc4_.scaleRate;
               }
            }
            else
            {
               _loc3_.scaleX = _loc5_;
            }
            if(param1.display.alpha < 1)
            {
               param1.display.alpha += 0.1;
            }
         }
         else if(_loc4_.hideWhenInactive && param1.display.alpha > 0)
         {
            _loc4_.hideWaitTime += param2;
            if(_loc4_.hideWaitTime >= _loc4_.hideWait)
            {
               if(param1.display.alpha > 0)
               {
                  param1.display.alpha -= 0.1;
               }
               if(param1.display.alpha <= 0)
               {
                  _loc4_.hideWaitTime = 0;
               }
            }
            else if(param1.display.alpha < 1)
            {
               param1.display.alpha += 0.1;
            }
         }
         if(_loc4_.reset == true)
         {
            _loc3_.scaleX = 0;
            _loc4_.reset = false;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ProgressBarNode);
         super.removeFromEngine(param1);
      }
   }
}

