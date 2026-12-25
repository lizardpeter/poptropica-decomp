package game.scenes.myth.mountOlympus3.bossStates
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.motion.Destination;
   import game.components.motion.MotionTarget;
   import game.util.MotionUtils;
   import game.util.Utils;
   
   public class MoveState extends ZeusState
   {
      
      public var goal:Spatial;
      
      public var target:MotionTarget;
      
      private var _sceneBounds:Rectangle;
      
      private const BOUNDS_BUFFER:int = 60;
      
      private var _xMax:int = 0;
      
      private var _yMax:int = 0;
      
      public function MoveState()
      {
         super();
         type = "move";
      }
      
      override public function exit() : void
      {
         node.motion.zeroMotion();
         node.motionControl.moveToTarget = false;
         node.motionControl.forceTarget = false;
      }
      
      override public function start() : void
      {
         super.start();
         var goalX:Number = 0;
         var goalY:Number = 0;
         if(_sceneBounds == null)
         {
            _sceneBounds = (node.owningGroup.group as Scene).sceneData.bounds;
         }
         if(_xMax == 0)
         {
            _xMax = _sceneBounds.width - 60;
         }
         if(_yMax == 0)
         {
            _yMax = _sceneBounds.height - 60;
         }
         do
         {
            goalX = Utils.randInRange(60,_xMax);
         }
         while(Math.abs(goalX - node.spatial.x) < 200);
         do
         {
            goalY = Utils.randInRange(60,_yMax);
         }
         while(Math.abs(goalY - node.spatial.y) < 200);
         var destination:Destination = MotionUtils.moveToTarget(node.entity,goalX,goalY,true,pickNextState,new Point(200,200));
         destination.motionToZero.push("x");
         destination.motionToZero.push("y");
         node.motionControlBase.acceleration = 600;
      }
      
      private function pickNextState(entity:Entity = null) : void
      {
         var nextState:String = null;
         if(node.fsmControl.state.type != "defeat")
         {
            nextState = node.boss.getNextState();
            node.fsmControl.setState(nextState);
         }
      }
   }
}

