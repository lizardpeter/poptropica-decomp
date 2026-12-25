package game.scenes.myth.mountOlympus3.systems
{
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.MotionTarget;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.myth.mountOlympus3.components.FlightComponent;
   import game.scenes.myth.mountOlympus3.nodes.FlightNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.PlatformUtils;
   
   public class FlightSystem extends GameSystem
   {
      
      public function FlightSystem()
      {
         super(FlightNode,nodeUpdate);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 10;
      }
      
      private function nodeUpdate(node:FlightNode, time:Number) : void
      {
         var motionTarget:MotionTarget = null;
         var spatial:Spatial = null;
         var deltaDist:int = 0;
         var radians:Number = NaN;
         var speed:Number = NaN;
         var speedFactor:Number = NaN;
         var distDiff:Number = NaN;
         var dampener:Number = NaN;
         var velThreshold:Number = NaN;
         var accelThreshold:Number = NaN;
         var flight:FlightComponent = node.flight;
         var motion:Motion = node.motion;
         if(flight.active)
         {
            if(flight.move && (node.motionControl.moveToTarget || PlatformUtils.isDesktop))
            {
               motionTarget = node.motionTarget;
               spatial = node.spatial;
               motion.friction.x = motion.friction.y = 0;
               motion.maxVelocity.x = motion.maxVelocity.x = flight.speedMin + flight.speedMax;
               deltaDist = Math.sqrt(motionTarget.targetDeltaX * motionTarget.targetDeltaX + motionTarget.targetDeltaY * motionTarget.targetDeltaY);
               radians = GeomUtils.radiansBetween(motion.x,motion.y,motionTarget.targetX,motionTarget.targetY);
               distDiff = deltaDist - flight.midDist;
               if(distDiff > 0)
               {
                  speedFactor = Math.min(distDiff / flight.maxDist,1) * flight.spring;
                  flight._velocity.x += Math.cos(radians) * speedFactor;
                  flight._velocity.y += Math.sin(radians) * speedFactor;
                  flight._velocity.x *= flight.dampener;
                  flight._velocity.y *= flight.dampener;
                  motion.x += flight._velocity.x;
                  motion.y += flight._velocity.y;
                  if(node.spatial.scaleX > 0 && flight._velocity.x > 0 || node.spatial.scaleX < 0 && flight._velocity.x < 0)
                  {
                     node.spatial.scaleX *= -1;
                  }
               }
            }
            dampener = 0.9;
            velThreshold = 20;
            accelThreshold = 100;
            if(Math.abs(motion.acceleration.x) > accelThreshold)
            {
               motion.acceleration.x *= dampener;
            }
            else
            {
               motion.acceleration.x = 0;
            }
            if(Math.abs(motion.acceleration.y) > accelThreshold)
            {
               motion.acceleration.y *= dampener;
            }
            else
            {
               motion.acceleration.y = 0;
            }
            if(Math.abs(motion.velocity.x) > velThreshold)
            {
               motion.velocity.x *= dampener;
            }
            else
            {
               motion.velocity.x = 0;
            }
            if(Math.abs(motion.velocity.y) > velThreshold)
            {
               motion.velocity.y *= dampener;
            }
            else
            {
               motion.velocity.y = 0;
            }
         }
      }
   }
}

