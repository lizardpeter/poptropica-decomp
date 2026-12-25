package game.scenes.myth.mountOlympus3.playerStates
{
   import ash.core.Entity;
   import game.components.animation.FSMControl;
   import game.components.entity.Sleep;
   import game.data.animation.entity.character.Throw;
   import game.scenes.myth.mountOlympus3.components.Bolt;
   import game.util.GeomUtils;
   
   public class CloudAttack extends CloudCharacterState
   {
      
      public static const TYPE:String = "cloudAttack";
      
      private var _timer:Number = 0;
      
      private const MAX_TIME:Number = 0.5;
      
      public function CloudAttack()
      {
         super();
         super.type = "cloudAttack";
      }
      
      override public function start() : void
      {
         var bolt:Bolt = null;
         var boltEntity:Entity = node.bolts.pool.request("player_bolt");
         if(boltEntity != null)
         {
            node.flight.move = false;
            node.motion.zeroMotion();
            super.setAnim(Throw,false);
            node.motionControl.lockInput = true;
            node.charMotionControl.ignoreVelocityDirection = true;
            bolt = boltEntity.get(Bolt);
            Sleep(boltEntity.get(Sleep)).sleeping = false;
            bolt.state = "spawn";
            bolt.rotation = GeomUtils.degreesBetween(node.motionTarget.targetX,node.motionTarget.targetY,node.spatial.x,node.spatial.y);
            if(node.motionTarget.targetX > node.spatial.x && node.spatial.scaleX > 0 || node.motionTarget.targetX < node.spatial.x && node.spatial.scaleX < 0)
            {
               node.spatial.scaleX *= -1;
            }
            _timer = 0;
         }
         else
         {
            trace("CloudAttack :: No bolts available.");
            node.fsmControl.setState("cloudStand");
         }
      }
      
      override public function update(time:Number) : void
      {
         var fsmControl:FSMControl = node.fsmControl;
         if(fsmControl.check("cloudHurt"))
         {
            fsmControl.setState("cloudHurt");
            return;
         }
         _timer += time;
         if(_timer > 0.5)
         {
            node.motionControl.lockInput = false;
            node.fsmControl.setState("cloudStand");
            return;
         }
      }
   }
}

