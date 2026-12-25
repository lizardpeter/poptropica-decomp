package game.scenes.survival5.chase.states
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.data.animation.entity.character.Run;
   import game.util.DisplayUtils;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class RunningCharacterRun extends RunningCharacterState
   {
      
      private const EMITTER_ID:String = "dust";
      
      private var _correctedDustEmitter:Boolean;
      
      public function RunningCharacterRun()
      {
         super();
         super.type = "run";
      }
      
      override public function start() : void
      {
         _correctedDustEmitter = false;
         node.looperCollider.isHit = false;
         node.looperCollider.collisionType = null;
         setAnim(Run);
         if(_uiHead && node.motionMaster.active)
         {
            SkinUtils.setEyeStates(_uiHead,"open","forward");
            _eyeState.value = "open_still";
            Spatial(_uiHead.get(Spatial)).rotation = 0;
         }
      }
      
      override public function check() : Boolean
      {
         var _loc1_:String = node.looperCollider.collisionType;
         if("pit" !== _loc1_)
         {
            node.fsmControl.setState("stumble");
            return true;
         }
         if(!node.owningGroup.group.shellApi.checkEvent("fell_in_pit"))
         {
            node.owningGroup.group.shellApi.triggerEvent("fell_in_pit",true);
         }
         return true;
      }
      
      override public function update(time:Number) : void
      {
         var emitterEntity:Entity = null;
         super.update(time);
         if(!_correctedDustEmitter)
         {
            emitterEntity = node.entity.group.getEntityById("dust");
            if(emitterEntity)
            {
               alterDustEmitter(emitterEntity);
               _correctedDustEmitter = true;
            }
         }
      }
      
      private function alterDustEmitter(emitterEntity:Entity) : void
      {
         var emitter:Emitter = emitterEntity.get(Emitter);
         var velocity:Velocity = emitter.emitter.initializers[3] as Velocity;
         var position:Position = emitter.emitter.initializers[4] as Position;
         velocity.zone = new LineZone(new Point(-20,4),new Point(-100,-15));
         position.zone = new LineZone(new Point(2,-2),new Point(-12,0));
         var drift:RandomDrift = emitter.emitter.actions[1] as RandomDrift;
         var accelerate:Accelerate = emitter.emitter.actions[3] as Accelerate;
         drift.driftX = -30;
         drift.driftY = 20;
         accelerate.x = -65;
         accelerate.y = -15;
         DisplayUtils.moveToBack(Display(emitterEntity.get(Display)).displayObject);
      }
   }
}

