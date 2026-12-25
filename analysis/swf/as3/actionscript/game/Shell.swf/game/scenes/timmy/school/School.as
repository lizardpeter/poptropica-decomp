package game.scenes.timmy.school
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import fl.motion.easing.Quadratic;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Talk;
   import game.components.entity.character.part.SkinPart;
   import game.components.hit.CurrentHit;
   import game.components.hit.Item;
   import game.components.hit.ValidHit;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.render.PlatformDepthCollider;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.Sit;
   import game.data.animation.entity.character.Throw;
   import game.data.scene.characterDialog.DialogData;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.timmy.TimmyScene;
   import game.scenes.timmy.timmysStreet.TimmysStreet;
   import game.systems.entity.character.CharacterDepthSystem;
   import game.systems.entity.character.states.movieClip.MCStandState;
   import game.systems.hit.ItemHitSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.hud.Hud;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class School extends TimmyScene
   {
      
      private var _quizing_rollo:Boolean = false;
      
      private var _molly:Entity;
      
      private var _rollo:Entity;
      
      private var _panic:int = 0;
      
      private var _totalClimb:Entity;
      
      private var _totalStuck:Entity;
      
      private var _logoTimeline:Timeline;
      
      private var _totalMissle:Entity;
      
      private var _cameraEntity:Entity;
      
      private const TOTAL_SLIDE_X:Number = 1470;
      
      private const PANIC:String = "panic";
      
      private const GARBANZO:String = "tf_garbanzo_man_head";
      
      private const HIGHER:String = "higher";
      
      private const OVER:String = "over";
      
      private const END_TEST:String = "end_test";
      
      private const UNLOCK:String = "unlock";
      
      private const GARBAGE_TRUCK:String = "garbageTruck";
      
      private const ON_TOWER:String = "on_tower";
      
      public function School()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/timmy/school/";
         super.init(container);
      }
      
      override protected function addBaseSystems() : void
      {
         if(!super.getSystem(CharacterDepthSystem))
         {
            addSystem(new CharacterDepthSystem());
         }
         addSystem(new ThresholdSystem());
         addSystem(new TriggerHitSystem());
         super.addBaseSystems();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupAssets();
         addItemHitSystem();
      }
      
      private function setupAssets() : void
      {
         var display:Display = null;
         var entity:* = null;
         var spatial:Spatial = null;
         var handbookPage:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var sleep:Sleep = null;
         var shake:ShakeMotion = null;
         var fsmControl:FSMControl = null;
         var standState:MCStandState = null;
         var dialog:Dialog = null;
         var truck:Entity = null;
         var cat:Entity = null;
         var mouth:Entity = null;
         var timeline:Timeline = null;
         var talk:Talk = null;
         _molly = getEntityById("molly");
         _rollo = getEntityById("rollo");
         if(_rollo && _rollo.has(Npc))
         {
            Npc(_rollo.get(Npc)).ignoreDepth = true;
         }
         if(_molly && _molly.has(Npc))
         {
            Npc(_molly.get(Npc)).ignoreDepth = true;
         }
         player.remove(PlatformDepthCollider);
         var highQuality:Boolean = PerformanceUtils.qualityLevel < 100 ? false : true;
         if(highQuality)
         {
            addSystem(new ShakeMotionSystem());
         }
         _characterGroup.addFSM(_rollo,true,null,"",true);
         _audioGroup.addAudioToEntity(_rollo);
         sceneInteraction = _rollo.get(SceneInteraction);
         sceneInteraction.reached.add(talkToRollo);
         var validHit:ValidHit = new ValidHit("inSlide");
         validHit.inverse = true;
         _total.add(new ValidHit("ground","baseGround"));
         player.add(validHit);
         validHit = new ValidHit("inSlide");
         validHit.inverse = true;
         _rollo.add(validHit);
         CharUtils.setDirection(_rollo,true);
         _logoTimeline = EntityUtils.getChildById(_rollo,"stanford").get(Timeline);
         _logoTimeline.gotoAndStop(1);
         var slide:Entity = makeEntity(_hitContainer["slide"]);
         var totalUpClip:MovieClip = _hitContainer["totalUp"];
         var totalDownClip:MovieClip = _hitContainer["totalDown"];
         totalUpClip.mouseChildren = false;
         totalUpClip.mouseEnabled = false;
         totalDownClip.mouseChildren = false;
         totalDownClip.mouseEnabled = false;
         if(shellApi.checkEvent("got_detective_log_page_5"))
         {
            _characterGroup.addFSM(_molly,true,null,"",true);
            handbookPage = makeEntity(_hitContainer["handbookPage"],null,null,false,PerformanceUtils.defaultBitmapQuality + 2);
            if(!shellApi.checkEvent("got_detective_log_page_6"))
            {
               display = _molly.get(Display);
               display.visible = false;
               sleep = _molly.get(Sleep);
               if(!sleep)
               {
                  sleep = new Sleep();
                  _molly.add(sleep);
               }
               sleep.sleeping = true;
               sleep.ignoreOffscreenSleep = true;
               spatial = _rollo.get(Spatial);
               _cameraEntity = getEntityById("camera");
               shake = new ShakeMotion(new RectangleZone(-10,-10,10,10));
               shake.active = false;
               _cameraEntity.add(shake).add(new SpatialAddition());
               if(!shellApi.checkEvent("freed_rollo"))
               {
                  CharUtils.setDirection(_rollo,false);
                  _logoTimeline.gotoAndStop(0);
                  validHit.inverse = false;
                  spatial.x = 850;
                  spatial.y = 590;
                  if(PerformanceUtils.qualityLevel <= 60)
                  {
                     super.convertContainer(totalUpClip,PerformanceUtils.defaultBitmapQuality + 1);
                  }
                  _totalClimb = EntityUtils.createMovingTimelineEntity(this,totalUpClip,null,false);
                  display = _totalClimb.get(Display);
                  display.visible = false;
                  if(PerformanceUtils.qualityLevel <= 60)
                  {
                     super.convertContainer(totalDownClip,PerformanceUtils.defaultBitmapQuality + 1);
                  }
                  _totalStuck = EntityUtils.createMovingTimelineEntity(this,totalDownClip,null,false);
                  display = handbookPage.get(Display);
                  display.visible = false;
                  fsmControl = _rollo.get(FSMControl);
                  standState = fsmControl.getState("stand") as MCStandState;
                  standState.standLabel = "stuck";
                  dialog = _rollo.get(Dialog);
                  dialog.faceSpeaker = false;
                  DisplayUtils.moveToOverUnder(Display(_rollo.get(Display)).displayObject,Display(_totalStuck.get(Display)).displayObject,false);
               }
               else if(!shellApi.checkEvent("freed_total"))
               {
                  _hitContainer.removeChild(totalUpClip);
                  if(PerformanceUtils.qualityLevel <= 60)
                  {
                     super.convertContainer(totalDownClip,PerformanceUtils.defaultBitmapQuality + 1);
                  }
                  _totalStuck = EntityUtils.createMovingTimelineEntity(this,totalDownClip,null,true);
                  sceneInteraction = new SceneInteraction();
                  sceneInteraction.reached.add(inspectTotal);
                  Timeline(_totalStuck.get(Timeline)).gotoAndPlay("idle");
                  _totalStuck.add(sceneInteraction);
                  ToolTipCreator.addToEntity(_totalStuck,"click");
                  InteractionCreator.addToEntity(_totalStuck,["click"]);
                  display = handbookPage.get(Display);
                  display.visible = false;
                  _panic = checkRolloFear();
                  DisplayUtils.moveToOverUnder(Display(_rollo.get(Display)).displayObject,Display(_totalStuck.get(Display)).displayObject,true);
                  setTotalAtSlide();
               }
               else
               {
                  _hitContainer.removeChild(totalUpClip);
                  totalDownClip.gotoAndStop("end");
                  super.convertToBitmapSprite(totalDownClip,null,true,PerformanceUtils.defaultBitmapQuality);
                  InteractionCreator.addToEntity(handbookPage,["click"]);
                  ToolTipCreator.addToEntity(handbookPage);
                  sceneInteraction = new SceneInteraction();
                  sceneInteraction.reached.addOnce(getHandbookPage);
                  handbookPage.add(sceneInteraction).add(new Item());
                  spatial = handbookPage.get(Spatial);
                  spatial.x = spatial.x - 50;
                  spatial.y = 700;
                  DisplayUtils.moveToOverUnder(Display(_rollo.get(Display)).displayObject,Display(handbookPage.get(Display)).displayObject,false);
               }
               _totalMissle = makeEntity(_hitContainer["totalMissle"]);
               Display(_totalMissle.get(Display)).visible = false;
               _hitContainer.removeChild(_hitContainer["cat"]);
            }
            else
            {
               spatial = _molly.get(Spatial);
               spatial.x = 550;
               sceneInteraction = _molly.get(SceneInteraction);
               sceneInteraction.reached.add(talkToMolly);
               _hitContainer.removeChild(_hitContainer["handbookPage"]);
               _hitContainer.removeChild(_hitContainer["totalMissle"]);
               _hitContainer.removeChild(totalUpClip);
               totalDownClip.gotoAndStop("end");
               super.convertToBitmapSprite(totalDownClip,null,true,PerformanceUtils.defaultBitmapQuality);
               if(shellApi.checkItemEvent("money"))
               {
                  display = _molly.get(Display);
                  display.displayObject["shoes"].alpha = 1;
                  truck = makeAutomobile(this,_hitContainer["garbageTruck"]);
                  if(!shellApi.checkEvent("returned_cat"))
                  {
                     if(PerformanceUtils.qualityLevel <= 60)
                     {
                        super.convertContainer(_hitContainer["cat"],PerformanceUtils.defaultBitmapQuality + 1);
                     }
                     cat = EntityUtils.createMovingTimelineEntity(this,_hitContainer["cat"],null,false);
                     Timeline(cat.get(Timeline)).gotoAndPlay("drop");
                     _audioGroup.addAudioToEntity(cat);
                     Display(cat.get(Display)).visible = false;
                  }
                  else
                  {
                     if(PerformanceUtils.qualityLevel <= 60)
                     {
                        super.convertContainer(_hitContainer["cat"],PerformanceUtils.defaultBitmapQuality + 1);
                     }
                     cat = EntityUtils.createMovingTimelineEntity(this,_hitContainer["cat"],null,true);
                     Timeline(cat.get(Timeline)).gotoAndPlay("idle");
                     _audioGroup.addAudioToEntity(cat);
                     mouth = EntityUtils.getChildById(_molly,"mouth");
                     timeline = mouth.get(Timeline);
                     timeline.gotoAndStop("happyIdle");
                     talk = _molly.get(Talk);
                     talk.talkLabel = "happyTalk";
                     talk.mouthDefaultLabel = "happyIdle";
                     _audioGroup.addAudioToEntity(cat);
                     ToolTipCreator.addToEntity(cat,"click");
                     InteractionCreator.addToEntity(cat,["click"]);
                     sceneInteraction = new SceneInteraction();
                     sceneInteraction.reached.add(playWithKitty);
                     cat.add(sceneInteraction);
                  }
               }
               else
               {
                  _hitContainer.removeChild(_hitContainer["garbageTruck"]);
                  _hitContainer.removeChild(_hitContainer["cat"]);
               }
            }
         }
         else
         {
            removeEntity(_molly);
            _molly = null;
            spatial = _rollo.get(Spatial);
            spatial.x = 1520;
            _hitContainer.removeChild(totalUpClip);
            _hitContainer.removeChild(_hitContainer["cat"]);
            _hitContainer.removeChild(_hitContainer["handbookPage"]);
            _hitContainer.removeChild(_hitContainer["totalMissle"]);
            totalDownClip.gotoAndStop("pop");
            super.convertToBitmapSprite(totalDownClip,_hitContainer,true,PerformanceUtils.defaultBitmapQuality);
         }
         DisplayUtils.moveToTop(Display(_total.get(Display)).displayObject);
         DisplayUtils.moveToTop(Display(player.get(Display)).displayObject);
         setupHorse();
         setupSlide();
      }
      
      public function addItemHitSystem() : void
      {
         var itemHitSystem:ItemHitSystem = getSystem(ItemHitSystem) as ItemHitSystem;
         if(!itemHitSystem)
         {
            itemHitSystem = new ItemHitSystem();
            addSystem(itemHitSystem,12);
         }
         itemHitSystem.gotItem.removeAll();
         itemHitSystem.gotItem.add(itemHit);
      }
      
      public function itemHit(entity:Entity) : void
      {
         var id:Id = entity.get(Id);
         if(id.id == "handbookPage")
         {
            getHandbookPage();
         }
         else
         {
            _itemGroup.showAndGetItem("pole",null,null,null,entity);
         }
      }
      
      private function getHandbookPage(player:Entity = null, handbookPage:Entity = null) : void
      {
         shellApi.completeEvent("got_detective_log_page_6");
         showDetectivePage(6,enterMolly);
         if(handbookPage)
         {
            removeEntity(getEntityById("handbookPage"));
         }
      }
      
      private function stopConversation(dialogData:DialogData = null) : void
      {
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(talkToRollo);
         _rollo.add(sceneInteraction);
         _quizing_rollo = false;
         ToolTipCreator.addToEntity(_rollo,"click");
         CharUtils.lockControls(player,false,false);
         var slideInteraction:Entity = getEntityById("slideInteraction");
         sceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(canSlide);
         slideInteraction.add(sceneInteraction);
         ToolTipCreator.addToEntity(slideInteraction,"click");
         if(!shellApi.checkEvent("freed_total"))
         {
            ToolTipCreator.addToEntity(_totalStuck,"click");
            InteractionCreator.addToEntity(_totalStuck,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.add(inspectTotal);
            _totalStuck.add(sceneInteraction);
         }
         var hud:Hud = getGroupById("hud") as Hud;
         hud.show(true);
         var dialog:Dialog = player.get(Dialog);
         dialog.allowOverwrite = false;
      }
      
      private function checkRolloFear() : Number
      {
         var number:int = 0;
         var totalTimeline:Timeline = null;
         var displayObject:DisplayObject = Display(_rollo.get(Display)).displayObject;
         var panic:Number = 0;
         var audio:Audio = _rollo.get(Audio);
         for(number = 3; number > 0; )
         {
            if(shellApi.checkEvent("scared_rollo_" + number))
            {
               if(panic == 0)
               {
                  displayObject["shake" + number].alpha = 1;
                  displayObject["face"].alpha = 0;
                  displayObject["hair"].alpha = 0;
                  displayObject["pupils"].alpha = 0;
                  displayObject["head"].alpha = 0;
                  panic = number;
               }
               audio.playCurrentAction("panic" + number);
            }
            number--;
         }
         if(panic >= 2 && !shellApi.checkEvent("freed_total"))
         {
            totalTimeline = _totalStuck.get(Timeline);
            totalTimeline.gotoAndPlay("shake");
         }
         return panic;
      }
      
      private function playWithKitty($player:Entity, $cat:Entity) : void
      {
         var molly:Entity = getEntityById("molly");
         var dialog:Dialog = molly.get(Dialog);
         dialog.sayById("likes_you");
         var audio:Audio = $cat.get(Audio);
         audio.playCurrentAction("trigger");
      }
      
      private function setupHorse() : void
      {
         var clip:MovieClip = _hitContainer["horseVis"];
         var entity:Entity = makeEntity(clip);
         var horse:Entity = getEntityById("horse");
         Display(horse.get(Display)).isStatic = false;
         EntityUtils.followTarget(entity,horse);
         _audioGroup.addAudioToEntity(horse);
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.triggered.add(onHorse);
         triggerHit.offTriggered = new Signal();
         triggerHit.offTriggered.add(offHorse);
         horse.add(triggerHit).add(new Tween());
      }
      
      private function onHorse() : void
      {
         var horse:Entity = getEntityById("horse");
         var audio:Audio = horse.get(Audio);
         var tween:Tween = horse.get(Tween);
         var spatial:Spatial = horse.get(Spatial);
         audio.playCurrentAction("trigger");
         tween.to(spatial,1,{
            "y":565,
            "ease":Quadratic.easeOut
         });
      }
      
      private function offHorse() : void
      {
         var horse:Entity = getEntityById("horse");
         var audio:Audio = horse.get(Audio);
         var tween:Tween = horse.get(Tween);
         var spatial:Spatial = horse.get(Spatial);
         audio.playCurrentAction("trigger_out");
         tween.to(spatial,1,{
            "y":548,
            "ease":Quadratic.easeOut
         });
      }
      
      private function setupSlide() : void
      {
         var slideInteraction:Entity = getEntityById("slideInteraction");
         var sceneInteraction:SceneInteraction = slideInteraction.get(SceneInteraction);
         sceneInteraction.reached.add(canSlide);
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.triggered.add(moveBehindTotal);
         triggerHit.offTriggered = new Signal();
         triggerHit.offTriggered.add(addNpcToTotal);
         var stairs:Entity = getEntityById("stairs");
         stairs.add(triggerHit);
      }
      
      private function moveBehindTotal() : void
      {
         if(shellApi.checkEvent("total_following") || shellApi.checkEvent("total_present"))
         {
            Npc(_total.get(Npc)).ignoreDepth = true;
            DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_total.get(Display)).displayObject,false);
         }
      }
      
      private function addNpcToTotal() : void
      {
         if(shellApi.checkEvent("total_following") || shellApi.checkEvent("total_present"))
         {
            Npc(_total.get(Npc)).ignoreDepth = false;
         }
      }
      
      private function canSlide(player:Entity, slideInteraction:Entity) : void
      {
         var currentHit:CurrentHit = null;
         var topStair:Entity = null;
         var motionControl:CharacterMotionControl = null;
         var motion:Motion = null;
         var spatial:Spatial = null;
         var timeline:Timeline = null;
         var dialog:Dialog = null;
         if(!shellApi.checkEvent("got_detective_log_page_5") || shellApi.checkEvent("got_detective_log_page_5") && shellApi.checkEvent("freed_total"))
         {
            currentHit = player.get(CurrentHit);
            topStair = getEntityById("stairs");
            if(currentHit.hit && currentHit.hit == topStair)
            {
               CharUtils.moveToTarget(player,1200,486,true,startSlide);
            }
            else
            {
               motionControl = player.get(CharacterMotionControl);
               motionControl.spinning = false;
               motion = player.get(Motion);
               motion.rotationAcceleration = motion.rotationVelocity = motion.previousRotation = 0;
               spatial = player.get(Spatial);
               spatial.rotation = 0;
               MotionUtils.zeroMotion(player);
               CharUtils.setState(player,"stand");
               CharUtils.position(player,1235,480);
               timeline = player.get(Timeline);
               timeline.handleLabel("stand",startSlide);
            }
         }
         else
         {
            dialog = player.get(Dialog);
            dialog.sayById("clogged");
         }
      }
      
      private function startSlide($player:Entity = null) : void
      {
         toggleNpcs(false);
         MotionUtils.zeroMotion(player);
         CharUtils.lockControls(player);
         CharUtils.setDirection(player,false);
         var slideInteraction:Entity = getEntityById("slideInteraction");
         var spatial:Spatial = player.get(Spatial);
         spatial.x = 1200;
         var validHit:ValidHit = player.get(ValidHit);
         validHit.inverse = false;
         CharUtils.setAnim(player,Sit);
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(slideInteraction.get(Display)).displayObject,false);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("loop",goDownSlide);
      }
      
      private function goDownSlide() : void
      {
         AudioUtils.play(this,"effects/smooth_surface_drag_02.mp3");
         var display:Display = player.get(Display);
         display.visible = false;
         var spatial:Spatial = player.get(Spatial);
         var tween:Tween = player.get(Tween);
         if(!tween)
         {
            tween = new Tween();
            player.add(tween);
         }
         tween.to(spatial,1,{
            "x":886,
            "y":630,
            "onComplete":exitSlide,
            "onCompleteParams":[player,2000,landedFromSlide]
         });
      }
      
      private function exitSlide(character:Entity, velocityX:Number, handler:Function) : void
      {
         AudioUtils.play(this,"effects/whoosh_09.mp3");
         var validHit:ValidHit = character.get(ValidHit);
         if(validHit)
         {
            validHit.inverse = true;
         }
         var display:Display = character.get(Display);
         display.visible = true;
         var motion:Motion = character.get(Motion);
         motion.maxVelocity.x = velocityX;
         motion.velocity.x = -velocityX;
         motion.velocity.y = -200;
         var ground:Entity = getEntityById("ground");
         var triggerHit:TriggerHit = ground.get(TriggerHit);
         if(!triggerHit)
         {
            triggerHit = new TriggerHit(null,new <String>["player"]);
            triggerHit.triggered = new Signal();
            ground.add(triggerHit);
         }
         triggerHit.validEntities = new <String>[Id(character.get(Id)).id];
         triggerHit.active = false;
         triggerHit.triggered.addOnce(handler);
         CharUtils.stateDrivenOn(character);
      }
      
      private function landedFromSlide() : void
      {
         var motion:Motion = player.get(Motion);
         motion.velocity.x = 0;
         motion.maxVelocity.x = 400;
         CharUtils.lockControls(player,false,false);
         toggleNpcs(true);
      }
      
      private function toggleNpcs(addNpc:Boolean) : void
      {
         if(addNpc)
         {
            Npc(_total.get(Npc)).ignoreDepth = false;
         }
         else
         {
            Npc(_total.get(Npc)).ignoreDepth = true;
         }
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var totalTimeline:Timeline = null;
         var motion:Motion = null;
         var threshold:Threshold = null;
         var dialog:Dialog = player.get(Dialog);
         var audio:Audio = _rollo.get(Audio);
         if(_totalStuck)
         {
            totalTimeline = _totalStuck.get(Timeline);
         }
         var displayObject:DisplayObject = Display(_rollo.get(Display)).displayObject;
         switch(event)
         {
            case "higher":
               _panic++;
               audio.playCurrentAction("panic" + _panic);
               if(!shellApi.checkEvent("scared_rollo_" + _panic))
               {
                  shellApi.completeEvent("scared_rollo_" + _panic);
                  displayObject["shake" + _panic].alpha = 1;
                  if(_panic > 1)
                  {
                     displayObject["shake" + (_panic - 1)].alpha = 0;
                  }
                  else
                  {
                     displayObject["face"].alpha = 0;
                     displayObject["hair"].alpha = 0;
                     displayObject["pupils"].alpha = 0;
                     displayObject["head"].alpha = 0;
                  }
               }
               if(_panic == 2)
               {
                  totalTimeline.gotoAndPlay("shake");
               }
               else if(_panic == 3)
               {
                  shakeScene();
                  CharUtils.setAnim(player,Grief);
               }
               break;
            case "over":
               dialog.sayById("wait");
               dialog.complete.addOnce(stopConversation);
               break;
            case "end_test":
               if(shellApi.checkEvent("scared_rollo_3"))
               {
                  shellApi.completeEvent("key_eaten");
                  SceneUtil.lockInput(this);
                  totalTimeline.gotoAndStop("end");
                  Display(_totalMissle.get(Display)).visible = true;
                  Display(_totalStuck.get(Display)).displayObject.mouseEnabled = false;
                  Display(_totalStuck.get(Display)).displayObject.mouseChildren = false;
                  motion = new Motion();
                  motion.maxVelocity.x = 4000;
                  motion.velocity.x = -800;
                  motion.velocity.y = -500;
                  motion.acceleration.y = MotionUtils.GRAVITY;
                  threshold = new Threshold("y",">");
                  threshold.threshold = 680;
                  threshold.entered.addOnce(totalFreed);
                  _totalMissle.add(threshold).add(motion);
               }
               else
               {
                  stopConversation();
               }
               break;
            case "use_treats_school":
               CharUtils.moveToTarget(player,1240,450,false,inTreatPosition);
               break;
            case "call_total":
               if(shellApi.checkEvent("freed_total") && !shellApi.checkEvent("total_following") || !shellApi.checkEvent("freed_rollo") && !shellApi.checkEvent("total_following"))
               {
                  totalFollow();
               }
               else if(!_quizing_rollo)
               {
                  dialog.sayById("cant_use_treats");
               }
               break;
            case "use_shoes":
               if(shellApi.checkEvent("got_detective_log_page_6"))
               {
                  CharUtils.moveToTarget(player,460,690,false,positionForShoes);
               }
               else
               {
                  dialog.sayById("cant_use_shoes");
               }
               break;
            case "trade_shoes":
               _itemGroup.takeItem("shoes","molly","timmy",null,putOnShoes);
               break;
            case "use_cat":
               if(shellApi.checkItemEvent("shoes"))
               {
                  CharUtils.moveToTarget(player,430,690,false,positionForCat);
               }
               else
               {
                  dialog.sayById("no_use_cat");
               }
               break;
            case "such_relief":
               CharUtils.lockControls(player,false,false);
               SceneUtil.lockInput(this,false);
               shellApi.completeEvent("freed_total");
               shellApi.completeEvent("total_following");
               endShake();
               displayObject["face"].alpha = 1;
               displayObject["hair"].alpha = 1;
               displayObject["pupils"].alpha = 1;
               displayObject["head"].alpha = 1;
               displayObject["shake3"].alpha = 0;
               break;
            case "unlock":
               SceneUtil.lockInput(this,false);
               break;
            case "on_tower":
               chaseThePants();
               break;
            default:
               super.eventTriggered(event,makeCurrent,init,removeEvent);
         }
      }
      
      private function beginFollow(... p) : void
      {
         this.totalFollow();
      }
      
      private function talkToRollo(player:Entity, rollo:Entity) : void
      {
         var skinPart:SkinPart = null;
         var slideInteraction:Entity = null;
         var hud:Hud = null;
         var frame:Number = NaN;
         var faceRight:Boolean = false;
         var dialog:Dialog = player.get(Dialog);
         dialog.allowOverwrite = true;
         dialog = _rollo.get(Dialog);
         if(_totalDistraction)
         {
            dialog.sayById("distracted");
         }
         else if(!shellApi.checkEvent("got_detective_log_page_5"))
         {
            dialog.sayById("school");
         }
         else if(!shellApi.checkEvent("freed_rollo"))
         {
            dialog.sayById("help");
         }
         else if(!shellApi.checkEvent("freed_total"))
         {
            skinPart = SkinUtils.getSkinPart(player,"facial");
            _rollo.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(_rollo);
            CharUtils.lockControls(player);
            slideInteraction = getEntityById("slideInteraction");
            slideInteraction.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(slideInteraction);
            _totalStuck.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(_totalStuck);
            hud = getGroupById("hud") as Hud;
            hud.show(false);
            _quizing_rollo = true;
            if(skinPart.value == "tf_garbanzo_man_head")
            {
               dialog.sayById("garbanzo");
               dialog.complete.addOnce(removeMask);
            }
            else
            {
               startTheChirps();
            }
         }
         else
         {
            dialog.sayById("relief");
         }
         if(dialog.faceSpeaker)
         {
            frame = Spatial(player.get(Spatial)).x < Spatial(_rollo.get(Spatial)).x ? 0 : 1;
            _logoTimeline.gotoAndStop(frame);
            faceRight = frame == 0 ? false : true;
            CharUtils.setDirection(_rollo,faceRight);
         }
      }
      
      private function removeMask(dialogData:DialogData = null) : void
      {
         SkinUtils.setSkinPart(player,"facial","empty",true,startTheChirps);
      }
      
      private function startTheChirps(part:SkinPart = null) : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(_panic != 0)
         {
            dialog.sayById("round" + _panic);
         }
         else
         {
            dialog.sayById("quiz");
         }
      }
      
      private function inTreatPosition(player:Entity) : void
      {
         SceneUtil.lockInput(this);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("startBreath",faceRollo);
      }
      
      private function faceRollo() : void
      {
         MotionUtils.zeroMotion(player);
         var motion:Motion = player.get(Motion);
         motion.rotationAcceleration = motion.rotationVelocity = motion.previousRotation = 0;
         var spatial:Spatial = player.get(Spatial);
         spatial.rotation = 0;
         var characterMotion:CharacterMotionControl = player.get(CharacterMotionControl);
         characterMotion.spinning = false;
         CharUtils.position(player,1240,480);
         CharUtils.setDirection(player,false);
         CharUtils.setAnim(player,Throw);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("ending",targetSlide);
      }
      
      private function targetSlide() : void
      {
         SceneUtil.setCameraTarget(this,getEntityById("slide"));
         DisplayUtils.moveToOverUnder(Display(_total.get(Display)).displayObject,Display(_totalStuck.get(Display)).displayObject,true);
         CharUtils.moveToTarget(_total,1470,560,true,totalClimbsSlide);
      }
      
      private function totalClimbsSlide(total:Entity) : void
      {
         var display:Display = _totalClimb.get(Display);
         display.visible = true;
         setTotalAtSlide();
         var spatial:Spatial = _total.get(Spatial);
         spatial.x = 100;
         var timeline:Timeline = _totalClimb.get(Timeline);
         timeline.gotoAndPlay("climb");
         timeline.labelReached.add(handleTotalSlideSounds);
         var fsmControl:FSMControl = _rollo.get(FSMControl);
         var standState:MCStandState = fsmControl.getState("stand") as MCStandState;
         standState.standLabel = "eject";
         Sleep(player.get(Sleep)).ignoreOffscreenSleep = true;
         CharUtils.moveToTarget(player,580,600);
      }
      
      private function setTotalAtSlide() : void
      {
         var display:Display = _total.get(Display);
         display.visible = false;
      }
      
      private function handleTotalSlideSounds(label:String) : void
      {
         if(label.indexOf("impact") > -1)
         {
            AudioUtils.play(this,"effects/ls_metal_shelf_01.mp3");
         }
         if(label.indexOf("slide") > -1)
         {
            AudioUtils.play(this,"effects/rubber_stretch_01.mp3");
            totalInSlide();
         }
      }
      
      private function totalInSlide() : void
      {
         var timeline:Timeline = _totalClimb.get(Timeline);
         timeline.stop();
         setHideTotal(true);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,totalIncoming));
      }
      
      private function totalIncoming() : void
      {
         CharUtils.setDirection(player,true);
         SceneUtil.setCameraTarget(this,_rollo);
         var timeline:Timeline = _totalStuck.get(Timeline);
         timeline.gotoAndPlay("pop");
         AudioUtils.play(this,"effects/rubber_stretch_14.mp3");
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(inspectTotal);
         _totalStuck.add(sceneInteraction);
         ToolTipCreator.addToEntity(_totalStuck,"click");
         InteractionCreator.addToEntity(_totalStuck,["click"]);
         var fsmControl:FSMControl = _rollo.get(FSMControl);
         var standState:MCStandState = fsmControl.getState("stand") as MCStandState;
         standState.standLabel = "stand";
         timeline = _rollo.get(Timeline);
         timeline.gotoAndPlay("stand");
         exitSlide(_rollo,500,rolloLands);
      }
      
      private function rolloLands() : void
      {
         var motion:Motion = _rollo.get(Motion);
         motion.velocity.x = 0;
         motion.maxVelocity.x = 400;
         DisplayUtils.moveToOverUnder(Display(_totalStuck.get(Display)).displayObject,Display(_rollo.get(Display)).displayObject,false);
         var dialog:Dialog = _rollo.get(Dialog);
         dialog.faceSpeaker = true;
         dialog.sayById("thanks");
         dialog.complete.addOnce(rolloInPlace);
         SceneUtil.setCameraTarget(this,player);
         CharUtils.setDirection(_rollo,true);
      }
      
      private function rolloInPlace(dialogData:DialogData) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("bear");
         dialog.complete.addOnce(rolloIsOkay);
      }
      
      private function rolloIsOkay(dialogData:DialogData) : void
      {
         shellApi.completeEvent("freed_rollo");
         this.shellApi.takePhoto("19046");
         shellApi.removeEvent("total_following");
         shellApi.removeEvent("total_present");
         SceneUtil.lockInput(this,false);
      }
      
      private function inspectTotal($player:Entity, $totalStuck:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("total_stuck");
      }
      
      private function shakeScene() : void
      {
         var shake:ShakeMotion = _cameraEntity.get(ShakeMotion);
         shake.active = true;
      }
      
      private function endShake() : void
      {
         var shake:ShakeMotion = _cameraEntity.get(ShakeMotion);
         shake.active = false;
         var spatialAddition:SpatialAddition = _cameraEntity.get(SpatialAddition);
         spatialAddition.x = 0;
         spatialAddition.y = 0;
         spatialAddition.rotation = 0;
      }
      
      private function totalFreed() : void
      {
         var timeline:Timeline = _totalStuck.get(Timeline);
         timeline.gotoAndStop("end");
         var handbookPage:Entity = getEntityById("handbookPage");
         var display:Display = handbookPage.get(Display);
         display.visible = true;
         DisplayUtils.moveToOverUnder(Display(_rollo.get(Display)).displayObject,display.displayObject,false);
         var spatial:Spatial = handbookPage.get(Spatial);
         var tween:Tween = new Tween();
         tween.to(spatial,1.2,{
            "x":spatial.x - 50,
            "y":700,
            "ease":Quadratic.easeInOut
         });
         InteractionCreator.addToEntity(handbookPage,["click"]);
         ToolTipCreator.addToEntity(handbookPage);
         handbookPage.add(tween);
         _totalStuck.remove(Interaction);
         _totalStuck.remove(SceneInteraction);
         ToolTipCreator.removeFromEntity(_totalStuck);
         var dialog:Dialog = _rollo.get(Dialog);
         dialog.sayById("must_study");
         dialog.complete.addOnce(rolloRelaxed);
         spatial = _totalMissle.get(Spatial);
         Spatial(_total.get(Spatial)).x = spatial.x;
         totalFollow();
         removeEntity(_totalMissle);
         _totalMissle = null;
      }
      
      private function rolloRelaxed(dialogData:DialogData = null) : void
      {
         var number:int = 0;
         shellApi.completeEvent("freed_total");
         var handbookPage:Entity = getEntityById("handbookPage");
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.addOnce(getHandbookPage);
         handbookPage.add(sceneInteraction).add(new Item());
         stopConversation();
         var audio:Audio = _rollo.get(Audio);
         for(number = 1; number < 4; )
         {
            audio.stopActionAudio("panic" + number);
            number++;
         }
      }
      
      private function enterMolly() : void
      {
         var display:Display = _molly.get(Display);
         display.visible = true;
         var charMotion:CharacterMotionControl = _molly.get(CharacterMotionControl);
         charMotion.maxVelocityX = 300;
         _molly.add(charMotion);
         DisplayUtils.moveToBack(Display(_molly.get(Display)).displayObject);
         CharUtils.moveToTarget(_molly,550,690,true,mollyArrived);
      }
      
      private function mollyArrived($molly:Entity) : void
      {
         var sceneInteraction:SceneInteraction = _molly.get(SceneInteraction);
         sceneInteraction.reached.add(talkToMolly);
      }
      
      private function talkToMolly(player:Entity, molly:Entity) : void
      {
         var onRight:Boolean = Spatial(_molly.get(Spatial)).x > Spatial(player.get(Spatial)).x ? true : false;
         positionTotal(onRight,chooseMollyDialog);
      }
      
      private function chooseMollyDialog() : void
      {
         var dialog:Dialog = _molly.get(Dialog);
         if(_totalDistraction)
         {
            dialog.sayById("distracted");
         }
         else if(shellApi.checkItemEvent("money"))
         {
            if(shellApi.checkEvent("got_detective_log_page_9"))
            {
               dialog.sayById("tired");
            }
            else if(shellApi.checkEvent("returned_cat"))
            {
               dialog.sayById("tower");
            }
            else
            {
               dialog.sayById("wheres_the_cat");
            }
         }
         else if(!shellApi.checkEvent("mollys_onto_you"))
         {
            SceneUtil.lockInput(this);
            dialog.sayById("where");
         }
         else
         {
            dialog.sayById("spend_cash");
         }
      }
      
      private function positionForShoes(player:Entity) : void
      {
         CharUtils.lockControls(player);
         super.positionTotal(true,solicitMolly);
      }
      
      private function solicitMolly() : void
      {
         CharUtils.setDirection(player,true);
         CharUtils.setDirection(_molly,false);
         SceneUtil.lockInput(this);
         CharUtils.setState(player,"stand");
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("buy_these");
      }
      
      private function putOnShoes() : void
      {
         var display:Display = _molly.get(Display);
         display.displayObject["shoes"].alpha = 1;
         _itemGroup.showItem("money","timmy");
         shellApi.getItem("money");
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(player,false,false);
         shellApi.removeItem("shoes");
      }
      
      private function positionForCat($player:Entity) : void
      {
         SceneUtil.lockInput(this);
         CharUtils.lockControls(player);
         var spatial:Spatial = player.get(Spatial);
         spatial.x = 430;
         if(shellApi.checkEvent("total_following"))
         {
            super.positionTotal(true,explainTheSituation);
         }
         else
         {
            explainTheSituation();
         }
      }
      
      private function explainTheSituation() : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("this_yours");
         dialog.complete.addOnce(catReturnted);
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,Place);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("trigger",dropCat);
      }
      
      private function dropCat() : void
      {
         var cat:Entity = getEntityById("cat");
         var audio:Audio = cat.get(Audio);
         Display(cat.get(Display)).visible = true;
         var timeline:Timeline = cat.get(Timeline);
         timeline.play();
         ToolTipCreator.addToEntity(cat,"click");
         InteractionCreator.addToEntity(cat,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(playWithKitty);
         cat.add(sceneInteraction);
      }
      
      private function catReturnted(dialogData:DialogData) : void
      {
         var dialog:Dialog = _molly.get(Dialog);
         dialog.sayById("the_best");
         dialog.complete.addOnce(sendInTruck);
         var mouth:Entity = EntityUtils.getChildById(_molly,"mouth");
         var timeline:Timeline = mouth.get(Timeline);
         timeline.gotoAndStop("happyIdle");
         var talk:Talk = _molly.get(Talk);
         talk.talkLabel = "happyTalk";
         talk.mouthDefaultLabel = "happyIdle";
         var truck:Entity = getEntityById("garbageTruck");
         var spatial:Spatial = truck.get(Spatial);
         spatial.x = Spatial(player.get(Spatial)).x + shellApi.viewportWidth * 0.5 + spatial.width;
         spatial.y = 770;
      }
      
      private function sendInTruck(dialogData:DialogData) : void
      {
         var truck:Entity = getEntityById("garbageTruck");
         DisplayUtils.moveToTop(Display(truck.get(Display)).displayObject);
         super.moveVehicle(truck,-400,-300,truckPassed);
      }
      
      private function truckPassed(truck:Entity) : void
      {
         CharUtils.setDirection(player,false);
         CharUtils.setAnim(player,Grief);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("ending",foundHisPants);
      }
      
      private function foundHisPants() : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("found_them");
         CharUtils.setDirection(player,true);
      }
      
      private function chaseThePants() : void
      {
         shellApi.completeEvent("returned_cat");
         shellApi.removeItem("cat");
         CharUtils.moveToTarget(player,-100,Spatial(player.get(Spatial)).y,true,runToTimmysStreet);
      }
      
      private function runToTimmysStreet(player:Entity) : void
      {
         shellApi.loadScene(TimmysStreet,4000,940,"left");
      }
   }
}

