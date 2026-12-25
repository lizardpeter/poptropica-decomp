package game.scenes.ftue.beach.crabStates
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.components.Emitter;
   import game.components.motion.Edge;
   import game.components.motion.MotionTarget;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.characterAnimations.Dust;
   import game.scenes.ftue.beach.components.Crab;
   import game.systems.entity.character.clipChar.MovieclipState;
   
   public class CrabWalkState extends MovieclipState
   {
      
      private const EMITTER_ID:String = "crab_dust";
      
      public function CrabWalkState()
      {
         super();
         super.type = "walk";
      }
      
      override public function start() : void
      {
         var emitter:Emitter = null;
         var crab:Crab = node.entity.get(Crab);
         var label:String = crab.hasWrench ? "walkingWrench" : "walking";
         super.setLabel(label);
         var target:MotionTarget = node.motionTarget;
         if(target.targetX < node.spatial.x)
         {
            node.motion.velocity.x = -crab.speed;
         }
         else
         {
            node.motion.velocity.x = crab.speed;
         }
         var emitterEntity:Entity = node.entity.group.groupManager.getEntityById("crab_dust",null,node.entity);
         if(emitterEntity == null)
         {
            addEmitter(node.entity);
         }
         else
         {
            emitter = emitterEntity.get(Emitter);
            emitter.emitter.counter.resume();
            emitter.remove = false;
         }
      }
      
      override public function exit() : void
      {
         var emitter:Emitter = null;
         var emitterEntity:Entity = node.entity.group.groupManager.getEntityById("crab_dust",null,node.entity);
         if(emitterEntity != null)
         {
            emitter = emitterEntity.get(Emitter);
            emitter.remove = true;
         }
      }
      
      private function addEmitter(character:Entity) : void
      {
         var followTarget:Spatial = character.get(Spatial);
         var emitter:Dust = new Dust();
         emitter.init(followTarget);
         var group:Group = OwningGroup(character.get(OwningGroup)).group;
         var container:DisplayObjectContainer = Display(character.get(Display)).container;
         var emitterEntity:Entity = EmitterCreator.create(group,container,emitter,0,Edge(character.get(Edge)).rectangle.bottom,character,"crab_dust",followTarget);
      }
      
      override public function update(time:Number) : void
      {
         var target:MotionTarget = node.motionTarget;
         var crab:Crab = node.entity.get(Crab);
         if(Math.abs(target.targetDeltaX) <= 25)
         {
            if(crab.leftBlocked && crab.rightBlocked)
            {
               node.fsmControl.setState("surrender");
            }
            else
            {
               node.fsmControl.setState("stand");
            }
            return;
         }
      }
   }
}

