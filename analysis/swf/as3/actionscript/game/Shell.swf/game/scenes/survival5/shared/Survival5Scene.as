package game.scenes.survival5.shared
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Hide;
   import game.components.entity.NPCDetector;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.EntityIdList;
   import game.components.input.Input;
   import game.components.motion.Proximity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.FrameData;
   import game.data.animation.FrameEvent;
   import game.data.animation.entity.PartAnimationData;
   import game.data.animation.entity.character.Alerted;
   import game.data.animation.entity.character.DuckDown;
   import game.data.animation.entity.character.DuckNinja;
   import game.data.animation.entity.character.FightStance;
   import game.data.animation.entity.character.Ride;
   import game.data.animation.entity.character.Sneeze;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.ThrowReady;
   import game.data.animation.entity.character.Tremble;
   import game.data.animation.entity.character.Walk;
   import game.data.animation.entity.character.WalkNinja;
   import game.nodes.hit.BitmapHitNode;
   import game.particles.FlameCreator;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TimedEntitySystem;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.survival2.shared.systems.HookSystem;
   import game.scenes.survival5.Survival5Events;
   import game.scenes.survival5.baseCamp.BaseCamp;
   import game.scenes.survival5.chase.Chase;
   import game.scenes.survival5.sawmill.Sawmill;
   import game.scenes.survival5.shared.whistle.ListenerData;
   import game.scenes.survival5.shared.whistle.WhistleListener;
   import game.scenes.survival5.shared.whistle.WhistleNode;
   import game.scenes.survival5.traps.Traps;
   import game.scenes.survival5.underground.Underground;
   import game.scenes.survival5.waterEdge.WaterEdge;
   import game.systems.entity.AnimationLoaderSystem;
   import game.systems.entity.NPCDetectionSystem;
   import game.systems.entity.character.states.StandState;
   import game.systems.entity.character.states.WalkState;
   import game.systems.motion.ThresholdSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class Survival5Scene extends PlatformerGameScene
   {
      
      public static const PATROL_SPEED:Number = 200;
      
      public static const INVESTIGATE_SPEED:Number = 400;
      
      public static const SNEAK_SPEED:Number = 120;
      
      public static const MAX_SPEED:Number = 800;
      
      private static const STICKS:String = "sticks";
      
      private static const HIDE:String = "hide";
      
      private static const FLAME:String = "flame";
      
      private static const RANDOM:String = "random";
      
      private var flameCount:Number = 0;
      
      private var _flameCreator:FlameCreator;
      
      private var _canSneak:Boolean = true;
      
      private var _dogTracking:Boolean = false;
      
      private var dogNeckOffsetX:Vector.<Number> = new Vector.<Number>();
      
      private var dogNeckOffsetY:Vector.<Number> = new Vector.<Number>();
      
      private var _animationLoader:AnimationLoaderSystem;
      
      private var _characterGroup:CharacterGroup;
      
      public var _events:Survival5Events;
      
      public var whistleListeners:Vector.<ListenerData> = new Vector.<ListenerData>();
      
      protected const SHARED_PREFIX:String = "scenes/survival5/shared/";
      
      protected var _audioGroup:AudioGroup;
      
      public function Survival5Scene()
      {
         super();
      }
      
      override protected function addCharacters() : void
      {
         super.addCharacters();
         _characterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         _characterGroup.preloadAnimations(new <Class>[Alerted,DuckNinja,FightStance,Ride,Stand,WalkNinja],this);
         _characterGroup.preloadAnimations(new <Class>[Walk],this,"creature");
         _animationLoader = super.getSystem(AnimationLoaderSystem) as AnimationLoaderSystem;
      }
      
      override protected function addBaseSystems() : void
      {
         super.addSystem(new ThresholdSystem());
         super.addSystem(new NPCDetectionSystem());
         super.addSystem(new TriggerHitSystem());
         super.addSystem(new BitmapSequenceSystem());
         super.addSystem(new TimedEntitySystem());
         super.addSystem(new HookSystem());
         super.addBaseSystems();
      }
      
      override public function destroy() : void
      {
         shellApi.eventTriggered.removeAll();
         super.destroy();
      }
      
      override public function loaded() : void
      {
         _events = events as Survival5Events;
         shellApi.eventTriggered.add(onEventTriggered);
         super.loaded();
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         setupEnvironmentalAssets();
         if(shellApi.checkEvent("island_incomplete"))
         {
            setUpListeners();
            setHuntingAnimations();
            createHuntingAnimations();
            setupSneakPlatforms();
         }
      }
      
      private function setupEnvironmentalAssets() : void
      {
         var child:DisplayObject = null;
         for each(child in _hitContainer)
         {
            if(child.name.indexOf("sticks") == 0)
            {
               setupSticks(child as MovieClip);
            }
            if(child.name.indexOf("hide") == 0)
            {
               setUpHideBushes(child as MovieClip);
            }
            if(child.name.indexOf("flame") == 0)
            {
               flameCount++;
            }
         }
         if(flameCount > 0)
         {
            setupFlames();
         }
      }
      
      private function setUpHideBushes(clip:MovieClip) : void
      {
         var hideable:Entity = EntityUtils.createSpatialEntity(this,clip);
         BitmapTimelineCreator.convertToBitmapTimeline(hideable,clip);
         InteractionCreator.addToEntity(hideable,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.addOnce(hideReached);
         sceneInteraction.validCharStates = new <String>["stand"];
         sceneInteraction.minTargetDelta = new Point(30,100);
         sceneInteraction.ignorePlatformTarget = false;
         hideable.add(sceneInteraction);
         ToolTipCreator.addToEntity(hideable);
      }
      
      private function hideReached(player:Entity, hideable:Entity) : void
      {
         var hide:Hide = player.get(Hide);
         var timeline:Timeline = hideable.get(Timeline);
         if(timeline)
         {
            timeline.play();
         }
         AudioUtils.play(this,"effects/grass_rustle_01.mp3");
         DisplayUtils.moveToOverUnder(player.get(Display).displayObject,hideable.get(Display).displayObject,false);
         var hideableSpatial:Spatial = hideable.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         playerSpatial.x = hideableSpatial.x;
         playerSpatial.y = hideableSpatial.y;
         CharUtils.setAnim(player,DuckDown);
         CharUtils.lockControls(player);
         hide.hidden = true;
         var flipRock:Entity = getEntityById("flip2");
         if(flipRock != null)
         {
            Interaction(flipRock.get(Interaction)).lock = true;
         }
         hideable.get(Interaction).click.addOnce(hiddenClick);
         var proxy:Proximity = new Proximity(50,hideable.get(Spatial));
         proxy.exited.add(Command.create(unHide,hideable));
         player.add(proxy);
      }
      
      private function unHide(player:Entity, hideable:Entity) : void
      {
         hiddenClick(hideable);
         SceneInteraction(hideable.get(SceneInteraction)).reached.remove(unHideReached);
         unHideReached(player,hideable);
      }
      
      private function hiddenClick(hideable:Entity) : void
      {
         var hide:Hide = player.get(Hide);
         var timeline:Timeline = hideable.get(Timeline);
         if(timeline)
         {
            timeline.play();
         }
         AudioUtils.play(this,"effects/grass_rustle_01.mp3");
         Display(player.get(Display)).moveToFront();
         CharUtils.setState(player,"stand");
         CharUtils.lockControls(player,false,false);
         hide.hidden = false;
         var flipRock:Entity = getEntityById("flip2");
         if(flipRock != null)
         {
            trace("unlock");
            Interaction(flipRock.get(Interaction)).lock = false;
         }
         hideable.get(SceneInteraction).reached.addOnce(unHideReached);
      }
      
      private function unHideReached(player:Entity, hideable:Entity) : void
      {
         hideable.get(SceneInteraction).reached.addOnce(hideReached);
         player.remove(Proximity);
      }
      
      private function setupSticks(clip:MovieClip) : void
      {
         var entity:Entity = null;
         var timeline:* = null;
         var number:String = clip.name.substr(6);
         var platformEntity:Entity = getEntityById("stickHit" + number);
         entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         entity.add(new Id(clip.name));
         TimelineUtils.convertClip(clip,this,entity,null,false);
         var animatedHit:TriggerHit = new TriggerHit(entity.get(Timeline));
         animatedHit.triggered = new Signal();
         if(shellApi.checkEvent("island_incomplete"))
         {
            animatedHit.triggered.add(caughtBySticks);
            animatedHit.triggerAfterAnimation = steppedOnSticks;
            platformEntity.add(animatedHit);
         }
      }
      
      private function setupFlames() : void
      {
         _flameCreator = new FlameCreator();
         _flameCreator.setup(this,super._hitContainer["flame1"],null,onFlameLoaded);
      }
      
      private function onFlameLoaded() : void
      {
         var audio:Audio = null;
         var audioRange:* = null;
         var clip:MovieClip = null;
         var flameEntity:Entity = null;
         var spatial:* = null;
         var number:uint = 0;
         for(number = 1; number < flameCount + 1; )
         {
            clip = super._hitContainer["flame" + number];
            flameEntity = _flameCreator.createFlame(this,clip,true);
            flameEntity.add(new Id("flame" + number));
            if(number == 0)
            {
               flameEntity.add(new AudioRange(600,0.02,2));
               _audioGroup.addAudioToEntity(flameEntity);
               audio = flameEntity.get(Audio);
               audio.playCurrentAction("random");
            }
            number++;
         }
      }
      
      private function createHuntingAnimations() : void
      {
         var frameData:FrameData = null;
         var frameEvent:FrameEvent = null;
         var number:int = 0;
         var fightStanceAnimation:FightStance = _animationLoader.animationLibrary.getAnimation(FightStance) as FightStance;
         var ninjaWalkAnimation:WalkNinja = _animationLoader.animationLibrary.getAnimation(WalkNinja) as WalkNinja;
         var rideAnimation:Ride = _animationLoader.animationLibrary.getAnimation(Ride) as Ride;
         var idleStandAnimation:Alerted = _animationLoader.animationLibrary.getAnimation(Alerted) as Alerted;
         var duckNinjaAnimation:DuckNinja = _animationLoader.animationLibrary.getAnimation(DuckNinja) as DuckNinja;
         for(number = 0; number < 11; )
         {
            frameData = new FrameData();
            frameData.index = fightStanceAnimation.data.frames.length;
            fightStanceAnimation.data.frames.push(frameData);
            number++;
         }
         fightStanceAnimation.data.duration = 34;
         var replacementData:PartAnimationData = rideAnimation.data.parts["arm1"];
         fightStanceAnimation.data.parts["arm1"] = replacementData;
         replacementData = rideAnimation.data.parts["arm2"];
         fightStanceAnimation.data.parts["arm2"] = replacementData;
         replacementData = rideAnimation.data.parts["hand1"];
         fightStanceAnimation.data.parts["hand1"] = replacementData;
         for(number = 0; number < fightStanceAnimation.data.duration - 1; )
         {
            fightStanceAnimation.data.parts["hand1"].kframes[number].y += 40;
            fightStanceAnimation.data.parts["hand1"].kframes[number].x += 40;
            number++;
         }
         replacementData = rideAnimation.data.parts["hand2"];
         fightStanceAnimation.data.parts["hand2"] = replacementData;
         for(number = 0; number < fightStanceAnimation.data.duration - 1; )
         {
            fightStanceAnimation.data.parts["hand2"].kframes[number].y += 70;
            fightStanceAnimation.data.parts["hand2"].kframes[number].x -= 25;
            number++;
         }
         replacementData = ninjaWalkAnimation.data.parts["foot1"];
         fightStanceAnimation.data.parts["foot1"] = replacementData;
         replacementData = ninjaWalkAnimation.data.parts["foot2"];
         fightStanceAnimation.data.parts["foot2"] = replacementData;
         replacementData = ninjaWalkAnimation.data.parts["leg1"];
         fightStanceAnimation.data.parts["leg1"] = replacementData;
         replacementData = ninjaWalkAnimation.data.parts["leg2"];
         fightStanceAnimation.data.parts["leg2"] = replacementData;
         replacementData = ninjaWalkAnimation.data.parts["body"];
         fightStanceAnimation.data.parts["body"] = replacementData;
         replacementData = ninjaWalkAnimation.data.parts["neck"];
         fightStanceAnimation.data.parts["neck"] = replacementData;
         fightStanceAnimation.data.frames[1].label = null;
         fightStanceAnimation.data.frames[22].events.pop();
         fightStanceAnimation.data.frames[9].label = "loop";
         frameEvent = new FrameEvent("gotoAndPlay","loop");
         fightStanceAnimation.data.frames[33].events.push(frameEvent);
         fightStanceAnimation.data.frames[10].label = "step";
         fightStanceAnimation.data.frames[21].label = "step";
         frameEvent = new FrameEvent("setEyes","mean","back");
         fightStanceAnimation.data.frames[10].events.push(frameEvent);
         frameEvent = new FrameEvent("setEyes","mean","front");
         fightStanceAnimation.data.frames[20].events.push(frameEvent);
         var creatureWalkAnimation:Walk = _animationLoader.animationLibrary.getAnimation(Walk,"creature") as Walk;
         for(number = 0; number < creatureWalkAnimation.data.duration; )
         {
            dogNeckOffsetY.push(creatureWalkAnimation.data.parts["neck"].kframes[number].y);
            dogNeckOffsetX.push(creatureWalkAnimation.data.parts["neck"].kframes[number].x);
            number++;
         }
         toggleDogTrack(true);
         _dogTracking = true;
         ninjaWalkAnimation.data.frames[0].events.pop();
         ninjaWalkAnimation.data.frames[0].events.pop();
         ninjaWalkAnimation.data.frames[0].events.pop();
         frameEvent = new FrameEvent("setEyes","open","front");
         ninjaWalkAnimation.data.frames[0].events.push(frameEvent);
         frameEvent = new FrameEvent("setPart","mouth","nessie_tourist");
         ninjaWalkAnimation.data.frames[0].events.push(frameEvent);
         ninjaWalkAnimation.data.frames[9].label = "loop";
         duckNinjaAnimation.data.frames[0].events.pop();
         duckNinjaAnimation.data.frames[0].events.pop();
         duckNinjaAnimation.data.frames[0].events.pop();
         frameEvent = new FrameEvent("setEyes","open","front");
         duckNinjaAnimation.data.frames[0].events.push(frameEvent);
         frameEvent = new FrameEvent("setPart","mouth","nessie_tourist");
         duckNinjaAnimation.data.frames[0].events.push(frameEvent);
      }
      
      protected function toggleDogTrack(tracking:Boolean = true) : void
      {
         var frameEvent:FrameEvent = null;
         var number:int = 0;
         var neckOffsetX:Number = NaN;
         var neckOffsetY:Number = NaN;
         var creatureWalkAnimation:Walk = _animationLoader.animationLibrary.getAnimation(Walk,"creature") as Walk;
         var footTweek:Number = 10;
         var bodyTweek:Number = 10;
         var rotationTweek:Number = 30;
         var eyeState:String = "squint";
         var pupilValue:String = "down";
         var mouthPart:String = "default";
         if(tracking != _dogTracking)
         {
            if(!tracking)
            {
               footTweek *= -1;
               bodyTweek *= -1;
               rotationTweek *= -1;
               eyeState = "mean_still";
               pupilValue = "front";
               mouthPart = "dogBite";
            }
            for(number = 0; number < creatureWalkAnimation.data.duration; )
            {
               creatureWalkAnimation.data.parts["arm1"].kframes[number].y += 2 * footTweek;
               creatureWalkAnimation.data.parts["arm2"].kframes[number].y += 2 * footTweek;
               creatureWalkAnimation.data.parts["hand1"].kframes[number].y -= footTweek;
               creatureWalkAnimation.data.parts["hand2"].kframes[number].y -= footTweek;
               creatureWalkAnimation.data.parts["hand1"].kframes[number].x -= 2 * footTweek;
               creatureWalkAnimation.data.parts["hand2"].kframes[number].x -= 2 * footTweek;
               creatureWalkAnimation.data.parts["foot1"].kframes[number].y -= footTweek;
               creatureWalkAnimation.data.parts["foot2"].kframes[number].y -= footTweek;
               creatureWalkAnimation.data.parts["foot1"].kframes[number].x += footTweek;
               creatureWalkAnimation.data.parts["foot2"].kframes[number].x += footTweek;
               neckOffsetX = dogNeckOffsetX[number] % 2 - 5;
               neckOffsetY = dogNeckOffsetY[number] % 5 + 70;
               if(!tracking)
               {
                  neckOffsetX = dogNeckOffsetX[number];
                  neckOffsetY = dogNeckOffsetY[number];
               }
               creatureWalkAnimation.data.parts["neck"].kframes[number].x = neckOffsetX;
               creatureWalkAnimation.data.parts["neck"].kframes[number].y = neckOffsetY;
               creatureWalkAnimation.data.parts["body"].kframes[number].y += bodyTweek;
               creatureWalkAnimation.data.parts["body"].kframes[number].rotation -= rotationTweek;
               number++;
            }
            for(number = 0; number < creatureWalkAnimation.data.frames[0].events.length; )
            {
               creatureWalkAnimation.data.frames[0].events.pop();
               number++;
            }
            frameEvent = new FrameEvent("setEyes",eyeState,pupilValue);
            creatureWalkAnimation.data.frames[0].events.push(frameEvent);
            frameEvent = new FrameEvent("setPart","mouth",mouthPart);
         }
      }
      
      protected function setHuntingAnimations() : void
      {
         var dogWalkState:WalkState = null;
         var fsmControl:FSMControl = null;
         var number:int = 0;
         var vanBurenWalkState:WalkState = null;
         var dog:Entity = getEntityById("dog");
         var vanBuren:Entity = getEntityById("buren");
         if(vanBuren)
         {
            fsmControl = vanBuren.get(FSMControl);
            if(!fsmControl)
            {
               fsmControl = _characterGroup.addFSM(vanBuren);
               fsmControl = vanBuren.get(FSMControl);
            }
            vanBurenWalkState = fsmControl.getState("walk") as WalkState;
            vanBurenWalkState.walkAnim = FightStance;
            cleanNPC(vanBuren);
         }
         if(dog)
         {
            fsmControl = dog.get(FSMControl);
            if(!fsmControl)
            {
               fsmControl = _characterGroup.addFSM(dog);
               fsmControl = dog.get(FSMControl);
            }
            dogWalkState = fsmControl.getState("walk") as WalkState;
            dogWalkState.walkAnim = Walk;
            cleanNPC(dog);
         }
      }
      
      protected function cleanNPC(entity:Entity) : void
      {
         var characterGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         EntityUtils.removeInteraction(entity);
         var displayObject:MovieClip = Display(entity.get(Display)).displayObject;
         displayObject.mouseChildren = false;
         displayObject.mouseEnabled = false;
         characterGroup.addAudio(entity);
      }
      
      private function setupSneakPlatforms() : void
      {
         var entity:Entity = null;
         var id:Id = null;
         var name:String = null;
         var triggerHit:TriggerHit = null;
         var node:BitmapHitNode = null;
         var bitmapHitNodes:NodeList = systemManager.getNodeList(BitmapHitNode);
         node = bitmapHitNodes.head;
         while(node)
         {
            entity = node.entity;
            id = entity.get(Id);
            if(id)
            {
               name = id.id;
               if(name.indexOf("sneak") >= 0)
               {
                  triggerHit = new TriggerHit();
                  triggerHit.triggered = new Signal();
                  triggerHit.offTriggered = new Signal();
                  triggerHit.triggered.add(sneakOn);
                  triggerHit.offTriggered.add(sneakOff);
                  entity.add(triggerHit).add(new EntityIdList());
               }
            }
            node = node.next;
         }
      }
      
      protected function sneakOn() : void
      {
         var fsmControl:FSMControl = null;
         var motionControl:CharacterMotionControl = null;
         var walkState:WalkState = null;
         var standState:StandState = null;
         if(_canSneak)
         {
            fsmControl = player.get(FSMControl);
            motionControl = player.get(CharacterMotionControl);
            walkState = fsmControl.getState("walk") as WalkState;
            walkState.walkAnim = WalkNinja;
            standState = fsmControl.getState("stand") as StandState;
            standState.standAnim = DuckNinja;
            motionControl.maxVelocityX = 120;
         }
      }
      
      protected function sneakOff() : void
      {
         var fsmControl:FSMControl = player.get(FSMControl);
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         var walkState:WalkState = fsmControl.getState("walk") as WalkState;
         walkState.walkAnim = Walk;
         var standState:StandState = fsmControl.getState("stand") as StandState;
         standState.standAnim = Stand;
         motionControl.maxVelocityX = 800;
      }
      
      private function setUpListeners() : void
      {
         var data:ListenerData = null;
         var entity:Entity = null;
         var whistleListener:WhistleListener = null;
         var sleep:Sleep = null;
         var i:int = 0;
         var detector:NPCDetector = null;
         var characterMotionControl:CharacterMotionControl = null;
         addSystem(new NPCDetectionSystem(),12);
         player.add(new Hide());
         for(i = 0; i < whistleListeners.length; )
         {
            data = whistleListeners[i];
            entity = getEntityById(data.id);
            if(entity != null)
            {
               sleep = entity.get(Sleep);
               sleep.sleeping = false;
               sleep.ignoreOffscreenSleep = true;
               detector = new NPCDetector(data.lookDistance,-Spatial(entity.get(Spatial)).height / 2);
               detector.detected.addOnce(Command.create(playerDetected,entity,data.caughtPlayer));
               characterMotionControl = new CharacterMotionControl();
               characterMotionControl.maxVelocityX = 120;
               whistleListener = new WhistleListener(data.listenArea,data.inspectTime,data.patrolTime,data.alphaPoint,data.betaPoint);
               entity.add(whistleListener).add(detector).add(characterMotionControl).add(new AudioRange(600,0,1,Sine.easeIn));
               _audioGroup.addAudioToEntity(entity);
               if(data.alphaPoint && data.betaPoint)
               {
                  moveToAlphaPoint(entity);
               }
            }
            i++;
         }
      }
      
      protected function moveToAlphaPoint(character:Entity) : void
      {
         var audio:Audio = null;
         var motionControl:CharacterMotionControl = null;
         var listener:WhistleListener = character.get(WhistleListener);
         if(character.get(Id).id == "dog")
         {
            audio = character.get(Audio);
            if(audio.isPlaying("effects/dog_sniffing_01_loop.mp3"))
            {
               audio.stopActionAudio("random");
            }
         }
         if(listener && !listener.inspecting)
         {
            motionControl = character.get(CharacterMotionControl);
            motionControl.maxVelocityX = 120;
            listener.alphaNext = false;
            SceneUtil.addTimedEvent(this,new TimedEvent(listener.patrolTime,1,Command.create(moveToNextPoint,character,listener.alphaPoint.x,listener.alphaPoint.y,true,moveToBetaPoint)));
         }
      }
      
      protected function moveToBetaPoint(character:Entity) : void
      {
         var audio:Audio = null;
         var motionControl:CharacterMotionControl = null;
         var listener:WhistleListener = character.get(WhistleListener);
         if(character.get(Id).id == "dog")
         {
            audio = character.get(Audio);
            if(audio.isPlaying("effects/dog_sniffing_01_loop.mp3"))
            {
               audio.stopActionAudio("random");
            }
         }
         if(listener && !listener.inspecting)
         {
            motionControl = character.get(CharacterMotionControl);
            motionControl.maxVelocityX = 120;
            listener.alphaNext = true;
            SceneUtil.addTimedEvent(this,new TimedEvent(listener.patrolTime,1,Command.create(moveToNextPoint,character,listener.betaPoint.x,listener.betaPoint.y,true,moveToAlphaPoint)));
         }
      }
      
      protected function moveToNextPoint(character:Entity, targetX:Number, targetY:Number, lockControl:Boolean = false, handler:Function = null, minTargetDelta:Point = null) : void
      {
         var audio:Audio = null;
         var listener:WhistleListener = character.get(WhistleListener);
         if(listener && !listener.inspecting)
         {
            if(character.get(Id).id == "dog")
            {
               audio = character.get(Audio);
               audio.playCurrentAction("random");
            }
            CharUtils.moveToTarget(character,targetX,targetY,false,handler,minTargetDelta);
         }
      }
      
      private function playerDetected(player:Entity, entity:Entity, listener:Function) : void
      {
         var whistleListener:WhistleListener = null;
         var input:Input = shellApi.inputEntity.get(Input);
         if(!input.lockInput)
         {
            whistleListener = entity.get(WhistleListener);
            whistleListener.inspecting = true;
            setPlayerCaught();
         }
         var audio:Audio = entity.get(Audio);
         if(audio.isPlaying("effects/dog_sniffing_01_loop.mp3"))
         {
            audio.stopActionAudio("random");
         }
         SceneUtil.setCameraTarget(this,entity);
         setSpotState(entity);
         CharUtils.setState(entity,"stand");
         var motionControl:CharacterMotionControl = entity.get(CharacterMotionControl);
         motionControl.maxVelocityX = 400;
         var spatial:Spatial = entity.get(Spatial);
         CharUtils.moveToTarget(entity,spatial.x,spatial.y);
         var id:Id = entity.get(Id);
         if(id.id == "dog")
         {
            toggleDogTrack(false);
            _dogTracking = false;
            SceneUtil.delay(this,1,Command.create(walkToPlayer,entity,listener));
         }
         else
         {
            SceneUtil.delay(this,2,Command.create(listener,entity));
         }
      }
      
      private function caughtBySticks(... args) : void
      {
         setPlayerCaught(false);
      }
      
      protected function setPlayerCaught(moveToPosition:Boolean = true) : void
      {
         var pos:Spatial = null;
         var fsmControl:FSMControl = player.get(FSMControl);
         fsmControl.setState("idle");
         var standState:StandState = fsmControl.getState("stand") as StandState;
         standState.standAnim = Tremble;
         fsmControl.setState("stand");
         if(moveToPosition)
         {
            pos = player.get(Spatial);
            CharUtils.moveToTarget(player,pos.x,pos.y);
         }
         MotionUtils.zeroMotion(player);
         SceneUtil.zeroRotation(player);
         SceneUtil.lockInput(this);
         CharUtils.lockControls(player);
      }
      
      protected function setSpotState(catcher:Entity) : void
      {
         var stand:Stand = null;
         var frameEvent:FrameEvent = null;
         var number:int = 0;
         var fsmControl:FSMControl = catcher.get(FSMControl);
         var standState:StandState = fsmControl.getState("stand") as StandState;
         var walkState:WalkState = fsmControl.getState("walk") as WalkState;
         walkState.walkAnim = Walk;
         var id:String = catcher.get(Id).id;
         if(id == "buren")
         {
            standState.standAnim = ThrowReady;
            AudioUtils.play(this,"effects/tally_ho_01.mp3");
         }
         else
         {
            stand = _animationLoader.animationLibrary.getAnimation(Stand,"creature") as Stand;
            for(number = 0; number < stand.data.frames[0].events.length; )
            {
               stand.data.frames[0].events.pop();
               number++;
            }
            frameEvent = new FrameEvent("setPart","mouth","dogBite");
            stand.data.frames[0].events.push(frameEvent);
            frameEvent = new FrameEvent("setEyes","mean","forward");
            stand.data.frames[0].events.push(frameEvent);
            standState.standAnim = Stand;
            AudioUtils.play(this,"effects/dog_bark_01.mp3");
         }
      }
      
      private function walkToPlayer(catcher:Entity, listener:Function) : void
      {
         setCaughtState(catcher);
         var playerSpatial:Spatial = player.get(Spatial);
         CharUtils.moveToTarget(catcher,playerSpatial.x,playerSpatial.y,true,null,new Point(100,100));
         SceneUtil.delay(this,1,Command.create(listener,catcher));
      }
      
      protected function setCaughtState(catcher:Entity) : void
      {
         var fsmControl:FSMControl = catcher.get(FSMControl);
         var standState:StandState = fsmControl.getState("stand") as StandState;
         standState.standAnim = Stand;
      }
      
      public function caughtByDog(... args) : void
      {
         SceneUtil.lockInput(this,false);
         var dogPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         dogPopup.updateText("You were caught! You\'ll need to be more careful.","Try Again");
         dogPopup.configData("dogPopup.swf","scenes/survival5/shared/");
         dogPopup.popupRemoved.addOnce(reloadScene);
         addChildGroup(dogPopup);
      }
      
      public function reloadScene(... args) : void
      {
         switch(shellApi.sceneName)
         {
            case "BaseCamp":
               shellApi.loadScene(BaseCamp);
               break;
            case "Chase":
               shellApi.loadScene(Chase);
               break;
            case "Sawmill":
               shellApi.loadScene(Sawmill);
               break;
            case "Traps":
               shellApi.loadScene(Traps);
               break;
            case "Underground":
               shellApi.loadScene(Underground);
               break;
            case "WaterEdge":
               shellApi.loadScene(WaterEdge);
         }
      }
      
      protected function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var fsm:FSMControl = null;
         if(event == "use_whistle")
         {
            fsm = player.get(FSMControl);
            if(fsm.state.type != "stand")
            {
               fsm.stateChange = new Signal();
               fsm.stateChange.add(checkState);
            }
            else
            {
               checkState("stand",player);
            }
         }
         else if(event == "no_use_gear")
         {
            Dialog(player.get(Dialog)).sayById("no_use_gear");
         }
         else if(event == "no_use_rope")
         {
            Dialog(player.get(Dialog)).sayById("no_use_rope");
         }
      }
      
      private function checkState(type:String, entity:Entity) : void
      {
         var timeline:Timeline = null;
         if(type == "stand")
         {
            CharUtils.setAnim(player,Sneeze);
            SkinUtils.setSkinPart(player,"item","wwwhistle",false);
            timeline = player.get(Timeline);
            timeline.handleLabel("ending",activateFsm);
            timeline.handleLabel("fire",playWhistleSound);
            FSMControl(player.get(FSMControl)).stateChange = null;
         }
      }
      
      private function playWhistleSound() : void
      {
         AudioUtils.play(this,"effects/whistle_blow_01.mp3");
         SkinUtils.emptySkinPart(player,"item",false);
      }
      
      private function activateFsm() : void
      {
         respondToNoise();
         FSMControl(player.get(FSMControl)).active = true;
      }
      
      private function steppedOnSticks() : void
      {
         var walkState:WalkState = null;
         var node:WhistleNode = null;
         var listenArea:Rectangle = null;
         var id:Id = null;
         var spatial:Spatial = player.get(Spatial);
         var whistleNodes:NodeList = systemManager.getNodeList(WhistleNode);
         node = whistleNodes.head;
         for(; node; node = node.next)
         {
            listenArea = node.listener.listenArea;
            if(listenArea != null)
            {
               if(!listenArea.contains(spatial.x,spatial.y))
               {
                  continue;
               }
               if(listenArea.contains(spatial.x,spatial.y))
               {
                  walkState = node.fsmControl.getState("walk") as WalkState;
                  walkState.walkAnim = Walk;
                  node.listener.inspecting = true;
               }
            }
            id = node.id;
            node.motionControl.maxVelocityX = 400;
            if(id.id == "dog")
            {
               toggleDogTrack(false);
               _dogTracking = false;
               CharUtils.moveToTarget(node.entity,spatial.x,spatial.y - 100,true,caughtBySticks);
            }
            else
            {
               CharUtils.moveToTarget(node.entity,spatial.x,spatial.y,true,caughtBySticks);
            }
         }
      }
      
      private function respondToNoise() : void
      {
         var walkState:WalkState = null;
         var node:WhistleNode = null;
         var listenArea:Rectangle = null;
         var id:Id = null;
         var audio:Audio = null;
         var spatial:Spatial = player.get(Spatial);
         var whistleNodes:NodeList = systemManager.getNodeList(WhistleNode);
         node = whistleNodes.head;
         for(; node; node = node.next)
         {
            listenArea = node.listener.listenArea;
            if(listenArea != null)
            {
               if(!listenArea.contains(spatial.x,spatial.y))
               {
                  continue;
               }
               if(listenArea.contains(spatial.x,spatial.y))
               {
                  walkState = node.fsmControl.getState("walk") as WalkState;
                  walkState.walkAnim = Walk;
                  node.listener.inspecting = true;
               }
            }
            id = node.id;
            if(id.id == "dog")
            {
               toggleDogTrack(false);
               _dogTracking = false;
               audio = node.entity.get(Audio);
               if(audio.isPlaying("effects/dog_sniffing_01_loop.mp3"))
               {
                  audio.stopActionAudio("random");
               }
            }
            node.motionControl.maxVelocityX = 400;
            CharUtils.moveToTarget(node.entity,spatial.x,node.spatial.y,true,inspect,new Point(100,100));
         }
      }
      
      private function inspect(entity:Entity) : void
      {
         var motionControl:CharacterMotionControl = entity.get(CharacterMotionControl);
         motionControl.maxVelocityX = 120;
         var delayTime:Number = Number(WhistleListener(entity.get(WhistleListener)).inspectTime);
         if(delayTime >= 0)
         {
            SceneUtil.delay(this,delayTime,Command.create(goBackToBusiness,entity));
         }
      }
      
      public function goBackToBusiness(entity:Entity) : void
      {
         var id:Id = entity.get(Id);
         var listener:WhistleListener = entity.get(WhistleListener);
         var fsmControl:FSMControl = entity.get(FSMControl);
         var walkState:WalkState = fsmControl.getState("walk") as WalkState;
         if(id.id == "buren")
         {
            walkState.walkAnim = FightStance;
         }
         else
         {
            toggleDogTrack(true);
            _dogTracking = true;
            walkState.walkAnim = Walk;
         }
         listener.inspecting = false;
         if(listener.alphaPoint && listener.betaPoint)
         {
            if(listener.alphaNext)
            {
               moveToAlphaPoint(entity);
            }
            else
            {
               moveToBetaPoint(entity);
            }
         }
         _canSneak = true;
      }
   }
}

