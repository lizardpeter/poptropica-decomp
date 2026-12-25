package game.scenes.time.aztec
{
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Sleep;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Hazard;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.timeline.Timeline;
   import game.creators.animation.FSMStateCreator;
   import game.creators.scene.HitCreator;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.data.scene.hit.HazardHitData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.aztec.states.AztecAttackState;
   import game.scenes.time.aztec.states.AztecHitRetreatState;
   import game.scenes.time.aztec.states.AztecRetreatState;
   import game.scenes.time.aztec.states.AztecStandState;
   import game.scenes.time.aztec.states.AztecStompState;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class Aztec extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var _sunstoneEntity:Entity;
      
      private var _events:TimeEvents;
      
      private const NUM_ATTACKERS:int = 2;
      
      private var _wait:Boolean = false;
      
      private var states:Vector.<Class>;
      
      private var _returnedBool:Boolean = false;
      
      public function Aztec()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/aztec/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var char2:Entity = null;
         var char3:Entity = null;
         var _transportGroup:TransportGroup = null;
         super.loaded();
         _events = super.events as TimeEvents;
         setupSunstone();
         setupAttackers(2);
         switchAttackersMode(2,true);
         placeTimeDeviceButton();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         if(super.shellApi.checkItemUsedUp("sunstone"))
         {
            showSunstone(true);
            char2 = super.getEntityById("char2");
            char3 = super.getEntityById("char3");
            CharUtils.setAnim(char2,Stand,false,0,0,true);
            CharUtils.setAnim(char3,Stand,0,0,0,true);
         }
         if(super.shellApi.checkItemEvent("warriorMask"))
         {
            hideMask();
         }
         if(super.shellApi.checkItemEvent("goggles"))
         {
            hideGoggles();
         }
         if(SkinUtils.getLook(player).getValue("facial") == "aztecmask")
         {
            switchAttackersMode(2,false);
            super.shellApi.triggerEvent("warriorMaskOn");
         }
         else
         {
            switchAttackersMode(2,true);
         }
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char2:Entity = null;
         var char3:Entity = null;
         if(event == "hasItem_" + "warriorMask")
         {
            hideMask();
         }
         else if(event == "gotItem_" + "goggles")
         {
            hideGoggles();
         }
         else if(event == "warriorMaskOff")
         {
            switchAttackersMode(2,true);
         }
         else if(event == "warriorMaskOn")
         {
            switchAttackersMode(2,false);
         }
         else if(event == "gotItem_" + "sunstone")
         {
            if(!super.shellApi.checkHasItem("sunstone") && !_returnedBool)
            {
               showSunstone();
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               char2 = super.getEntityById("char2");
               char3 = super.getEntityById("char3");
               CharUtils.setAnim(char2,Score,false,0,0,true);
               RigAnimation(CharUtils.getRigAnim(char2)).ended.add(onCelebrateEnd);
               CharUtils.setAnim(char3,Stand,0,0,0,true);
            }
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         var char2:Entity = super.getEntityById("char2");
         CharUtils.setAnim(char2,Stand,false,0,0,true);
      }
      
      private function setupAttackers(numAttackers:int = 0) : void
      {
         var i:int = 0;
         var attackerEntity:Entity = null;
         var attackerSpatial:Spatial = null;
         var charGroup:CharacterGroup = null;
         var fsmControl:FSMControl = null;
         var stateCreator:FSMStateCreator = null;
         for(i = 1; i <= numAttackers; )
         {
            attackerEntity = super.getEntityById("attacker" + i);
            attackerEntity.add(new Motion());
            attackerEntity.add(new Sleep(false,true));
            attackerSpatial = attackerEntity.get(Spatial);
            charGroup = super.getGroupById("characterGroup") as CharacterGroup;
            charGroup.addFSM(attackerEntity);
            MotionTarget(attackerEntity.get(MotionTarget)).targetSpatial = this.player.get(Spatial);
            MotionTarget(attackerEntity.get(MotionTarget)).useSpatial = false;
            MotionControl(attackerEntity.get(MotionControl)).lockInput = true;
            MotionControl(attackerEntity.get(MotionControl)).forceTarget = true;
            fsmControl = new FSMControl();
            fsmControl.stateChange = new Signal();
            fsmControl.stateChange.add(onStateChange);
            attackerEntity.add(fsmControl);
            stateCreator = new FSMStateCreator();
            stateCreator.createCharacterStateSet(new <Class>[AztecStandState,AztecAttackState,AztecRetreatState,AztecHitRetreatState,AztecStompState],attackerEntity);
            AztecAttackState(fsmControl.getState("attack")).originalLocation = new Point(attackerSpatial.x,attackerSpatial.y);
            AztecRetreatState(fsmControl.getState("retreat")).originalLocation = new Point(attackerSpatial.x,attackerSpatial.y);
            fsmControl.setState("stand");
            i++;
         }
      }
      
      private function switchAttackersMode(numAttackers:int = 0, attack:Boolean = false) : void
      {
         var i:int = 0;
         var attackerEntity:Entity = null;
         var fsmControl:FSMControl = null;
         var hitCreator:HitCreator = null;
         var hitData:HazardHitData = null;
         for(i = 1; i <= numAttackers; )
         {
            attackerEntity = super.getEntityById("attacker" + i);
            fsmControl = attackerEntity.get(FSMControl);
            if(!attack)
            {
               (fsmControl.getState("stand") as AztecStandState).maskOn = true;
               (fsmControl.getState("stomp") as AztecStompState).maskOn = true;
               (fsmControl.getState("retreat") as AztecRetreatState).maskOn = true;
               (fsmControl.getState("attack") as AztecAttackState).maskOn = true;
               attackerEntity.remove(Hazard);
            }
            else
            {
               (fsmControl.getState("stand") as AztecStandState).maskOn = false;
               (fsmControl.getState("stomp") as AztecStompState).maskOn = false;
               (fsmControl.getState("retreat") as AztecRetreatState).maskOn = false;
               (fsmControl.getState("attack") as AztecAttackState).maskOn = false;
               hitCreator = new HitCreator();
               hitData = new HazardHitData();
               hitData.type = "guardHit";
               hitData.knockBackCoolDown = 0.75;
               hitData.knockBackVelocity = new Point(1800,500);
               hitData.velocityByHitAngle = false;
               attackerEntity = hitCreator.makeHit(attackerEntity,"hazard",hitData,this);
            }
            i++;
         }
      }
      
      private function onStateChange(type:String, entity:Entity) : void
      {
         var fsmControl:FSMControl = null;
         if(type == "stomp")
         {
            super.shellApi.triggerEvent("warrior_angry");
         }
         else if(type == "hit_retreat")
         {
            _wait = true;
            super.shellApi.triggerEvent("warrior_whack");
         }
         else if(type == "stand" && _wait)
         {
            _wait = false;
            fsmControl = entity.get(FSMControl);
            (fsmControl.getState(type) as AztecStandState).waitCounter = 4;
         }
      }
      
      private function setupSunstone() : void
      {
         var sunstone:MovieClip = this._hitContainer["sunstone"];
         _sunstoneEntity = TimelineUtils.convertClip(sunstone,this);
      }
      
      private function showSunstone(instant:Boolean = false) : void
      {
         _returnedBool = true;
         var timeline:Timeline = _sunstoneEntity.get(Timeline);
         if(instant)
         {
            timeline.gotoAndStop("stoneFixed");
         }
         else
         {
            timeline.gotoAndPlay("showStone");
         }
      }
      
      private function hideMask() : void
      {
         var charMask:Entity = super.getEntityById("char9");
         SkinUtils.setSkinPart(charMask,"item","empty",true);
      }
      
      private function hideGoggles() : void
      {
         var charGoggles:Entity = super.getEntityById("attacker1");
         SkinUtils.setSkinPart(charGoggles,"facial","empty",true);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

