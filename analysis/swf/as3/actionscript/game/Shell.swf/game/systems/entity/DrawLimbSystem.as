package game.systems.entity
{
   import ash.core.Engine;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.character.DrawLimb;
   import game.components.render.Line;
   import game.data.character.part.ColorAspectData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.DrawLimbNode;
   import game.systems.GameSystem;
   import game.util.ColorUtil;
   
   public class DrawLimbSystem extends GameSystem
   {
      
      public var redrawnThreshold:int = 4;
      
      public const THRESHOLD_DEFAULT:int = 4;
      
      public function DrawLimbSystem()
      {
         super(DrawLimbNode,updateNode);
         super._defaultPriority = 92;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(DrawLimbNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:DrawLimbNode, param2:Number) : void
      {
         var _loc15_:Number = NaN;
         var _loc6_:DrawLimb = param1.drawLimb;
         var _loc16_:Spatial = param1.spatial;
         var _loc3_:Number = _loc6_.leader.x - _loc16_.x;
         var _loc4_:Number = _loc6_.leader.y - _loc16_.y;
         var _loc18_:ColorAspectData = param1.colorSet.getColorAspectLast();
         if(!_loc18_)
         {
            return;
         }
         var _loc17_:Number = _loc18_.getAdjustedColor();
         var _loc13_:Spatial = param1.parent.parent.get(Spatial);
         var _loc9_:Number = redrawnThreshold * (0.36 / _loc13_.scaleY);
         if(Math.abs(_loc6_.previousDistX - _loc3_) < _loc9_ && Math.abs(_loc6_.previousDistY - _loc4_) < _loc9_ && _loc6_.previousColor == _loc17_)
         {
            return;
         }
         _loc6_.previousDistX = _loc3_;
         _loc6_.previousDistY = _loc4_;
         _loc6_.previousColor = _loc17_;
         var _loc12_:Number = Math.atan(_loc4_ / _loc3_);
         _loc12_ = _loc12_ + 3.141592653589793;
         if(_loc3_ < 0)
         {
            _loc12_ += 3.141592653589793;
         }
         var _loc5_:Number = Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
         if(_loc5_ < _loc6_.maxDist)
         {
            _loc15_ = 3.141592653589793 / 2 * ((_loc6_.maxDist - _loc5_) / _loc6_.maxDist);
            _loc12_ += _loc6_.isBendForward ? _loc15_ : -_loc15_;
         }
         var _loc10_:Number = _loc6_.offset * Math.cos(_loc12_);
         var _loc14_:Number = _loc6_.offset * Math.sin(_loc12_);
         var _loc8_:Display = param1.display;
         var _loc7_:Line = param1.line;
         if(_loc8_.displayObject is MovieClip)
         {
            if(_loc6_.pose)
            {
               ColorUtil.colorize(_loc8_.displayObject,_loc17_);
               return;
            }
            _loc8_.swapDisplayObject(new Sprite());
         }
         var _loc11_:Graphics = Sprite(_loc8_.displayObject).graphics;
         _loc11_.clear();
         _loc11_.lineStyle(_loc7_.lineWidth,_loc17_);
         _loc11_.curveTo(_loc10_,_loc14_,_loc3_,_loc4_);
      }
   }
}

