package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.Draft;
   import game.components.motion.FollowTarget;
   import game.components.specialAbility.character.Balloon;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.data.specialAbility.SpecialAbilityData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.ConfettiBlast;
   import game.systems.motion.DraftSystem;
   import game.systems.specialAbility.character.BalloonSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class AddBalloon extends SpecialAbility
   {
      
      private var _balloonSystem:BalloonSystem;
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _stringColor:uint = 16777215;
      
      public var _stringThickness:Number = 1;
      
      public var _directional:Boolean = false;
      
      public var _offsetX:Number = 5;
      
      public var _offsetY:Number = -200;
      
      public var _knotX:Number = 0;
      
      public var _knotY:Number = 0;
      
      public var _rate:Number = 0.05;
      
      public var _gravity:Number;
      
      public var _clickable:Boolean = false;
      
      public var _linkedPrefix:String = "balloon_";
      
      private var _currentMultiple:uint;
      
      private const POP:String = "balloon_pop_0";
      
      private const POP_EFFECTS:uint = 3;
      
      private var charMotion:CharacterMotionControl;
      
      private var objectEntity:Entity;
      
      public function AddBalloon()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         specialClassLoaded = new Signal(SpecialAbilityData);
         trace("addballoon activate");
         if(!this.data.isActive)
         {
            charMotion = super.entity.get(CharacterMotionControl);
            trace("addballoon create");
            super.loadAsset(_swfPath,loadComplete);
            this.data.isActive = true;
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         var timeline:Timeline = null;
         var tailClip:MovieClip = null;
         var tail:Entity = null;
         if(!clip)
         {
            endBalloon();
            return;
         }
         if(charMotion == null && !isNaN(_gravity))
         {
            endBalloon();
            return;
         }
         var balloon:Balloon = new Balloon(super.entity);
         balloon.directional = _directional;
         balloon.restingPosition.x = _offsetX;
         balloon.restingPosition.y = _offsetY;
         balloon.knotPosition.x = _knotX;
         balloon.knotPosition.y = _knotY;
         balloon.stringColor = _stringColor;
         balloon.stringThickness = _stringThickness;
         if(clip.shape)
         {
            clip.shape.gotoAndStop(0);
         }
         var charspatial:Spatial = super.entity.get(Spatial);
         clip.x = charspatial.x + balloon.restingPosition.x;
         clip.y = charspatial.y + balloon.restingPosition.y;
         objectEntity = EntityUtils.createSpatialEntity(super.group,clip,super.entity.get(Display).container);
         data.entity = objectEntity;
         if(_clickable)
         {
            if(!clip.multiple)
            {
               InteractionCreator.addToEntity(objectEntity,["click"]);
               objectEntity.get(Interaction).click.addOnce(popBalloon);
            }
            ToolTipCreator.addToEntity(objectEntity);
         }
         objectEntity.add(balloon).add(new FollowTarget(charspatial,_rate)).add(new Id("balloon"));
         if(clip.anim)
         {
            timeline = TimelineUtils.convertClip(clip.anim,super.group).get(Timeline);
            objectEntity.add(timeline);
            tailClip = clip.anim.art.tail;
            if(tailClip != null)
            {
               tail = EntityUtils.createMovingTimelineEntity(super.group,tailClip,tailClip.parent,true);
               tail.add(new Draft(super.entity.get(Motion),2));
               if(!super.group.getSystem(DraftSystem))
               {
                  super.group.addSystem(new DraftSystem(),25);
               }
            }
         }
         specialClassLoaded.dispatch(data);
      }
      
      private function popBalloon(entity:Entity) : void
      {
         var pop:ConfettiBlast = new ConfettiBlast();
         pop.init(null,10,50);
         var ownerDisplay:DisplayObjectContainer = super.entity.get(Display).container;
         var balloonSpatial:Spatial = entity.get(Spatial);
         EmitterCreator.create(super.group,ownerDisplay,pop,balloonSpatial.x,balloonSpatial.y - balloonSpatial.height / 2);
         AudioUtils.play(super.group,"effects/" + "balloon_pop_0" + GeomUtils.randomInt(1,3) + ".mp3");
         super.shellApi.specialAbilityManager.removeSpecialAbility(super.entity,this.data.id);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var charState:String = null;
         var motion:Motion = null;
         if(_balloonSystem == null)
         {
            _balloonSystem = super.group.addSystem(new BalloonSystem(),25) as BalloonSystem;
         }
         if(this.data.isActive && charMotion != null && !isNaN(_gravity))
         {
            charState = CharUtils.getStateType(super.entity);
            motion = super.entity.get(Motion);
            charMotion.jumpDampener = 1.25;
            if(charState == "jump" || charState == "fall")
            {
               if(motion.velocity.y > 0)
               {
                  charMotion.gravity = _gravity;
               }
               else
               {
                  charMotion.gravity = MotionUtils.GRAVITY;
               }
            }
         }
      }
      
      private function endBalloon() : void
      {
         if(charMotion != null && !isNaN(_gravity))
         {
            charMotion.gravity = MotionUtils.GRAVITY;
            charMotion.jumpDampener = 1;
         }
         super.group.removeEntity(objectEntity);
         this.data.isActive = false;
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         endBalloon();
      }
   }
}

