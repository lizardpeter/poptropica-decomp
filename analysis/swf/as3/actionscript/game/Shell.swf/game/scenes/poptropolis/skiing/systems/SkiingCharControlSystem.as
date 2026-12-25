package game.scenes.poptropolis.skiing.systems
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import game.components.entity.ZDepth;
   import game.scenes.poptropolis.common.StateString;
   import game.scenes.poptropolis.skiing.Skiing;
   import org.osflash.signals.Signal;
   
   public class SkiingCharControlSystem extends System
   {
      
      public var stoppedRunningAfterFinish:Signal;
      
      public var jumpComplete:Signal;
      
      public var _player:Entity;
      
      private var _scene:Scene;
      
      private var mouseContainer:*;
      
      private var _shadow:Entity;
      
      private var _bForShadow:Number;
      
      private var _surfBoard:Entity;
      
      private var _surfBoardSubmerged:Entity;
      
      private var _surfBoardSplash:Entity;
      
      public function SkiingCharControlSystem()
      {
         super();
         stoppedRunningAfterFinish = new Signal();
         jumpComplete = new Signal();
      }
      
      public function set bForShadow(value:Number) : void
      {
         _bForShadow = value;
      }
      
      public function init(__player:Entity, __scene:Scene, __shadow:Entity, __surfBoard:Entity, __surfBoardSubmerged:Entity, __surfBoardSplash:Entity) : void
      {
         _scene = __scene;
         _player = __player;
         _shadow = __shadow;
         _surfBoard = __surfBoard;
         _surfBoardSubmerged = __surfBoardSubmerged;
         _surfBoardSplash = __surfBoardSplash;
      }
      
      override public function update(time:Number) : void
      {
         var sp:Spatial = null;
         var motion:Motion = null;
         var char:* = null;
         var st:StateString = null;
         var b:Number = NaN;
         var minY:Number = NaN;
         var maxY:Number = NaN;
         var shadowSp:Spatial = null;
         st = _player.get(StateString);
         sp = Spatial(_player.get(Spatial));
         motion = Motion(_player.get(Motion));
         var zd:ZDepth = ZDepth(_player.get(ZDepth));
         switch(st.state)
         {
            case "skiing":
            case "throughGate":
            case "hit":
               b = -184.47199999999998;
               minY = 0.576 * sp.x + b;
               b = 213.64800000000002;
               maxY = 0.576 * sp.x + b;
               sp.y = Math.min(maxY,Math.max(sp.y,minY));
               zd.z = Skiing.calcZDepth(sp.x,sp.y + 30);
               break;
            case "jumping":
               shadowSp = Spatial(_shadow.get(Spatial));
               shadowSp.x = sp.x;
               shadowSp.y = sp.x * 0.576 + _bForShadow;
               if(motion.velocity.y > 0 && sp.y > shadowSp.y - 20)
               {
                  jumpComplete.dispatch();
               }
         }
         _surfBoard.get(ZDepth).z = zd.z - 1;
         _surfBoardSubmerged.get(ZDepth).z = zd.z - 2;
         _surfBoardSplash.get(ZDepth).z = zd.z + 1;
      }
   }
}

