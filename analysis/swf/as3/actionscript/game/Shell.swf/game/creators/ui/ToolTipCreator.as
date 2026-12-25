package game.creators.ui
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.components.Tween;
   import flash.geom.Point;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.ui.FloatingToolTip;
   import game.components.ui.ToolTip;
   import game.components.ui.ToolTipActive;
   import game.util.EntityUtils;
   
   public class ToolTipCreator
   {
      
      public function ToolTipCreator()
      {
         super();
      }
      
      public static function create(param1:String, param2:Number, param3:Number, param4:String = null, param5:Point = null, param6:Number = 1.5) : Entity
      {
         var _loc12_:Entity = new Entity();
         var _loc8_:Display = new Display();
         var _loc11_:Spatial = new Spatial();
         var _loc9_:Number = param6;
         var _loc7_:Sleep = new Sleep();
         _loc7_.useEdgeForBounds = true;
         _loc11_.scaleX = _loc11_.scaleY = _loc9_;
         _loc11_.x = param2;
         _loc11_.y = param3;
         if(param5 != null)
         {
            _loc11_.x += param5.x;
            _loc11_.y += param5.y;
         }
         var _loc10_:ToolTip = new ToolTip();
         _loc10_.showing = false;
         _loc10_.viewedOnce = false;
         _loc10_.type = param1;
         _loc10_.label = param4;
         _loc12_.add(_loc7_);
         _loc12_.add(_loc8_);
         _loc12_.add(_loc11_);
         _loc12_.add(_loc10_);
         _loc12_.add(new ToolTipActive());
         _loc12_.add(new FloatingToolTip());
         _loc12_.add(new Tween());
         return _loc12_;
      }
      
      public static function addToEntity(param1:Entity, param2:String = "click", param3:String = null, param4:Point = null, param5:Boolean = true, param6:Number = 1.5) : Entity
      {
         var _loc8_:Display = null;
         var _loc10_:Spatial = null;
         var _loc9_:ToolTip = null;
         var _loc7_:SpatialOffset = null;
         var _loc11_:Entity = EntityUtils.getChildById(param1,"tooltip",false);
         if(_loc11_ == null)
         {
            _loc11_ = new Entity();
            _loc8_ = new Display();
            _loc10_ = param1.get(Spatial);
            _loc9_ = new ToolTip();
            _loc7_ = new SpatialOffset();
            _loc7_.scaleX = _loc7_.scaleY += param6 - _loc10_.scale;
            _loc9_.showing = false;
            _loc9_.viewedOnce = false;
            _loc9_.type = param2;
            _loc9_.label = param3;
            _loc11_.add(_loc8_);
            _loc11_.add(new Spatial());
            _loc11_.add(_loc9_);
            _loc11_.add(new FloatingToolTip());
            _loc11_.add(new FollowTarget(_loc10_,1,false));
            _loc11_.add(new ToolTipActive());
            _loc11_.add(new Id("tooltip"));
            _loc11_.add(_loc7_);
            _loc11_.add(new Tween());
            if(param4 != null)
            {
               _loc7_.x = param4.x;
               _loc7_.y = param4.y;
            }
            EntityUtils.addParentChild(_loc11_,param1,param5);
         }
         return _loc11_;
      }
      
      public static function removeFromEntity(param1:Entity) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Children = param1.get(Children);
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.children.length)
            {
               if(_loc2_.children[_loc3_].has(ToolTip))
               {
                  _loc2_.children[_loc3_].remove(ToolTip);
                  _loc2_.children[_loc3_].remove(FloatingToolTip);
                  _loc2_.children[_loc3_].remove(ToolTipActive);
                  param1.group.removeEntity(_loc2_.children[_loc3_]);
                  break;
               }
               _loc3_++;
            }
         }
         else if(param1.get(ToolTip))
         {
            param1.remove(ToolTip);
            param1.remove(ToolTipActive);
         }
      }
      
      public static function addUIRollover(param1:Entity, param2:String = null, param3:String = null) : ToolTip
      {
         if(param2 == null)
         {
            param2 = "click";
         }
         var _loc4_:ToolTip = new ToolTip();
         _loc4_.showing = false;
         _loc4_.viewedOnce = false;
         _loc4_.type = param2;
         _loc4_.label = param3;
         param1.add(_loc4_);
         param1.add(new ToolTipActive());
         return _loc4_;
      }
   }
}

