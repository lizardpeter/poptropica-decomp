package game.scenes.examples.customCharacter
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Viewport;
   import game.components.animation.FSMControl;
   import game.components.animation.FSMMaster;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.Player;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.collider.BitmapCollider;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.TargetEntity;
   import game.creators.animation.FSMStateCreator;
   import game.scene.template.CharacterGroup;
   import game.scenes.examples.customCharacter.states.CustomCharacterState;
   import game.scenes.examples.customCharacter.states.FallState;
   import game.scenes.examples.customCharacter.states.HurtState;
   import game.scenes.examples.customCharacter.states.JumpState;
   import game.scenes.examples.customCharacter.states.LandState;
   import game.scenes.examples.customCharacter.states.RunState;
   import game.scenes.examples.customCharacter.states.SkidState;
   import game.scenes.examples.customCharacter.states.StandState;
   import game.scenes.examples.customCharacter.states.SwimState;
   import game.scenes.examples.customCharacter.states.WalkState;
   import game.util.DataUtils;
   import game.util.TimelineUtils;
   
   public class CustomCharacterCreator
   {
      
      public function CustomCharacterCreator()
      {
         super();
      }
      
      public function create(scene:Scene, container:DisplayObjectContainer, clip:MovieClip, x:Number, y:Number, target:Spatial = null, isPlayer:Boolean = false, id:String = null, motionControlBase:MotionControlBase = null, timelineAnimation:Boolean = false) : Entity
      {
         var entity:Entity = new Entity();
         var spatial:Spatial = new Spatial(x,y);
         var motion:Motion = new Motion();
         motion.friction = new Point(1,1);
         motion.maxVelocity = new Point(800,1024);
         motion.minVelocity = new Point(32,0);
         var edge:Edge = new Edge();
         edge.unscaled.setTo(-28,-28,56,56);
         entity.add(edge);
         entity.add(spatial);
         entity.add(new Display(clip,container));
         entity.add(motion);
         entity.add(new MotionTarget());
         entity.add(new Navigation());
         entity.add(new Dialog());
         entity.add(new CustomCharacterComponent());
         var sceneObjectMotion:SceneObjectMotion = new SceneObjectMotion();
         entity.add(sceneObjectMotion);
         var bitmapCollider:BitmapCollider = new BitmapCollider();
         bitmapCollider.addAccelerationToVelocityVector = true;
         entity.add(bitmapCollider);
         var characterMovement:CharacterMovement = new CharacterMovement();
         characterMovement.adjustHeadWithVelocity = false;
         entity.add(characterMovement);
         var characterMotionControl:CharacterMotionControl = new CharacterMotionControl();
         characterMotionControl.directionByVelocity = true;
         entity.add(characterMotionControl);
         var motionTarget:MotionTarget = new MotionTarget();
         entity.add(motionTarget);
         var viewport:Viewport = new Viewport(scene.shellApi.viewportWidth,scene.shellApi.viewportHeight);
         characterMotionControl.viewportChanged(viewport);
         entity.add(viewport);
         if(id != null)
         {
            entity.add(new Id(id));
         }
         container.addChild(clip);
         var motionControl:MotionControl = new MotionControl();
         var targetEntity:TargetEntity = new TargetEntity();
         targetEntity.target = target;
         targetEntity.applyCameraOffset = true;
         if(isPlayer)
         {
            entity.add(new Player());
            entity.add(new Id("player"));
         }
         else
         {
            motionControl.forceTarget = true;
            targetEntity.applyCameraOffset = false;
         }
         entity.add(motionControl);
         entity.add(targetEntity);
         entity.add(new Audio());
         var destination:Destination = new Destination();
         entity.add(destination);
         entity.add(new MotionBounds(scene.sceneData.bounds));
         var characterGroup:CharacterGroup = scene.getGroupById("characterGroup") as CharacterGroup;
         characterGroup.addColliders(entity);
         if(timelineAnimation)
         {
            setupTimelineAnimation(entity,clip);
         }
         addStates(entity,scene,new <Class>[FallState,SkidState,HurtState,LandState,SwimState]);
         createCharacterState(JumpState,entity,"","jump");
         createCharacterState(RunState,entity,"","walk");
         createCharacterState(StandState,entity,"stand","stand",true);
         createCharacterState(WalkState,entity,"","walk");
         return entity;
      }
      
      public function setupTimelineAnimation(entity:Entity, clip:MovieClip) : void
      {
         TimelineUtils.convertClip(clip,null,entity,null,false);
      }
      
      private function addStates(entity:Entity, scene:Group, stateClasses:Vector.<Class> = null, startState:String = "") : void
      {
         var fsmControl:FSMControl = entity.get(FSMControl);
         if(!fsmControl)
         {
            fsmControl = new FSMControl();
            entity.add(fsmControl);
            entity.add(new FSMMaster());
            if(stateClasses == null)
            {
               stateClasses = new <Class>[JumpState,RunState,StandState,WalkState,FallState,SkidState,HurtState,LandState,SwimState];
            }
            for each(var stateClass:Class in stateClasses)
            {
               createCharacterState(stateClass,entity);
            }
            startState = DataUtils.validString(startState) ? startState : "stand";
            fsmControl.setState(startState);
            entity.add(fsmControl);
         }
      }
      
      public function createCharacterState(stateClass:Class, character:Entity, stateType:String = "", animationId:String = null, makeStart:Boolean = false) : CustomCharacterState
      {
         var stateCreator:FSMStateCreator = null;
         var state:CustomCharacterState = null;
         var viewPort:Viewport = null;
         var animationControl:AnimationControl = null;
         var primaryAnimEntity:Entity = null;
         var fsmControl:FSMControl = character.get(FSMControl) as FSMControl;
         if(fsmControl)
         {
            stateCreator = new FSMStateCreator();
            state = stateCreator.createState(character,stateClass,CustomCharacterNode,stateType) as CustomCharacterState;
            state.animationId = animationId;
            viewPort = character.get(Viewport);
            viewPort.changed.add(state.setViewport);
            state.setViewport(viewPort);
            animationControl = character.get(AnimationControl);
            if(animationControl)
            {
               primaryAnimEntity = animationControl.getEntityAt();
               if(!primaryAnimEntity.has(FSMControl))
               {
                  primaryAnimEntity.add(fsmControl);
               }
            }
            if(makeStart)
            {
               fsmControl.setState(stateType);
            }
            return state;
         }
         return null;
      }
   }
}

