package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import com.greensock.easing.Linear;
   import engine.components.Spatial;
   import game.nodes.entity.character.PlayerNode;
   import game.nodes.ui.ToolTipNode;
   import game.ui.toolTips.ToolTipView;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class ToolTipSystem extends System
   {
      
      private static const VISIBILITY_RANGE:uint = 120000;
      
      private static const MINIMUM_RANGE:uint = 10000;
      
      private var _nodes:NodeList;
      
      private var _playerNodes:NodeList;
      
      private var _wait:Number = 0;
      
      private var _waitTime:Number = 10;
      
      public function ToolTipSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(ToolTipNode);
         _playerNodes = param1.getNodeList(PlayerNode);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc5_:PlayerNode = null;
         var _loc2_:Spatial = null;
         var _loc4_:Number = NaN;
         var _loc3_:ToolTipNode = null;
         if(_wait == 0)
         {
            _wait = _waitTime;
            _loc5_ = _playerNodes.head;
            if(_loc5_)
            {
               _loc2_ = _loc5_.spatial;
               _loc3_ = _nodes.head;
               while(_loc3_)
               {
                  if(EntityUtils.sleeping(_loc3_.entity))
                  {
                     if(_loc3_.display.displayObject != null)
                     {
                        if(_loc3_.tween.tweening)
                        {
                           _loc3_.tween.killAll();
                        }
                        _loc3_.display.alpha = 0;
                        _loc3_.display.displayObject.alpha = 0;
                        _loc3_.toolTip.showing = false;
                     }
                  }
                  else if(_loc3_.display.displayObject == null)
                  {
                     if(!_loc3_.toolTip.loadingAsset)
                     {
                        ToolTipView(super.group).loadToolTipAsset(_loc3_.entity);
                     }
                  }
                  else if(!_loc3_.toolTip.showing)
                  {
                     _loc4_ = GeomUtils.distSquared(_loc2_.x,_loc2_.y,_loc3_.spatial.x,_loc3_.spatial.y);
                     if(_loc4_ < 120000 && _loc4_ > 10000)
                     {
                        _loc3_.toolTip.showing = true;
                        _loc3_.tween.to(_loc3_.display,0.2,{
                           "alpha":1,
                           "ease":Linear.easeNone
                        });
                        _loc3_.tween.to(_loc3_.display,0.2,{
                           "delay":2.5,
                           "alpha":0,
                           "ease":Linear.easeNone
                        });
                     }
                     else
                     {
                        _loc3_.toolTip.showing = false;
                        _loc3_.tween.to(_loc3_.display,0.2,{
                           "alpha":0,
                           "ease":Linear.easeNone
                        });
                     }
                  }
                  _loc3_ = _loc3_.next;
               }
            }
         }
         else
         {
            _wait = _wait - 1;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ToolTipNode);
         param1.releaseNodeList(PlayerNode);
         _nodes = null;
         _playerNodes = null;
      }
   }
}

