package game.scenes.survival5.chase.states
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.util.Command;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.input.Input;
   import game.data.animation.Animation;
   import game.data.animation.AnimationLibrary;
   import game.data.animation.entity.character.Stand;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.scenes.survival5.chase.nodes.RunningCharacterStateNode;
   import game.systems.animation.FSMState;
   import game.util.ClassUtils;
   import game.util.SkinUtils;
   
   public class RunningCharacterState extends FSMState
   {
      
      protected static const LOST_VAN_BUREN:String = "lost_van_buren";
      
      protected static const FELL_IN_PIT:String = "fell_in_pit";
      
      protected static const REPOSITION_PIT_COVER:String = "reposition_pit_cover";
      
      public static const HURT:String = "hurt";
      
      public static const JUMP:String = "jump";
      
      public static const ROLL:String = "roll";
      
      public static const RUN:String = "run";
      
      public static const STUMBLE:String = "stumble";
      
      public static const STATES:Vector.<String> = new <String>["hurt","jump","roll","run","stumble"];
      
      private var originalMouth:SkinPart;
      
      private var originalEyeState:SkinPart;
      
      protected var _eyeState:LookAspectData;
      
      protected var _eyes:Eyes;
      
      protected var _uiHead:Entity;
      
      private var _uiHeadSpatial:Spatial;
      
      private var _animationLibrary:AnimationLibrary;
      
      private var CONSTANT:Number;
      
      protected var _viewportRatioY:Number;
      
      public function RunningCharacterState()
      {
         super();
      }
      
      public function addUIHead(entity:Entity, viewportRatio:Number) : void
      {
         _uiHead = entity;
         _uiHeadSpatial = entity.get(Spatial);
         var rig:Rig = _uiHead.get(Rig);
         var eyeEntity:Entity = rig.parts["eyes"];
         _eyes = eyeEntity.get(Eyes);
         var lookData:LookData = SkinUtils.getLook(_uiHead);
         _eyeState = lookData.getAspect("eyeState");
         CONSTANT = 940 * viewportRatio;
      }
      
      public function get node() : RunningCharacterStateNode
      {
         return RunningCharacterStateNode(super._node);
      }
      
      override public function update(time:Number) : void
      {
         if(_uiHeadSpatial && node.motionMaster.active)
         {
            if(-node.motionMaster._distanceX / node.motionMaster.goalDistance >= 0.85)
            {
               node.owningGroup.group.shellApi.triggerEvent("reposition_pit_cover");
            }
            if(-node.motionMaster._distanceX / node.motionMaster.goalDistance >= 0.925)
            {
               node.owningGroup.group.shellApi.triggerEvent("lost_van_buren",true);
            }
            else
            {
               _uiHeadSpatial.x = 30 - node.motionMaster._distanceX / node.motionMaster.goalDistance * CONSTANT;
            }
            _eyes.canBlink = false;
         }
      }
      
      protected function resetMotion() : void
      {
         node.motion.maxVelocity.x = node.charMotionControl.maxVelocityX;
         node.motion.maxVelocity.y = node.charMotionControl.maxVelocityY;
         node.motion.friction.x = 0;
      }
      
      public function stopMotion() : void
      {
         setAnim(Stand);
      }
      
      protected function setAnim(animClass:Class, listendForEnd:Boolean = true) : void
      {
         node.primary.next = animClass;
         if(listendForEnd)
         {
            node.primary.ended.add(Command.create(onEnd,animClass));
         }
      }
      
      private function onEnd(anim:Animation, animClass:Class) : void
      {
         if(ClassUtils.getClassByObject(anim) == animClass)
         {
            node.primary.ended.remove(Command.create(onEnd,animClass));
            node.charMotionControl.animEnded = true;
         }
      }
      
      protected function getCurrentAnim() : Class
      {
         return ClassUtils.getClassByObject(node.primary.current);
      }
      
      public function onActiveInput(input:Input) : void
      {
         var state:String = node.fsmControl.state.type;
         if(!_viewportRatioY)
         {
            _viewportRatioY = node.owningGroup.group.shellApi.viewportHeight / 640;
         }
         if(state != "jump" && state != "hurt" && state != "stumble" && state != "roll")
         {
            if(input.target.y < node.spatial.y * _viewportRatioY)
            {
               node.fsmControl.setState("jump");
            }
            else
            {
               node.fsmControl.setState("roll");
            }
         }
      }
   }
}

