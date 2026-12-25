package game.ui.transitions.systems
{
   import ash.core.Engine;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.components.input.Input;
   import game.systems.GameSystem;
   import game.ui.transitions.components.LoadingScreenLetterComponent;
   import game.ui.transitions.nodes.LoadingScreenLetterNode;
   
   public class LoadingScreenLetterSystem extends GameSystem
   {
      
      private var _input:Input;
      
      public function LoadingScreenLetterSystem()
      {
         super(LoadingScreenLetterNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:LoadingScreenLetterNode, param2:Number) : void
      {
         var _loc5_:MovieClip = null;
         var _loc4_:MovieClip = null;
         if(_input == null)
         {
            if(!super.group.shellApi.inputEntity)
            {
               return;
            }
            _input = super.group.shellApi.inputEntity.get(Input);
         }
         var _loc6_:Spatial = param1.spatial;
         var _loc7_:LoadingScreenLetterComponent = param1.movingLetterComponent;
         var _loc8_:DisplayObject = param1.display.displayObject;
         var _loc3_:Input = _input;
         _loc7_.waveTime -= _loc7_.waveSpeed;
         if(_loc7_.doWave)
         {
            _loc7_.baseX = _loc7_.startX + 0.5 * _loc7_.waveMag * Math.cos(_loc7_.waveTime);
            _loc7_.baseY = _loc7_.startY + _loc7_.waveMag * Math.sin(_loc7_.waveTime);
         }
         _loc8_["overlay"].alpha = -Math.sin(_loc7_.waveTime);
         _loc7_.ax = (_loc7_.baseX - _loc6_.x) * _loc7_.k;
         _loc7_.ay = (_loc7_.baseY - _loc6_.y) * _loc7_.k;
         _loc7_.dx = _loc3_.target.x - _loc6_.x;
         _loc7_.dy = _loc3_.target.y - _loc6_.y;
         _loc7_.dist = Math.sqrt(_loc7_.dx * _loc7_.dx + _loc7_.dy * _loc7_.dy);
         _loc7_.radians = Math.atan2(_loc7_.dy,_loc7_.dx);
         if(_loc7_.dist < _loc7_.maxRepelDistance)
         {
            _loc7_.ax -= 0.05 * (_loc7_.maxRepelDistance - _loc7_.dist) * Math.cos(_loc7_.radians);
            _loc7_.ay -= 0.05 * (_loc7_.maxRepelDistance - _loc7_.dist) * Math.sin(_loc7_.radians);
         }
         _loc7_.vx += _loc7_.ax;
         _loc7_.vy += _loc7_.ay;
         _loc7_.vx *= _loc7_.damp;
         _loc7_.vy *= _loc7_.damp;
         _loc6_.x += _loc7_.vx;
         _loc6_.y += _loc7_.vy;
         _loc6_.rotation = _loc7_.vx;
         if(_loc7_.hasExtrusion)
         {
            _loc5_ = _loc8_.parent[_loc8_.name + "Extrusion"];
            _loc5_.x = _loc6_.x;
            _loc5_.y = _loc6_.y;
            _loc5_.rotation = _loc6_.rotation;
         }
         if(_loc7_.hasOutline)
         {
            _loc4_ = _loc8_.parent[_loc8_.name + "Outline"];
            _loc4_.x = _loc6_.x;
            _loc4_.y = _loc6_.y;
            _loc4_.rotation = _loc6_.rotation;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(LoadingScreenLetterNode);
         super.removeFromEngine(param1);
      }
   }
}

