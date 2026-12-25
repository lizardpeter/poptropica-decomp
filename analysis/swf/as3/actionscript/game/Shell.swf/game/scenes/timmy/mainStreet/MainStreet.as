package game.scenes.timmy.mainStreet
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.Npc;
   import game.components.entity.character.part.SkinPart;
   import game.components.hit.Item;
   import game.components.hit.ValidHit;
   import game.components.motion.Destination;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.render.PlatformDepthCollider;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.components.ui.WordBalloon;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.Throw;
   import game.data.scene.characterDialog.DialogData;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.timmy.TimmyScene;
   import game.scenes.timmy.timmysStreet.TimmysStreet;
   import game.systems.entity.character.CharacterDepthSystem;
   import game.systems.entity.character.states.movieClip.MCWalkState;
   import game.systems.hit.ItemHitSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class MainStreet extends TimmyScene
   {
      
      private var _timmy:Entity;
      
      private var _bank:Entity;
      
      private var _bankDoor:Entity;
      
      private var _bankDoorSequence:BitmapSequence;
      
      private var _bankEntrance:Entity;
      
      private var _bankWindow:Entity;
      
      private var _bankTop:Entity;
      
      private var _camera:Entity;
      
      private var _outsideValidHit:ValidHit;
      
      private var _inBank:Boolean = false;
      
      private var _scutaro:Entity;
      
      private var _scutaroTimer:TimedEvent;
      
      private var _scutaroOnTheScene:Boolean = false;
      
      private var _scutaroScared:Boolean = false;
      
      private var _scutaroTalking:Boolean = false;
      
      private var _shakeTimer:TimedEvent;
      
      private const DRIVE:String = "drive";
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/timmy/mainStreet/";
         super.init(container);
      }
      
      override public function destroy() : void
      {
         if(_shakeTimer)
         {
            _shakeTimer.stop();
            _shakeTimer = null;
         }
         if(_scutaroTimer)
         {
            _scutaroTimer.stop();
            _scutaroTimer = null;
         }
         if(_bankDoorSequence)
         {
            _bankDoorSequence.destroy();
            _bankDoorSequence = null;
         }
         super.destroy();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         if(!super.getSystem(CharacterDepthSystem))
         {
            addSystem(new CharacterDepthSystem());
         }
         addSystem(new TriggerHitSystem());
         super.addBaseSystems();
      }
      
      override public function loaded() : void
      {
         if(!shellApi.checkEvent("intro_complete"))
         {
            shellApi.loadScene(TimmysStreet,550,970,"right");
         }
         else
         {
            super.loaded();
            shellApi.eventTriggered.add(eventTriggered);
            setupAssets();
            addItemHitSystem();
         }
      }
      
      private function setupAssets() : void
      {
         var bush:Entity = null;
         var entity:* = null;
         var sceneInteraction:SceneInteraction = null;
         var timeline:Timeline = null;
         var sleep:Sleep = null;
         var dialog:Dialog = null;
         var displayObject:DisplayObject = null;
         var threshold:Threshold = null;
         var shakeMotion:ShakeMotion = null;
         var car:Entity = null;
         var interaction:Interaction = null;
         var cameraClip:MovieClip = _hitContainer["camera"];
         _timmy = getEntityById("timmy");
         _scutaro = getEntityById("scutaro");
         if(_scutaro && _scutaro.has(Npc))
         {
            Npc(_scutaro.get(Npc)).ignoreDepth = true;
         }
         var validHit:ValidHit = new ValidHit("bankWall","bankFloor","bankCeiling","scutaroPath");
         validHit.inverse = true;
         player.add(validHit);
         _total.add(new ValidHit("baseGround"));
         _bank = makeEntity(_hitContainer["bank"]);
         _bankWindow = makeEntity(_hitContainer["bankWindow"]);
         _bankEntrance = makeEntity(_hitContainer["bankEntrance"]);
         _bankTop = makeEntity(_hitContainer["bankTop"]);
         var clip:MovieClip = _hitContainer["bankEnt"];
         _bankDoorSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality + 1);
         _bankDoor = makeEntity(clip,_bankDoorSequence);
         makeEntity(_hitContainer["lampPost"]);
         makeBankDoor(_bankWindow,bankWindowApproached,"ENTER");
         makeBankDoor(_bankEntrance,bankEntranceApproached,"ENTER");
         if(!shellApi.checkEvent("dropped_camera"))
         {
            _scutaro.add(new ValidHit("baseGround","concrete","scutaroPath"));
            sceneInteraction = _scutaro.get(SceneInteraction);
            sceneInteraction.reached.add(scutaroFacesPlayer);
            timeline = _scutaro.get(Timeline);
            timeline.gotoAndPlay("stand");
            _scutaroTimer = new TimedEvent(4,1,scutaroKnocks);
            SceneUtil.addTimedEvent(this,_scutaroTimer);
            sleep = _scutaro.get(Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = true;
            dialog = _scutaro.get(Dialog);
            dialog.complete.add(scutaroFacesBank);
            dialog.allowOverwrite = true;
            _camera = makeEntity(_hitContainer["camera"]);
            Display(_camera.get(Display)).alpha = 0;
            DisplayUtils.moveToOverUnder(Display(_bankEntrance.get(Display)).displayObject,Display(_bank.get(Display)).displayObject,true);
            DisplayUtils.moveToTop(Display(_scutaro.get(Display)).displayObject);
         }
         else
         {
            removeEntity(_scutaro);
            _scutaro = null;
            if(!shellApi.checkItemEvent("camera"))
            {
               _camera = makeItem(_hitContainer["camera"],inPositionForCamera,true);
            }
            else
            {
               _hitContainer.removeChild(_hitContainer["camera"]);
            }
         }
         if(!shellApi.checkItemEvent("detective_log"))
         {
            bush = makeEntity(_hitContainer["bush"]);
            addSystem(new ShakeMotionSystem());
            DisplayUtils.moveToOverUnder(Display(_timmy.get(Display)).displayObject,Display(bush.get(Display)).displayObject,false);
            displayObject = Display(_timmy.get(Display)).displayObject;
            displayObject["shorts"].alpha = 0;
            displayObject["shirt_garbage"].alpha = 0;
            displayObject["head_garbage"].alpha = 0;
            _timmy.remove(SceneInteraction);
            _timmy.remove(Interaction);
            ToolTipCreator.removeFromEntity(_timmy);
            threshold = new Threshold("x","<=");
            threshold.threshold = Spatial(_timmy.get(Spatial)).x + 200;
            threshold.entered.addOnce(positionForTimmy);
            player.add(threshold);
            addSystem(new ThresholdSystem());
            shakeMotion = new ShakeMotion(new RectangleZone(-1,-1,1,1));
            shakeMotion.active = false;
            _shakeTimer = new TimedEvent(2,1,outOfBush);
            _timmy.add(new Tween());
            Npc(_timmy.get(Npc)).ignoreDepth = true;
            bush.add(shakeMotion).add(new SpatialAddition()).add(new AudioRange(600));
            _audioGroup.addAudioToEntity(bush);
            SceneUtil.addTimedEvent(this,_shakeTimer);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["bush"]);
            removeEntity(_timmy);
            _timmy = null;
         }
         if(!shellApi.checkEvent("got_detective_log_page_3") || shellApi.checkEvent("got_detective_log_page_3") && shellApi.checkEvent("got_detective_log_page_4"))
         {
            _hitContainer.removeChild(_hitContainer["handbookPage"]);
         }
         else
         {
            makeItem(_hitContainer["handbookPage"],getHandbookPage);
         }
         DisplayUtils.moveToTop(Display(_total.get(Display)).displayObject);
         DisplayUtils.moveToTop(Display(player.get(Display)).displayObject);
         if(!shellApi.checkEvent("crashed_car"))
         {
            car = makeAutomobile(this,_hitContainer["car"]);
            ToolTipCreator.addToEntity(car,"click");
            InteractionCreator.addToEntity(car,["click"]);
            interaction = car.get(Interaction);
            interaction.click.add(checkTheCar);
            DisplayUtils.moveToTop(Display(car.get(Display)).displayObject);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["car"]);
         }
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.triggered.add(relayerWithTotal);
         var stone:Entity = getEntityById("stones");
         stone.add(triggerHit);
         var concrete:Entity = getEntityById("concreteBag");
         concrete.add(triggerHit);
      }
      
      private function outOfBush() : void
      {
         var bush:Entity = null;
         var shakeMotion:ShakeMotion = null;
         var audio:Audio = null;
         var spatial:Spatial = null;
         var tween:Tween = null;
         if(!shellApi.checkEvent("saw_timmy_mainstreet"))
         {
            bush = getEntityById("bush");
            shakeMotion = bush.get(ShakeMotion);
            shakeMotion.active = true;
            audio = bush.get(Audio);
            audio.playCurrentAction("trigger");
            spatial = _timmy.get(Spatial);
            tween = _timmy.get(Tween);
            tween.to(spatial,1,{
               "y":1480,
               "onComplete":startCountdown,
               "onCompleteParams":[true]
            });
         }
      }
      
      private function startCountdown(isUp:Boolean) : void
      {
         var bush:Entity = null;
         var shakeMotion:ShakeMotion = null;
         var spatialAddition:SpatialAddition = null;
         var handler:Function = null;
         if(!shellApi.checkEvent("saw_timmy_mainstreet"))
         {
            bush = getEntityById("bush");
            shakeMotion = bush.get(ShakeMotion);
            shakeMotion.active = false;
            spatialAddition = bush.get(SpatialAddition);
            spatialAddition.x = 0;
            spatialAddition.y = 0;
            handler = isUp ? intoBush : outOfBush;
            _shakeTimer = new TimedEvent(3,1,handler);
            SceneUtil.addTimedEvent(this,_shakeTimer);
         }
      }
      
      private function intoBush() : void
      {
         var bush:Entity = null;
         var shakeMotion:ShakeMotion = null;
         var audio:Audio = null;
         var spatial:Spatial = null;
         var tween:Tween = null;
         if(!shellApi.checkEvent("saw_timmy_mainstreet"))
         {
            bush = getEntityById("bush");
            shakeMotion = bush.get(ShakeMotion);
            shakeMotion.active = true;
            audio = bush.get(Audio);
            audio.playCurrentAction("trigger");
            spatial = _timmy.get(Spatial);
            tween = _timmy.get(Tween);
            tween.to(spatial,1,{
               "y":1500,
               "onComplete":startCountdown,
               "onCompleteParams":[false]
            });
         }
      }
      
      private function makeBankDoor(door:Entity, handler:Function, label:String) : void
      {
         ToolTipCreator.addToEntity(door,"click",label);
         InteractionCreator.addToEntity(door,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(handler);
         door.add(sceneInteraction);
         var display:Display = door.get(Display);
         display.alpha = 0;
      }
      
      public function makeItem(clip:MovieClip, handler:Function, addItemHit:Boolean = true) : Entity
      {
         var entity:Entity = makeEntity(clip);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         InteractionCreator.addToEntity(entity,["click"]);
         ToolTipCreator.addToEntity(entity,"click");
         sceneInteraction.reached.addOnce(handler);
         entity.add(sceneInteraction);
         if(addItemHit)
         {
            entity.add(new Item());
         }
         return entity;
      }
      
      private function getHandbookPage($player:Entity = null, handbookPage:Entity = null) : void
      {
         removeEntity(handbookPage);
         shellApi.completeEvent("got_detective_log_page_4");
         showDetectivePage(4);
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
            _itemGroup.showAndGetItem(id.id,null,null,null,entity);
         }
      }
      
      private function relayerWithTotal() : void
      {
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_total.get(Display)).displayObject,false);
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         switch(event)
         {
            case "get_detective_log":
               SceneUtil.lockInput(this,false);
               shellApi.triggerEvent("got_detective_log_page_1",true);
               shellApi.getItem("detective_log",null,true,Command.create(super.showDetectivePage,1,whereToFindTotal));
               break;
            case "use_car_keys":
               if(!shellApi.checkEvent("crashed_car"))
               {
                  moveToCar();
               }
               else
               {
                  Dialog(player.get(Dialog)).sayById("cant_use_car_keys");
               }
               break;
            default:
               super.eventTriggered(event,makeCurrent,init,removeEvent);
         }
      }
      
      private function positionForTimmy() : void
      {
         SceneUtil.lockInput(this);
         CharUtils.lockControls(player);
         var destination:Destination = CharUtils.moveToTarget(player,Spatial(_timmy.get(Spatial)).x + 150,Spatial(_timmy.get(Spatial)).y,true,talkToTimmy);
         destination.ignorePlatformTarget = true;
      }
      
      private function talkToTimmy($player:Entity) : void
      {
         CharUtils.setDirection(player,false);
         shellApi.completeEvent("saw_timmy_mainstreet");
         var tween:Tween = _timmy.get(Tween);
         tween.pauseAllTweens(true);
         var spatial:Spatial = _timmy.get(Spatial);
         spatial.y = 1480;
         var bush:Entity = getEntityById("bush");
         var shakeMotion:ShakeMotion = bush.get(ShakeMotion);
         shakeMotion.active = false;
         var spatialAddition:SpatialAddition = bush.get(SpatialAddition);
         spatialAddition.x = 0;
         spatialAddition.y = 0;
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.sayById("evil_doings");
         var audio:Audio = bush.get(Audio);
         audio.playCurrentAction("trigger");
      }
      
      private function whereToFindTotal() : void
      {
         SceneUtil.lockInput(this);
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.sayById("lounging");
         dialog.complete.addOnce(timmyMakesToLeave);
      }
      
      private function timmyMakesToLeave(dialogData:DialogData) : void
      {
         var bush:Entity = getEntityById("bush");
         DisplayUtils.moveToOverUnder(Display(_timmy.get(Display)).displayObject,Display(bush.get(Display)).displayObject,true);
         var audio:Audio = bush.get(Audio);
         audio.playCurrentAction("trigger");
         var charMotion:CharacterMotionControl = new CharacterMotionControl();
         charMotion.maxVelocityX = 300;
         _timmy.add(charMotion);
         _characterGroup.addFSM(_timmy,true,null,"",true);
         CharUtils.setAnim(player,Laugh);
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("no_pants");
         dialog.complete.addOnce(timmyHurt);
      }
      
      private function timmyHurt(dialogData:DialogData) : void
      {
         var timeline:Timeline = _timmy.get(Timeline);
         timeline.gotoAndPlay("hit");
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.sayById("dont_remind");
         dialog.complete.addOnce(timmyWalksAway);
      }
      
      private function timmyWalksAway(dialogData:DialogData) : void
      {
         CharUtils.moveToTarget(_timmy,2100,Spatial(player.get(Spatial)).y,true,timmyOut);
      }
      
      private function timmyOut(timmy:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(player,false,false);
         removeEntity(_timmy);
      }
      
      private function bankWindowApproached($player:Entity, bankWindow:Entity) : void
      {
         var bankFloor:Entity = null;
         var triggerHit:TriggerHit = null;
         var sceneInteraction:SceneInteraction = null;
         _inBank = !_inBank;
         var validHit:ValidHit = player.get(ValidHit);
         validHit.inverse = !_inBank;
         var reference:DisplayObject = Display(_bank.get(Display)).displayObject;
         var spatial:Spatial = player.get(Spatial);
         if(_inBank)
         {
            player.remove(PlatformDepthCollider);
            ToolTipCreator.removeFromEntity(_bankWindow);
            ToolTipCreator.addToEntity(_bankWindow,"click","EXIT");
            ToolTipCreator.removeFromEntity(_bankEntrance);
            ToolTipCreator.addToEntity(_bankEntrance,"click","EXIT");
            Npc(_total.get(Npc)).ignoreDepth = true;
            DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_bank.get(Display)).displayObject,false);
            CharUtils.lockControls(player);
            bankFloor = getEntityById("bankFloor");
            triggerHit = bankFloor.get(TriggerHit);
            if(!triggerHit)
            {
               triggerHit = new TriggerHit(null,new <String>["player"]);
               bankFloor.add(triggerHit);
            }
            triggerHit.triggered = new Signal();
            triggerHit.triggered.addOnce(landInBank);
            if(_scutaro)
            {
               _scutaro.remove(SceneInteraction);
            }
            if(shellApi.checkEvent("dropped_camera") && !shellApi.checkItemEvent("camera"))
            {
               _camera.remove(Item);
               _camera.remove(Interaction);
               _camera.remove(SceneInteraction);
               ToolTipCreator.removeFromEntity(_camera);
            }
            CharUtils.position(player,950,740);
         }
         else
         {
            player.add(new PlatformDepthCollider());
            ToolTipCreator.removeFromEntity(_bankWindow);
            ToolTipCreator.addToEntity(_bankWindow,"click","ENTER");
            ToolTipCreator.removeFromEntity(_bankEntrance);
            ToolTipCreator.addToEntity(_bankEntrance,"click","ENTER");
            spatial.y = Spatial(_bankWindow.get(Spatial)).y;
            Npc(_total.get(Npc)).ignoreDepth = false;
            if(_scutaro)
            {
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.add(scutaroFacesPlayer);
               _scutaro.add(sceneInteraction);
               reference = Display(_scutaro.get(Display)).displayObject;
            }
            DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,reference,true);
         }
      }
      
      private function landInBank() : void
      {
         CharUtils.lockControls(player,false,false);
         DisplayUtils.moveToOverUnder(Display(_bankTop.get(Display)).displayObject,Display(player.get(Display)).displayObject,true);
      }
      
      private function bankEntranceApproached($player:Entity, bankExit:Entity) : void
      {
         var sceneInteraction:SceneInteraction = null;
         var audio:Audio = _bankDoor.get(Audio);
         var dialog:Dialog = player.get(Dialog);
         var spatial:Spatial = player.get(Spatial);
         var exitSpatial:Spatial = bankExit.get(Spatial);
         var timeline:Timeline = _bankDoor.get(Timeline);
         if(!_inBank)
         {
            dialog.sayById("locked");
         }
         else
         {
            Npc(_total.get(Npc)).ignoreDepth = false;
            timeline.play();
            timeline.handleLabel("open",closeBankDoor);
            audio.playCurrentAction("trigger");
            ToolTipCreator.removeFromEntity(_bankWindow);
            ToolTipCreator.addToEntity(_bankWindow,"click","ENTER");
            ToolTipCreator.removeFromEntity(_bankEntrance);
            ToolTipCreator.addToEntity(_bankEntrance,"click","ENTER");
            spatial.x = exitSpatial.x;
            player.add(new PlatformDepthCollider());
            if(shellApi.checkEvent("dropped_camera") && !shellApi.checkItemEvent("camera"))
            {
               InteractionCreator.addToEntity(_camera,["click"]);
               ToolTipCreator.addToEntity(_camera,"click");
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(inPositionForCamera);
               _camera.add(sceneInteraction).add(new Item());
            }
         }
         if(_scutaro && !_scutaro.has(SceneInteraction))
         {
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.add(scutaroFacesPlayer);
            _scutaro.add(sceneInteraction);
         }
      }
      
      private function closeBankDoor() : void
      {
         var validHit:ValidHit = player.get(ValidHit);
         validHit.inverse = true;
         _inBank = false;
         var reference:Display = _bankDoor.get(Display);
         if(_scutaro)
         {
            SceneUtil.lockInput(this);
            CharUtils.moveToTarget(player,690,1430,true,inPositionForScutaro);
            reference = _scutaro.get(Display);
         }
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,reference.displayObject,true);
         var timeline:Timeline = _bankDoor.get(Timeline);
         timeline.reverse = true;
         timeline.play();
         timeline.handleLabel("closed",exitBank);
         var audio:Audio = _bankDoor.get(Audio);
         audio.playCurrentAction("trigger_out");
      }
      
      private function exitBank() : void
      {
         var timeline:Timeline = _bankDoor.get(Timeline);
         timeline.reverse = false;
      }
      
      private function scutaroKnocks() : void
      {
         var timeline:Timeline = null;
         var dialog:Dialog = null;
         if(!_scutaroScared)
         {
            if(!_scutaroTalking)
            {
               timeline = _scutaro.get(Timeline);
               timeline.gotoAndPlay("start_knock");
               timeline.handleLabel("end_knock",setScutaroStand);
               _scutaroTalking = true;
               dialog = _scutaro.get(Dialog);
               dialog.faceSpeaker = false;
               dialog.allowOverwrite = false;
               dialog.sayById("knock");
               dialog.complete.addOnce(setScutaroWait);
            }
            else
            {
               _scutaroTimer = new TimedEvent(10,1,scutaroKnocks);
               SceneUtil.addTimedEvent(this,_scutaroTimer);
            }
         }
      }
      
      private function setScutaroStand() : void
      {
         var timeline:Timeline = _scutaro.get(Timeline);
         timeline.gotoAndPlay("stand");
      }
      
      private function setScutaroWait(dialogData:DialogData) : void
      {
         var dialog:Dialog = _scutaro.get(Dialog);
         dialog.faceSpeaker = true;
         dialog.allowOverwrite = true;
         _scutaroTalking = false;
         _scutaroTimer = new TimedEvent(10,1,scutaroKnocks);
         SceneUtil.addTimedEvent(this,_scutaroTimer);
      }
      
      private function scutaroFacesPlayer($player:Entity, $scutaro:Entity) : void
      {
         if(!_scutaroTalking && Spatial($player.get(Spatial)).x < Spatial($scutaro.get(Spatial)).x)
         {
            CharUtils.setDirection(_scutaro,false);
            _scutaroTalking = true;
         }
      }
      
      private function scutaroFacesBank(dialogData:DialogData) : void
      {
         CharUtils.setDirection(_scutaro,true);
         _scutaroTalking = false;
      }
      
      private function inPositionForScutaro($player:Entity) : void
      {
         var entity:Entity = null;
         var wordBalloon:WordBalloon = null;
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("startBreath",interactWithScutaro);
         var children:Children = _scutaro.get(Children);
         for each(entity in children.children)
         {
            if(entity.has(WordBalloon))
            {
               wordBalloon = entity.get(WordBalloon);
               wordBalloon.lifespan = 0;
            }
         }
      }
      
      private function interactWithScutaro() : void
      {
         CharUtils.setDirection(player,false);
         CharUtils.setAnim(player,Throw);
         var dialog:Dialog = player.get(Dialog);
         if(SkinPart(SkinUtils.getSkinPart(player,"facial")).value == "tf_garbanzo_man_head")
         {
            _scutaroScared = true;
            _characterGroup.addFSM(_scutaro,true,null,"",true);
            _scutaroTimer.stop();
            _scutaroTimer = null;
            dialog.sayById("ooga");
            dialog.complete.addOnce(scareScutaro);
            dialog = _scutaro.get(Dialog);
            dialog.complete.removeAll();
         }
         else
         {
            _scutaroTalking = true;
            dialog.sayById("boo");
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function scareScutaro(dialogData:DialogData) : void
      {
         CharUtils.setDirection(player,false);
         var motionControl:CharacterMotionControl = _scutaro.get(CharacterMotionControl);
         motionControl.maxVelocityX = 800;
         var fsmControl:FSMControl = _scutaro.get(FSMControl);
         var walkState:MCWalkState = fsmControl.getState("walk") as MCWalkState;
         walkState.walkLabel = "run";
         var timeline:Timeline = _scutaro.get(Timeline);
         timeline.gotoAndPlay("shocked");
         timeline.handleLabel("end_drop_box",setScutaroRun);
         var spatial:Spatial = _scutaro.get(Spatial);
         var tween:Tween = new Tween();
         tween.to(spatial,0.5,{"x":spatial.x - 50});
         _scutaro.add(tween);
      }
      
      private function setScutaroRun() : void
      {
         var spatial:Spatial = _camera.get(Spatial);
         spatial.x = Spatial(_scutaro.get(Spatial)).x + 35;
         Display(_camera.get(Display)).alpha = 1;
         InteractionCreator.addToEntity(_camera,["click"]);
         ToolTipCreator.addToEntity(_camera,"click");
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.addOnce(inPositionForCamera);
         _camera.add(sceneInteraction);
         _camera.add(new Item());
         var timeline:Timeline = _scutaro.get(Timeline);
         CharUtils.moveToTarget(_scutaro,-10,1540,true,scutaroFled);
      }
      
      private function scutaroFled(scutaro:Entity) : void
      {
         removeEntity(_scutaro);
         _scutaro = null;
         CharUtils.lockControls(player,false,false);
         SceneUtil.lockInput(this,false);
         shellApi.completeEvent("dropped_camera");
      }
      
      private function inPositionForCamera($player:Entity = null, camera:Entity = null) : void
      {
         SceneUtil.lockInput(this);
         camera.remove(Item);
         CharUtils.moveToTarget(player,570,1420,true,checkPositionForCamera);
      }
      
      private function checkPositionForCamera($player:Entity) : void
      {
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_camera.get(Display)).displayObject,false);
         MotionUtils.zeroMotion(player);
         CharUtils.setState(player,"stand");
         startReachIntoBox();
      }
      
      private function startReachIntoBox() : void
      {
         CharUtils.setDirection(player,false);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("startBreath",reachIntoBox);
      }
      
      private function reachIntoBox() : void
      {
         CharUtils.position(player,540,1460);
         CharUtils.setAnim(player,Place);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("trigger",getCamera);
      }
      
      private function getCamera() : void
      {
         shellApi.getItem("camera","timmy",true,gotCamera);
      }
      
      private function gotCamera() : void
      {
         removeEntity(_camera);
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(player,false,false);
      }
      
      private function checkTheCar(... p) : void
      {
         var dialog:Dialog = null;
         if(shellApi.checkItemEvent("car_key"))
         {
            moveToCar();
         }
         else
         {
            CharUtils.setDirection(player,true);
            dialog = player.get(Dialog);
            dialog.sayById("no_keys");
         }
      }
      
      private function moveToCar() : void
      {
         CharUtils.moveToTarget(player,5480,1555,true,atCar);
      }
      
      private function atCar(player:Entity) : void
      {
         SceneUtil.lockInput(this);
         if(shellApi.checkEvent("total_present"))
         {
            super.totalUnfollow();
         }
         var display:Display = player.get(Display);
         display.visible = false;
         var shakeMotion:ShakeMotion = new ShakeMotion(new RectangleZone(-2,-2,2,2));
         var car:Entity = getEntityById("car");
         var audio:Audio = car.get(Audio);
         audio.playCurrentAction("trigger");
         car.add(shakeMotion).add(new SpatialAddition());
         CharUtils.setDirection(player,false);
         var spatial:Spatial = player.get(Spatial);
         spatial.x = 5340;
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("here_we_go");
         dialog.complete.addOnce(startCar);
      }
      
      private function startCar(dialogData:DialogData) : void
      {
         var car:Entity = getEntityById("car");
         var shakeMotion:ShakeMotion = car.get(ShakeMotion);
         shakeMotion.active = false;
         var spatialAddition:SpatialAddition = car.get(SpatialAddition);
         spatialAddition.x = 0;
         spatialAddition.y = 0;
         vehicleSmoke(car,new Point(120,0));
         shellApi.completeEvent("crashed_car");
         super.moveVehicle(car,4000,-400,zoomOff);
      }
      
      private function zoomOff(car:Entity) : void
      {
         shellApi.removeItem("car_key");
         shellApi.loadScene(TimmysStreet,3100,950,"left",NaN,1);
      }
   }
}

