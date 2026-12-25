package game.scenes.myth.mountOlympus3.bossStates
{
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.util.GeomUtils;
   
   public class ChargeState extends ZeusState
   {
      
      private static const CHARGE:String = "charge";
      
      private static const CHARGING:String = "charging";
      
      private static const END:String = "end";
      
      private static const FINISHED:String = "finished";
      
      private static const HIT:String = "hit";
      
      private static const PREP:String = "prep";
      
      private static const STOP:String = "stop";
      
      private var _goal:Point;
      
      private var _stateTimer:Number = 0;
      
      private const START_DELAY:Number = 2;
      
      private const COMPLETE_DELAY:Number = 1;
      
      private const CHARGE_PAST_DURATION:Number = 1;
      
      private var _targetPoint:Point = new Point();
      
      private var _reachedPoint:Boolean = false;
      
      public var subState:String = "prep";
      
      public function ChargeState()
      {
         super();
         type = "charge";
      }
      
      override public function start() : void
      {
         setInvincible();
         node.motion.maxVelocity.x = node.motion.maxVelocity.y = Infinity;
         _stateTimer = 0;
         super.start();
      }
      
      override public function update(time:Number) : void
      {
         var rotationTo:Number = NaN;
         var distance:Number = NaN;
         var targetSpatial:Spatial = node.targetSpatial.target;
         var spatial:Spatial = node.spatial;
         var motion:Motion = node.motion;
         switch(subState)
         {
            case "prep":
               _stateTimer += time;
               if(_stateTimer > 2)
               {
                  subState = "charge";
                  _stateTimer = 0;
               }
               break;
            case "charge":
               subState = "charging";
               node.timeline.stop();
               _targetPoint.x = targetSpatial.x;
               _targetPoint.y = targetSpatial.y;
               _reachedPoint = false;
               rotationTo = GeomUtils.radiansBetween(spatial.x,spatial.y,_targetPoint.x,_targetPoint.y);
               motion.velocity.x = 2000 * Math.cos(rotationTo);
               motion.velocity.y = 2000 * Math.sin(rotationTo);
               trace("start charging.");
               if(targetSpatial.x > spatial.x && spatial.scaleX > 0 || targetSpatial.x < spatial.x && spatial.scaleX < 0)
               {
                  spatial.scaleX *= -1;
               }
               break;
            case "charging":
               if(GeomUtils.spatialDistance(targetSpatial,spatial) < 100)
               {
                  node.audio.playCurrentAction("hit");
                  playerNode.hazardCollider.isHit = true;
                  playerNode.hazardCollider.coolDown = 1;
                  playerNode.hazardCollider.interval = 0.2;
                  rotationTo = GeomUtils.radiansBetween(spatial.x,spatial.y,targetSpatial.x,targetSpatial.y);
                  playerNode.motion.acceleration.x = Math.cos(rotationTo) * 10000;
                  playerNode.motion.acceleration.y = Math.sin(rotationTo) * 10000;
                  playerNode.fsmControl.setState("cloudHurt");
                  motion.velocity.x = 0;
                  motion.velocity.y = 0;
                  targetSpatial.rotation = 0;
                  _stateTimer = 0;
                  subState = "end";
                  break;
               }
               if(!_reachedPoint)
               {
                  _reachedPoint = GeomUtils.distSquared(_targetPoint.x,_targetPoint.y,spatial.x,spatial.y) < 300;
                  if(spatial.x < 30 || spatial.x > 2700 || spatial.y > 1600 || spatial.y < 30)
                  {
                     subState = "finished";
                     node.motion.zeroMotion();
                  }
                  break;
               }
               _stateTimer += time;
               _stateTimer > 1;
               subState = "finished";
               node.motion.zeroMotion();
               break;
            case "end":
               _stateTimer += time;
               if(_stateTimer > 1)
               {
                  subState = "finished";
               }
               break;
            case "finished":
               _stateTimer = 0;
               setInvincible(false);
               subState = "prep";
               ZeusState(node.fsmControl.state).moveToNext();
         }
      }
   }
}

