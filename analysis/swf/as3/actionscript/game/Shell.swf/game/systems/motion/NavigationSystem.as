package game.systems.motion
{
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.motion.MotionControl;
   import game.components.motion.Navigation;
   import game.nodes.motion.NavigationNode;
   import game.systems.GameSystem;
   import org.flintparticles.common.displayObjects.Dot;
   
   public class NavigationSystem extends GameSystem
   {
      
      private var _debugPoints:Vector.<Dot>;
      
      private var _debug:Boolean = false;
      
      public function NavigationSystem()
      {
         super(NavigationNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:NavigationNode, param2:Number) : void
      {
         var _loc4_:MotionControl = null;
         var _loc5_:Spatial = null;
         var _loc3_:Navigation = null;
         if(param1.navigation.activate)
         {
            activate(param1);
            param1.navigation.activate = false;
            updateNode(param1,param2);
            return;
         }
         if(param1.navigation.active)
         {
            _loc4_ = param1.motionControl;
            _loc5_ = param1.spatial;
            _loc3_ = param1.navigation;
            if(param1.motionTarget.targetReached)
            {
               if(_loc3_.path != null)
               {
                  if(_loc3_.index != _loc3_.path.length - 1)
                  {
                     _loc3_.index++;
                     updateTarget(param1);
                     return;
                  }
                  if(_loc3_.loop)
                  {
                     _loc3_.index = 0;
                     updateTarget(param1);
                     return;
                  }
                  if(_debug)
                  {
                     updateDebug(param1,param1.navigation.index + 1);
                  }
                  deactivate(param1);
                  param1.motionTarget.hasNextTarget = false;
               }
               else
               {
                  deactivate(param1);
               }
            }
         }
      }
      
      private function activate(param1:NavigationNode) : void
      {
         if(param1.navigation.path != null)
         {
            if(_debug)
            {
               setupDebug(param1);
            }
            param1.navigation.active = true;
            if(isNaN(param1.navigation.index))
            {
               param1.navigation.index = 0;
               updateTarget(param1);
            }
            param1.motionTarget.minTargetDelta = param1.navigation.minTargetDelta;
            param1.motionTarget.checkReached = true;
            param1.motionControl.forceTarget = true;
            param1.motionControl.inputActive = false;
         }
      }
      
      private function deactivate(param1:NavigationNode) : void
      {
         param1.navigation.active = false;
         param1.navigation.index = NaN;
         param1.navigation.path = null;
      }
      
      private function updateTarget(param1:NavigationNode) : void
      {
         var _loc2_:Point = param1.navigation.path[param1.navigation.index];
         param1.motionTarget.targetX = _loc2_.x;
         param1.motionTarget.targetY = _loc2_.y;
         param1.motionTarget.hasNextTarget = true;
         if(_debug)
         {
            updateDebug(param1,param1.navigation.index);
         }
      }
      
      private function setupDebug(param1:NavigationNode) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Dot = null;
         var _loc5_:Point = null;
         resetDebug();
         var _loc2_:DisplayObjectContainer = Display(param1.entity.get(Display)).container;
         _loc4_ = 0;
         while(_loc4_ < param1.navigation.path.length)
         {
            _loc3_ = new Dot(8,16775944);
            _loc5_ = param1.navigation.path[_loc4_];
            _loc3_.x = _loc5_.x;
            _loc3_.y = _loc5_.y;
            _loc2_.addChild(_loc3_);
            _debugPoints.push(_loc3_);
            _loc4_++;
         }
      }
      
      private function resetDebug() : void
      {
         var _loc1_:DisplayObjectContainer = null;
         var _loc2_:int = 0;
         if(_debugPoints)
         {
            if(_debugPoints.length > 0)
            {
               _loc1_ = DisplayObjectContainer(_debugPoints[_loc2_].parent);
               _loc2_ = 0;
               while(_loc2_ < _debugPoints.length)
               {
                  _loc1_.removeChild(_debugPoints[_loc2_]);
                  _loc2_++;
               }
               _debugPoints.length = 0;
            }
         }
         else
         {
            _debugPoints = new Vector.<Dot>();
         }
      }
      
      private function updateDebug(param1:NavigationNode, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Dot = null;
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            if(_loc4_ < _debugPoints.length)
            {
               _loc3_ = _debugPoints[_loc4_];
               _loc3_.color = 2353955;
            }
            _loc4_++;
         }
      }
      
      public function get debug() : Boolean
      {
         return _debug;
      }
      
      public function set debug(param1:Boolean) : void
      {
         if(param1)
         {
            _debug = true;
         }
         else
         {
            _debug = false;
            resetDebug();
         }
      }
   }
}

