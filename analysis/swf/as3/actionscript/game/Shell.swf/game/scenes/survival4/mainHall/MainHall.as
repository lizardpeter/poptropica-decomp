package game.scenes.survival4.mainHall
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import fl.motion.easing.Quadratic;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.AlertSound;
   import game.components.entity.Dialog;
   import game.components.entity.NPCDetector;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Door;
   import game.components.hit.Platform;
   import game.components.hit.ValidHit;
   import game.components.hit.Wall;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.motion.MotionThreshold;
   import game.components.motion.Navigation;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.scene.SceneItemCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.PourPitcher;
   import game.data.animation.entity.character.Pull;
   import game.data.animation.entity.character.Sneeze;
   import game.data.animation.entity.character.Think;
   import game.data.scene.DoorData;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.FlameCreator;
   import game.scene.template.ItemGroup;
   import game.scenes.survival4.grounds.Grounds;
   import game.scenes.survival4.guestRoom.GuestRoom;
   import game.scenes.survival4.shared.Survival4Scene;
   import game.systems.entity.NPCDetectionSystem;
   import game.systems.hit.ItemHitSystem;
   import game.systems.motion.MotionThresholdSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class MainHall extends Survival4Scene
   {
      
      private const RANDOM:String = "random";
      
      private const SIZZLE:String = "sizzle";
      
      private const ROLL:String = "roll";
      
      private const DOOR_OPEN:String = "doorOpened";
      
      private var _paintingDisturbed:Boolean = false;
      
      private var _flameCreator:FlameCreator;
      
      private var _addressingPanel:Boolean = false;
      
      private var _usedCandle:Boolean = false;
      
      private var _locked:Boolean = false;
      
      private var _caught:Boolean = false;
      
      private var _atAttention:Boolean = false;
      
      private var _firePutOut:Boolean = false;
      
      private var _behindWall:Boolean = false;
      
      private var _thinkLoop:int = 0;
      
      private var _playerThinkLoop:int = 0;
      
      private var _pulls:int = 0;
      
      public function MainHall()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/mainHall/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         super.addCharacterDialog(container);
      }
      
      override public function destroy() : void
      {
         shellApi.eventTriggered.remove(eventTriggers);
         super.destroy();
      }
      
      override public function loaded() : void
      {
         var dialog:Dialog = null;
         var door:Entity = null;
         var doors:Array = null;
         var name:String = null;
         var painting:* = null;
         var sceneInteraction:SceneInteraction = null;
         var securityPanel:Entity = null;
         var spatial:* = null;
         var trophyRoomDoor:Entity = null;
         var itemHitSystem:ItemHitSystem = null;
         var characterMotion:CharacterMotionControl = null;
         var detector:NPCDetector = null;
         var sleep:Sleep = null;
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         var winston:Entity = getEntityById("winston");
         var vanBuren:Entity = getEntityById("vanBuren");
         if(shellApi.checkEvent("welcome"))
         {
            removeEntity(vanBuren);
         }
         super.loaded();
         optimizeAssets();
         var entity:Entity = getEntityById("hiddenWalls");
         entity.remove(Wall);
         addSystem(new ThresholdSystem(),2);
         addSystem(new ShakeMotionSystem(),10);
         if(!super.getSystem(ItemHitSystem))
         {
            itemHitSystem = new ItemHitSystem();
            super.addSystem(itemHitSystem,12);
         }
         itemHitSystem.gotItem.add(itemGroup.itemHit);
         super.shellApi.eventTriggered.add(eventTriggers);
         _alertSystem.triggered.removeAll();
         _alertSystem.triggered.add(mainAlertSounded);
         positionMooseHead();
         setupFire();
         if(!shellApi.checkEvent("welcome"))
         {
            SceneUtil.lockInput(this);
            CharUtils.lockControls(player);
            CharUtils.moveToTarget(vanBuren,1350,980,true,turnToPlayer);
            characterMotion = vanBuren.get(CharacterMotionControl);
            characterMotion.maxVelocityX = 200;
            CharUtils.moveToTarget(player,1100,1000);
            characterMotion = player.get(CharacterMotionControl);
            characterMotion.maxVelocityX = 200;
         }
         if(shellApi.checkEvent("ate_meat"))
         {
            detector = new NPCDetector(500);
            detector.detected.addOnce(playerDetected);
            if(winston)
            {
               winston.add(detector).add(new CharacterMotionControl());
               characterMotion = winston.get(CharacterMotionControl);
               characterMotion.maxVelocityX = 100;
               sleep = winston.get(Sleep);
               if(sleep)
               {
                  sleep.ignoreOffscreenSleep = true;
                  winston.ignoreGroupPause = true;
                  winston.managedSleep = true;
               }
               else
               {
                  removeEntity(winston);
               }
               addSystem(new NPCDetectionSystem(),12);
            }
            trophyRoomDoor = getEntityById("doorTrophy");
            sceneInteraction = trophyRoomDoor.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            if(!shellApi.checkEvent("trophy_room_unlocked"))
            {
               sceneInteraction.reached.add(trophyRoomLocked);
            }
            else
            {
               sceneInteraction.reached.add(toTheTrophyRoom);
            }
         }
         else
         {
            doors = ["doorGuest","doorVanBuren"];
            for each(name in doors)
            {
               door = getEntityById(name);
               sceneInteraction = door.get(SceneInteraction);
               sceneInteraction.reached.removeAll();
               sceneInteraction.reached.add(wantToGoHome);
            }
            dialog = winston.get(Dialog);
            dialog.setCurrentById("dinner");
            dialog.complete.add(faceLeft);
         }
         securityPanel = getEntityById("securityInteraction");
         sceneInteraction = securityPanel.get(SceneInteraction);
         securityPanel.add(new Edge(30,20,30,20));
         dialog = securityPanel.get(Dialog);
         dialog.faceSpeaker = false;
         dialog.dialogPositionPercents = new Point(0,0.75);
         if(!shellApi.checkEvent("code_entered"))
         {
            sceneInteraction.reached.add(askForPassword);
            door = getEntityById("doorGrounds");
            sceneInteraction = door.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            sceneInteraction.reached.add(tryTheDoor);
         }
         else if(!shellApi.checkEvent("tally_ho_down"))
         {
            sceneInteraction.reached.add(askForTallyHo);
            door = getEntityById("doorGrounds");
            sceneInteraction = door.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            sceneInteraction.reached.add(tryTheDoor);
         }
         else
         {
            securityPanel.remove(Interaction);
            securityPanel.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(securityPanel);
         }
      }
      
      private function optimizeAssets() : void
      {
         var key:Entity = null;
         var timeline:Timeline = null;
         this.createBitmap(this._hitContainer["fireplace"],1);
         var asset:MovieClip = _hitContainer["bullmoose"];
         var clip:MovieClip = asset["content"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         clip.mouseEnabled = false;
         clip.mouseChildren = false;
         var bullmoose:Entity = EntityUtils.createSpatialEntity(this,asset);
         var shakeMotion:ShakeMotion = new ShakeMotion(new RectangleZone(-5,-5,5,5));
         shakeMotion.speed = 0.096;
         shakeMotion.active = false;
         bullmoose.add(new Id("bullmoose")).add(new Tween()).add(shakeMotion).add(new SpatialAddition());
         _audioGroup.addAudioToEntity(bullmoose);
         asset = _hitContainer["candle"];
         clip = asset["content"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         var candle:Entity = EntityUtils.createMovingEntity(this,asset);
         candle.add(new Id("candleTrigger"));
         InteractionCreator.addToEntity(candle,["click"]);
         ToolTipCreator.addToEntity(candle);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.minTargetDelta = new Point(15,100);
         sceneInteraction.reached.add(approachCandle);
         candle.add(sceneInteraction);
         _audioGroup.addAudioToEntity(candle);
         var display:Display = getEntityById("hiddenPassage").get(Display);
         display.displayObject.mouseEnabled = false;
         display.displayObject.mouseChildren = false;
         asset = display.displayObject["firePath"];
         clip = asset["content"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         clip.mouseEnabled = false;
         clip.mouseChildren = false;
         var pathBlock:Entity = EntityUtils.createMovingEntity(this,asset);
         pathBlock.add(new Id("pathBlock"));
         _audioGroup.addAudioToEntity(pathBlock);
         asset = _hitContainer["painting"];
         clip = asset["content"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         var painting:Entity = EntityUtils.createMovingEntity(this,asset);
         painting.add(new Id("painting"));
         _audioGroup.addAudioToEntity(painting);
         asset = _hitContainer["trophyKey"];
         if(!shellApi.checkItemEvent("trophyRoomKey"))
         {
            clip = asset["content"];
            DisplayUtils.convertToBitmapSprite(clip,null,2);
            key = EntityUtils.createSpatialEntity(this,asset);
            key.add(new Id("trophyRoomKey"));
         }
         else
         {
            _hitContainer.removeChild(asset);
         }
         var horn:Entity = getEntityById("hornInteraction");
         sceneInteraction = horn.get(SceneInteraction);
         sceneInteraction.validCharStates = new Vector.<String>();
         sceneInteraction.validCharStates.push("stand","walk");
         sceneInteraction.reached.add(getInPosition);
         _audioGroup.addAudioToEntity(horn);
         asset = _hitContainer["securityPanel"];
         clip = asset["content"];
         DisplayUtils.convertToBitmapSprite(clip,null,2);
         clip.mouseEnabled = false;
         clip.mouseChildren = false;
         var voiceLock:Entity = TimelineUtils.convertClip(asset.voiceLock,this);
         voiceLock.add(new Id("voiceLockScene"));
         _audioGroup.addAudioToEntity(voiceLock);
         if(shellApi.checkEvent("tally_ho_down"))
         {
            timeline = voiceLock.get(Timeline);
            timeline.gotoAndStop(1);
         }
         var keyLock:Entity = TimelineUtils.convertClip(asset.keyLock,this);
         keyLock.add(new Id("keyLockScene"));
         if(shellApi.checkEvent("code_entered"))
         {
            timeline = keyLock.get(Timeline);
            timeline.gotoAndStop(1);
         }
         var masterLock:Entity = TimelineUtils.convertClip(asset.masterLock,this);
         masterLock.add(new Id("masterLockScene"));
         _audioGroup.addAudioToEntity(masterLock);
         if(shellApi.checkEvent("tally_ho_down") && shellApi.checkEvent("code_entered"))
         {
            timeline = masterLock.get(Timeline);
            timeline.gotoAndStop(1);
         }
      }
      
      private function positionMooseHead() : void
      {
         var bullmoose:Entity = getEntityById("bullmoose");
         var creator:SceneItemCreator = new SceneItemCreator();
         var key:Entity = getEntityById("trophyRoomKey");
         var creaky0:Entity = getEntityById("creaky0");
         var creaky1:Entity = getEntityById("creaky1");
         var creaky2:Entity = getEntityById("creaky2");
         var creaky3:Entity = getEntityById("creaky3");
         var spatial:Spatial = bullmoose.get(Spatial);
         this.addSystem(new SceneObjectMotionSystem());
         if(shellApi.checkEvent("moose_facing_1"))
         {
            removeEntity(creaky0);
            spatial.rotation = 45;
            if(shellApi.checkEvent("moose_facing_2"))
            {
               removeEntity(creaky1);
               spatial.rotation = 90;
               if(shellApi.checkEvent("moose_facing_3"))
               {
                  spatial.x = 1580;
                  spatial.y = 910;
                  spatial.rotation = 375;
                  removeEntity(creaky2);
                  removeEntity(creaky3);
                  if(key)
                  {
                     creator.make(key,new Point(25,100));
                  }
               }
               else
               {
                  creaky2.add(new AlertSound());
                  creaky3.add(new AlertSound());
               }
            }
            else
            {
               creaky1.add(new AlertSound());
               creaky2.add(new AlertSound());
               creaky3.remove(Platform);
            }
         }
         else
         {
            creaky0.add(new AlertSound());
            creaky1.remove(Platform);
            creaky2.remove(Platform);
            creaky3.remove(Platform);
         }
      }
      
      private function setupFire() : void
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
         for(number = 0; number < 2; )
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
         clip = _hitContainer["candle"]["flame2"];
         flameEntity = _flameCreator.createFlame(this,clip,true);
         flameEntity.add(new AudioRange(300,0.01,1)).add(new Id("flame2"));
      }
      
      private function faceLeft(dialogData:DialogData) : void
      {
         var winston:Entity = getEntityById("winston");
         CharUtils.setDirection(winston,false);
      }
      
      private function turnToPlayer(vanBuren:Entity) : void
      {
         CharUtils.setDirection(vanBuren,false);
         var dialog:Dialog = vanBuren.get(Dialog);
         dialog.faceSpeaker = false;
         dialog.sayById("lucky");
      }
      
      private function removeVanBuren(vanBuren:Entity) : void
      {
         removeEntity(vanBuren);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var characterMotion:CharacterMotionControl = null;
         var door:Entity = null;
         var dialog:Dialog = null;
         var interaction:Interaction = null;
         var masterLock:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var timeline:Timeline = null;
         var flames:Entity = null;
         var trophyRoomDoor:Entity = null;
         var keyLock:Entity = null;
         var securityPanel:Entity = null;
         var vanBuren:Entity = getEntityById("vanBuren");
         switch(event)
         {
            case "voice_authorization":
               thoughtHandler();
               break;
            case "to_the_trophies":
               SceneUtil.lockInput(this,false);
               CharUtils.lockControls(player,false,false);
               shellApi.completeEvent("welcome");
               characterMotion = player.get(CharacterMotionControl);
               characterMotion.maxVelocityX = 800;
               CharUtils.moveToTarget(vanBuren,2582,980,true,removeVanBuren);
               break;
            case "nonsense_boy":
               CharUtils.setAnim(vanBuren,Laugh);
               dialog = vanBuren.get(Dialog);
               dialog.sayById("nonsense");
               break;
            case "use_full_pitcher":
               flames = getEntityById("flame0");
               if(flames)
               {
                  if(!_locked)
                  {
                     SkinUtils.setSkinPart(player,"item","survival_4_pitcher");
                     InteractionCreator.addToEntity(flames,["click"]);
                     sceneInteraction = new SceneInteraction();
                     sceneInteraction.reached.addOnce(quellTheFlames);
                     sceneInteraction.validCharStates = new Vector.<String>();
                     sceneInteraction.validCharStates.push("stand","walk");
                     flames.add(sceneInteraction);
                     interaction = flames.get(Interaction);
                     interaction.click.dispatch(flames);
                  }
               }
               else
               {
                  dialog = player.get(Dialog);
                  dialog.sayById("no_use");
               }
               break;
            case "hidden_path_open":
               openPassage("passageLower");
               break;
            case "use_trophy_room_key":
               trophyRoomDoor = getEntityById("doorTrophy");
               if(!shellApi.checkEvent("trophy_room_unlocked"))
               {
                  interaction = trophyRoomDoor.get(Interaction);
                  sceneInteraction = trophyRoomDoor.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  sceneInteraction.validCharStates = new Vector.<String>();
                  sceneInteraction.validCharStates.push("walk","stand");
                  sceneInteraction.offsetX = -10;
                  sceneInteraction.reached.add(unlockTrophyRoom);
                  interaction.click.dispatch(trophyRoomDoor);
               }
               else
               {
                  dialog = player.get(Dialog);
                  dialog.sayById("no_use");
               }
               break;
            case "use_tally_ho":
               if(!shellApi.checkEvent("tally_ho_down"))
               {
                  dialog = getEntityById("recording_entity").get(Dialog);
                  dialog.complete.addOnce(tallyHoGiven);
               }
               break;
            case "code_entered":
               keyLock = getEntityById("keyLockScene");
               timeline = keyLock.get(Timeline);
               timeline.gotoAndStop(1);
               securityPanel = getEntityById("securityInteraction");
               _addressingPanel = false;
               if(shellApi.checkEvent("tally_ho_down"))
               {
                  ToolTipCreator.removeFromEntity(securityPanel);
                  sceneInteraction = securityPanel.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  interaction = securityPanel.get(Interaction);
                  interaction.removeAll();
                  masterLock = getEntityById("masterLockScene");
                  timeline = masterLock.get(Timeline);
                  timeline.gotoAndStop(1);
                  door = getEntityById("doorGrounds");
                  sceneInteraction = door.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  sceneInteraction.reached.add(toTheGrounds);
               }
               else
               {
                  sceneInteraction = securityPanel.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  sceneInteraction.reached.add(askForTallyHo);
               }
               break;
            case "use_armory_key":
               dialog = player.get(Dialog);
               dialog.sayById("no_use");
               break;
            case "use_empty_pitcher":
               dialog = player.get(Dialog);
               dialog.sayById("no_use");
               break;
            case "use_spear":
               dialog = player.get(Dialog);
               dialog.sayById("no_use");
               break;
            case "use_tainted_meat":
               dialog = player.get(Dialog);
               dialog.sayById("no_use");
         }
      }
      
      protected function mainAlertSounded() : void
      {
         var creakyObject:Entity = null;
         var dialog:Dialog = null;
         var mooseHead:Entity = getEntityById("bullmoose");
         var shakeMotion:ShakeMotion = mooseHead.get(ShakeMotion);
         shakeMotion.active = true;
         if(!shellApi.checkEvent("moose_facing_2"))
         {
            if(!shellApi.checkEvent("moose_facing_1"))
            {
               if(!shellApi.checkEvent("ate_meat"))
               {
                  dialog = player.get(Dialog);
                  dialog.sayById("fragile");
                  creakyObject = getEntityById("creaky0");
                  creakyObject.remove(Platform);
               }
               else
               {
                  creakyObject = getEntityById("creaky0");
                  creakyObject.remove(AlertSound);
                  shellApi.triggerEvent("moose_facing_1",true);
               }
            }
            else
            {
               creakyObject = getEntityById("creaky1");
               creakyObject.remove(AlertSound);
               creakyObject = getEntityById("creaky2");
               creakyObject.remove(AlertSound);
               shellApi.triggerEvent("moose_facing_2",true);
            }
         }
         else
         {
            creakyObject = getEntityById("creaky2");
            creakyObject.remove(AlertSound);
            creakyObject = getEntityById("creaky3");
            creakyObject.remove(AlertSound);
            shellApi.triggerEvent("moose_facing_3",true);
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,endMooseHeadShake));
      }
      
      private function endMooseHeadShake() : void
      {
         var creakyObject:Entity = null;
         var sceneObjectMotion:SceneObjectMotion = null;
         var platformCollider:PlatformCollider = null;
         var audio:Audio = null;
         var threshold:Threshold = null;
         var number:int = 0;
         var destination:Destination = null;
         var mooseHead:Entity = getEntityById("bullmoose");
         var spatialAddition:SpatialAddition = mooseHead.get(SpatialAddition);
         var shakeMotion:ShakeMotion = mooseHead.get(ShakeMotion);
         var motion:Motion = player.get(Motion);
         motion.velocity.y = 0;
         spatialAddition.x = spatialAddition.y = 0;
         shakeMotion.active = false;
         var tween:Tween = mooseHead.get(Tween);
         var spatial:Spatial = mooseHead.get(Spatial);
         if(shellApi.checkEvent("moose_facing_3"))
         {
            mooseHead.add(new ValidHit("wood"));
            mooseHead.add(new Edge(70,70,70,0));
            mooseHead.add(new BitmapCollider());
            mooseHead.add(new SceneCollider());
            mooseHead.add(new CurrentHit());
            mooseHead.add(new ZoneCollider());
            mooseHead.add(new MotionBounds(player.get(MotionBounds).box));
            motion = new Motion();
            motion.friction = new Point(0,0);
            motion.maxVelocity = new Point(1000,1000);
            motion.minVelocity = new Point(0,0);
            motion.acceleration = new Point(0,MotionUtils.GRAVITY);
            motion.velocity.x = 100;
            mooseHead.add(motion);
            sceneObjectMotion = new SceneObjectMotion();
            sceneObjectMotion.rotateByPlatform = false;
            sceneObjectMotion.platformFriction = 10;
            mooseHead.add(sceneObjectMotion);
            platformCollider = new PlatformCollider();
            mooseHead.add(platformCollider);
            audio = mooseHead.get(Audio);
            audio.playCurrentAction("roll");
            threshold = new Threshold("y",">=");
            threshold.threshold = 870;
            threshold.entered.add(mooseHeadCrash);
            mooseHead.add(threshold);
            for(number = 0; number < 4; )
            {
               creakyObject = getEntityById("creaky" + number);
               if(creakyObject)
               {
                  creakyObject.remove(Platform);
                  removeEntity(creakyObject,true);
               }
               number++;
            }
            spatial = player.get(Spatial);
            destination = CharUtils.moveToTarget(player,spatial.x,980,true);
            destination.ignorePlatformTarget = true;
         }
         else if(shellApi.checkEvent("moose_facing_2"))
         {
            removeEntity(getEntityById("creaky1"));
            creakyObject = getEntityById("creaky2");
            creakyObject.remove(Platform);
            tween.to(spatial,1,{
               "rotation":90,
               "onComplete":updateMooseHead,
               "ease":Quadratic.easeOut,
               "onCompleteParams":[getEntityById("creaky3")]
            });
         }
         else if(shellApi.checkEvent("moose_facing_1"))
         {
            removeEntity(getEntityById("creaky0"));
            tween.to(spatial,1,{
               "rotation":45,
               "onComplete":updateMooseHead,
               "ease":Quadratic.easeOut,
               "onCompleteParams":[getEntityById("creaky1"),getEntityById("creaky2")]
            });
         }
      }
      
      private function updateMooseHead(newPlatform1:Entity = null, newPlatform2:Entity = null) : void
      {
         if(newPlatform1)
         {
            newPlatform1.add(new Platform()).add(new AlertSound());
         }
         if(newPlatform2)
         {
            newPlatform2.add(new Platform()).add(new AlertSound());
         }
      }
      
      private function mooseHeadCrash() : void
      {
         var mooseHead:Entity = getEntityById("bullmoose");
         mooseHead.remove(Threshold);
         var audio:Audio = mooseHead.get(Audio);
         audio.playCurrentAction("random");
         var threshold:Threshold = new Threshold("x",">=");
         threshold.threshold = 1560;
         threshold.entered.add(endMooseHeadRoll);
         mooseHead.add(threshold);
      }
      
      private function endMooseHeadRoll() : void
      {
         var mooseHead:Entity = getEntityById("bullmoose");
         var spatial:Spatial = mooseHead.get(Spatial);
         mooseHead.remove(Motion);
         var tween:Tween = mooseHead.get(Tween);
         tween.to(spatial,0.3,{
            "x":spatial.x + 20,
            "rotation":375,
            "ease":Quadratic.easeOut
         });
         var key:Entity = getEntityById("trophyRoomKey");
         var creator:SceneItemCreator = new SceneItemCreator();
         creator.make(key,new Point(25,100));
         var audio:Audio = mooseHead.get(Audio);
         audio.stopActionAudio("roll");
      }
      
      private function getInPosition(player:Entity, horn:Entity) : void
      {
         var spatial:Spatial = null;
         if(!_atAttention)
         {
            spatial = horn.get(Spatial);
            CharUtils.moveToTarget(player,spatial.x + 40,spatial.y,false,blowThatHorn,new Point(10,10));
         }
      }
      
      private function blowThatHorn(player:Entity) : void
      {
         CharUtils.setDirection(player,false);
         CharUtils.setAnim(player,Sneeze);
         SceneUtil.lockInput(this);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("fire",holdTheNote);
      }
      
      private function holdTheNote() : void
      {
         var horn:Entity = getEntityById("hornInteraction");
         var audio:Audio = horn.get(Audio);
         audio.playCurrentAction("random");
         var timeline:Timeline = player.get(Timeline);
         timeline.stop();
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,summonButler));
      }
      
      private function summonButler() : void
      {
         var dialog:Dialog = null;
         var timeline:Timeline = player.get(Timeline);
         timeline.play();
         var winston:Entity = getEntityById("winston");
         if(winston && shellApi.checkEvent("ate_meat"))
         {
            _atAttention = true;
            SceneUtil.lockInput(this);
            SceneUtil.setCameraTarget(this,winston,false,0.05);
            dialog = winston.get(Dialog);
            dialog.sayById("startled");
            dialog.complete.add(butlerHasBeenSummoned);
         }
         else
         {
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function butlerHasBeenSummoned(dialogData:DialogData) : void
      {
         var winston:Entity = null;
         if(!_caught)
         {
            winston = getEntityById("winston");
            SceneUtil.lockInput(this,false);
            SceneUtil.setCameraTarget(this,player,false,0.05);
            CharUtils.moveToTarget(winston,1960,486,true,butlerAtEndOfStairs);
         }
      }
      
      private function butlerAtEndOfStairs(winston:Entity) : void
      {
         var timeline:Timeline = null;
         if(!_caught)
         {
            CharUtils.setAnim(winston,Think);
            timeline = winston.get(Timeline);
            timeline.labelReached.add(winstonThinkHandler);
         }
      }
      
      private function winstonThinkHandler(label:String) : void
      {
         var winston:Entity = null;
         var timeline:Timeline = null;
         var destination:Destination = null;
         if(!_caught)
         {
            if(label == "loop")
            {
               _thinkLoop++;
               if(_thinkLoop == 15)
               {
                  _thinkLoop = 0;
                  winston = getEntityById("winston");
                  timeline = winston.get(Timeline);
                  timeline.labelReached.removeAll();
                  CharUtils.stateDrivenOn(winston);
                  CharUtils.moveToTarget(winston,2550,486,true,butlerBackInPosition);
                  destination = winston.get(Destination);
                  destination.setDirectionOnReached("left");
               }
            }
         }
      }
      
      private function butlerBackInPosition(winston:Entity) : void
      {
         CharUtils.setDirection(winston,false);
         _atAttention = false;
         CharUtils.lockControls(winston);
      }
      
      private function openPassage(name:String) : void
      {
         var trigger:Entity = EntityUtils.createSpatialEntity(this,_hitContainer[name]);
         InteractionCreator.addToEntity(trigger,["click"]);
         ToolTipCreator.addToEntity(trigger);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         if(name == "passageLower")
         {
            sceneInteraction.minTargetDelta = new Point(50,100);
         }
         else
         {
            sceneInteraction.minTargetDelta = new Point(35,100);
         }
         if(_behindWall)
         {
            sceneInteraction.reached.add(outOfHiddenPassage);
         }
         else
         {
            sceneInteraction.reached.add(intoHiddenPassage);
         }
         trigger.add(sceneInteraction).add(new Id(name));
      }
      
      private function intoHiddenPassage(character:Entity, passage:Entity) : void
      {
         var display:Display = null;
         var layer:Entity = null;
         var name:String = null;
         var threshold:Threshold = null;
         var dialog:Dialog = null;
         var fsmControl:FSMControl = null;
         var pathBlock:Entity = null;
         var pathDisplay:DisplayObjectContainer = null;
         var index:int = 0;
         var playerDisplay:Display = null;
         var passages:Array = null;
         var sceneInteraction:SceneInteraction = null;
         var hit:Entity = null;
         var offHits:Array = null;
         var id:Id = passage.get(Id);
         var passageUpper:Entity = getEntityById("passageUpper");
         var painting:Entity = getEntityById("painting");
         var winston:Entity = getEntityById("winston");
         if(winston)
         {
            winston.remove(NPCDetector);
            if(_paintingDisturbed)
            {
               threshold = new Threshold("x",">=",passageUpper,-25);
               threshold.entered.addOnce(readdDetectorToButler);
               player.add(threshold);
            }
         }
         if(id.id == "passageLower" && !_firePutOut)
         {
            dialog = player.get(Dialog);
            dialog.sayById("too_hot");
         }
         else
         {
            if(id.id == "passageUpper")
            {
               fsmControl = player.get(FSMControl);
               fsmControl.setState("jump");
            }
            _behindWall = true;
            layer = getEntityById("hiddenPassage");
            display = layer.get(Display);
            pathBlock = this.getEntityById("pathBlock");
            pathDisplay = Display(pathBlock.get(Display)).displayObject;
            index = pathDisplay.parent.getChildIndex(pathDisplay);
            playerDisplay = player.get(Display);
            playerDisplay.setContainer(pathDisplay.parent,index);
            passages = ["passageUpper","passageLower"];
            for each(name in passages)
            {
               passage = getEntityById(name);
               if(passage)
               {
                  sceneInteraction = passage.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  sceneInteraction.reached.add(outOfHiddenPassage);
               }
            }
            offHits = ["wood","creaky0","creaky1","creaky2","creaky3"];
            for each(name in offHits)
            {
               hit = getEntityById(name);
               if(hit)
               {
                  hit.remove(Platform);
               }
            }
            hit = getEntityById("hiddenWalls");
            hit.add(new Wall());
            if(!_paintingDisturbed)
            {
               InteractionCreator.addToEntity(painting,["click"]);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.add(moveThePainting);
               painting.add(sceneInteraction);
               ToolTipCreator.addToEntity(painting);
            }
         }
      }
      
      private function moveThePainting(player:Entity, painting:Entity) : void
      {
         ToolTipCreator.removeFromEntity(painting);
         _paintingDisturbed = true;
         var tween:Tween = new Tween();
         var spatial:Spatial = painting.get(Spatial);
         tween.to(spatial,1,{"x":spatial.x - 80});
         painting.add(tween);
         painting.remove(Interaction);
         painting.remove(SceneInteraction);
         openPassage("passageUpper");
         var passageUpper:Entity = getEntityById("passageUpper");
         var threshold:Threshold = new Threshold("x",">=",passageUpper,-25);
         threshold.entered.addOnce(readdDetectorToButler);
         player.add(threshold);
         var audio:Audio = painting.get(Audio);
         audio.playCurrentAction("random");
      }
      
      private function outOfHiddenPassage(character:Entity, passage:Entity) : void
      {
         var display:Display = null;
         var layer:Entity = null;
         var name:String = null;
         var detector:NPCDetector = null;
         var dialog:Dialog = null;
         var fsmControl:FSMControl = null;
         var playerDisplay:Display = null;
         var passages:Array = null;
         var sceneInteraction:SceneInteraction = null;
         var hit:Entity = null;
         var onHits:Array = null;
         var id:Id = passage.get(Id);
         var winston:Entity = getEntityById("winston");
         if(winston)
         {
            detector = new NPCDetector(500);
            detector.detected.addOnce(playerDetected);
            winston.add(detector);
            player.remove(Threshold);
         }
         if(id.id == "passageLower" && !_firePutOut)
         {
            dialog = player.get(Dialog);
            dialog.sayById("too_hot");
         }
         else
         {
            if(id.id == "passageUpper")
            {
               fsmControl = player.get(FSMControl);
               fsmControl.setState("jump");
            }
            _behindWall = false;
            layer = getEntityById("interactive");
            display = layer.get(Display);
            playerDisplay = player.get(Display);
            playerDisplay.setContainer(display.displayObject);
            passages = ["passageUpper","passageLower"];
            for each(name in passages)
            {
               passage = getEntityById(name);
               if(passage)
               {
                  sceneInteraction = passage.get(SceneInteraction);
                  sceneInteraction.reached.removeAll();
                  sceneInteraction.reached.add(intoHiddenPassage);
               }
            }
            onHits = ["wood","creaky0","creaky1","creaky2","creaky3"];
            for each(name in onHits)
            {
               hit = getEntityById(name);
               if(hit)
               {
                  if(name.indexOf("creaky") == -1)
                  {
                     hit.add(new Platform());
                  }
                  else if((name == "creaky0" || name == "creaky1") && !shellApi.checkEvent("moose_facing_1"))
                  {
                     hit.add(new Platform());
                  }
                  else if(name == "creaky2" && (shellApi.checkEvent("moose_facing_1") || shellApi.checkEvent("moose_facing_2")))
                  {
                     hit.add(new Platform());
                  }
                  else if(name == "creaky3" && shellApi.checkEvent("moose_facing_2"))
                  {
                     hit.add(new Platform());
                  }
               }
            }
            hit = getEntityById("hiddenWalls");
            hit.remove(Wall);
         }
      }
      
      private function approachCandle(player:Entity, candle:Entity) : void
      {
         var spatial:Spatial = null;
         var tween:Tween = null;
         var wick:Entity = null;
         var path:Entity = null;
         var audio:Audio = null;
         if(!_usedCandle && !_locked)
         {
            _usedCandle = true;
            _locked = true;
            CharUtils.setDirection(player,false);
            CharUtils.setAnim(player,Pull);
            spatial = player.get(Spatial);
            tween = new Tween();
            tween.to(spatial,3,{
               "x":spatial.x + 20,
               "ease":Quadratic.easeInOut
            });
            player.add(tween);
            spatial = candle.get(Spatial);
            tween = new Tween();
            tween.to(spatial,3,{
               "rotation":45,
               "ease":Quadratic.easeInOut,
               "onComplete":endPull,
               "onCompleteParams":[candle]
            });
            candle.add(tween);
            wick = getEntityById("flame2");
            spatial = wick.get(Spatial);
            tween = new Tween();
            tween.to(spatial,3,{
               "rotation":-45,
               "ease":Quadratic.easeInOut
            });
            wick.add(tween);
            path = getEntityById("pathBlock");
            spatial = path.get(Spatial);
            tween = new Tween();
            tween.to(spatial,3,{
               "x":spatial.x - 140,
               "ease":Quadratic.easeInOut
            });
            path.add(tween);
            audio = path.get(Audio);
            audio.playCurrentAction("random");
            audio = candle.get(Audio);
            audio.playCurrentAction("random");
            ToolTipCreator.removeFromEntity(candle);
         }
      }
      
      private function endPull(candle:Entity) : void
      {
         CharUtils.stateDrivenOn(player);
         candle.remove(SceneInteraction);
         candle.remove(Interaction);
         shellApi.triggerEvent("hidden_path_open");
         var path:Entity = getEntityById("pathBlock");
         var audio:Audio = path.get(Audio);
         audio.stopActionAudio("random");
         _locked = false;
      }
      
      private function quellTheFlames(player:Entity, flames:Entity) : void
      {
         _locked = true;
         CharUtils.setAnim(player,PourPitcher);
         var timeline:Timeline = player.get(Timeline);
         timeline.labelReached.add(animeHandler);
         var spatial:Spatial = flames.get(Spatial);
         var tween:Tween = new Tween();
         tween.to(spatial,3,{
            "scale":spatial.scale * 0.1,
            "ease":Quadratic.easeOut,
            "onComplete":putThemOut,
            "onCompleteParams":[flames]
         });
         flames.add(tween);
      }
      
      private function animeHandler(event:String) : void
      {
         var timeline:Timeline = null;
         var flames:Entity = getEntityById("flame0");
         var audio:Audio = flames.get(Audio);
         if(event == "trigger")
         {
            audio.playCurrentAction("sizzle");
         }
         if(event == "ending")
         {
            SkinUtils.setSkinPart(player,"item","empty");
            timeline = player.get(Timeline);
            timeline.labelReached.removeAll();
            audio.stopAll("effects");
         }
      }
      
      private function putThemOut(flames:Entity) : void
      {
         removeEntity(flames);
         shellApi.triggerEvent("fire_put_out");
         _firePutOut = true;
         _locked = false;
      }
      
      private function playerDetected(player:Entity = null) : void
      {
         SceneUtil.lockInput(this,true);
         CharUtils.lockControls(player);
         MotionUtils.zeroMotion(player);
         var hit:Entity = getEntityById("hiddenWalls");
         hit.remove(Wall);
         var winston:Entity = getEntityById("winston");
         CharUtils.stateDrivenOn(winston);
         _thinkLoop = 0;
         SceneUtil.setCameraTarget(this,winston);
         var navigation:Navigation = winston.get(Navigation);
         if(navigation)
         {
            winston.remove(Navigation);
            winston.remove(Destination);
         }
         var playerSpatial:Spatial = player.get(Spatial);
         var winstonSpatial:Spatial = winston.get(Spatial);
         var characterMotion:CharacterMotionControl = winston.get(CharacterMotionControl);
         characterMotion.maxVelocityX = 200;
         var moveToSpot:Number = player.get(Spatial).x - winston.get(Spatial).x <= 0 ? 200 : -200;
         CharUtils.moveToTarget(winston,player.get(Spatial).x + moveToSpot,winstonSpatial.y,true,suchDisappoint);
         _caught = true;
      }
      
      private function readdDetectorToButler() : void
      {
         var detector:NPCDetector = null;
         var threshold:Threshold = null;
         var winston:Entity = getEntityById("winston");
         if(winston)
         {
            detector = new NPCDetector(500);
            detector.detected.addOnce(playerDetected);
            winston.add(detector);
            threshold = player.get(Threshold);
            threshold.operator = "<=";
            threshold.entered.addOnce(removeButlerDetect);
         }
      }
      
      private function removeButlerDetect() : void
      {
         var threshold:Threshold = null;
         var winston:Entity = getEntityById("winston");
         if(winston)
         {
            winston.remove(NPCDetector);
            threshold = player.get(Threshold);
            threshold.operator = ">=";
            threshold.entered.addOnce(readdDetectorToButler);
         }
      }
      
      private function suchDisappoint(winston:Entity) : void
      {
         var dialog:Dialog = winston.get(Dialog);
         dialog.sayById("caught");
         dialog.complete.add(caughtByButler);
         winston.remove(Navigation);
         winston.remove(Destination);
         var timeline:Timeline = winston.get(Timeline);
         timeline.labelReached.removeAll();
      }
      
      private function caughtByButler(dialogData:DialogData) : void
      {
         SceneUtil.lockInput(this,false,false);
         var butlerPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         butlerPopup.updateText("You were caught sneaking around! Back to your room...","Try Again");
         butlerPopup.configData("butlerPopup.swf","scenes/survival4/shared/butlerPopup/");
         butlerPopup.popupRemoved.addOnce(butlerPopupClosed);
         addChildGroup(butlerPopup);
      }
      
      private function butlerPopupClosed() : void
      {
         shellApi.loadScene(GuestRoom);
      }
      
      private function trophyRoomLocked(player:Entity, doorTrophy:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("need_trophy_room_key");
      }
      
      private function unlockTrophyRoom(player:Entity, doorTrophy:Entity) : void
      {
         CharUtils.lockControls(player);
         SkinUtils.setSkinPart(player,"item","dd_key");
         SkinUtils.setSkinPart(player,"item2","empty");
         var motionThreshold:MotionThreshold = new MotionThreshold("velocity","==");
         motionThreshold.axisValue = "x";
         motionThreshold.threshold = 0;
         motionThreshold.entered.addOnce(useTrophyRoomKey);
         player.add(motionThreshold);
         addSystem(new MotionThresholdSystem(),2);
      }
      
      private function useTrophyRoomKey() : void
      {
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,PourPitcher);
         var timeline:Timeline = player.get(Timeline);
         timeline.labelReached.add(openThatDoor);
      }
      
      private function openThatDoor(label:String) : void
      {
         var timeline:Timeline = null;
         var trophyRoomDoor:Entity = null;
         var audio:Audio = null;
         var sceneInteraction:SceneInteraction = null;
         if(label == "ending")
         {
            timeline = player.get(Timeline);
            timeline.labelReached.removeAll();
            shellApi.triggerEvent("trophy_room_unlocked",true);
            trophyRoomDoor = getEntityById("doorTrophy");
            audio = trophyRoomDoor.get(Audio);
            audio.playCurrentAction("random");
            player.remove(MotionThreshold);
            SkinUtils.setSkinPart(player,"item","empty");
            SkinUtils.setSkinPart(player,"item2","empty");
            sceneInteraction = trophyRoomDoor.get(SceneInteraction);
            sceneInteraction.reached.remove(unlockTrophyRoom);
            sceneInteraction.reached.add(toTheTrophyRoom);
            CharUtils.lockControls(player,false,false);
         }
      }
      
      private function toTheTrophyRoom(player:Entity, doorTrophy:Entity) : void
      {
         var door:Door = doorTrophy.get(Door);
         var doorData:DoorData = door.allData["default"];
         var audio:Audio = doorTrophy.get(Audio);
         audio.playCurrentAction("doorOpened");
         shellApi.loadScene(doorData);
      }
      
      private function lockedTight() : void
      {
         var dialog:Dialog = null;
         var timeline:Timeline = null;
         _pulls++;
         if(_pulls == 1)
         {
            dialog = player.get(Dialog);
            timeline = player.get(Timeline);
            timeline.handleLabel("loop",lockedTight);
            dialog.sayById("must_escape");
         }
         else
         {
            _pulls = 0;
            CharUtils.stateDrivenOn(player);
         }
      }
      
      private function askForPassword(player:Entity, securityPanel:Entity) : void
      {
         var dialog:Dialog = null;
         if(!_addressingPanel)
         {
            _addressingPanel = true;
            SceneUtil.lockInput(this);
            dialog = securityPanel.get(Dialog);
            dialog.sayById("keycode");
            dialog.complete.addOnce(launchSecurityPopup);
         }
      }
      
      private function launchSecurityPopup(dialogData:DialogData) : void
      {
         var securityPanel:SecurityPopup = super.addChildGroup(new SecurityPopup(overlayContainer)) as SecurityPopup;
         securityPanel.complete.add(completeKeyCode);
         securityPanel.closeClicked.add(closedSecurityPopup);
      }
      
      private function completeKeyCode(popup:SecurityPopup) : void
      {
         var securityPanel:Entity = getEntityById("securityInteraction");
         var dialog:Dialog = securityPanel.get(Dialog);
         popup.close();
         dialog.complete.removeAll();
         dialog.sayById("acceptedKey");
      }
      
      private function closedSecurityPopup(popup:SecurityPopup) : void
      {
         _addressingPanel = false;
      }
      
      private function askForTallyHo(player:Entity, security:Entity) : void
      {
         var dialog:Dialog = security.get(Dialog);
         dialog.complete.removeAll();
         dialog.sayById("authorization");
      }
      
      private function tallyHoGiven(dialogData:DialogData) : void
      {
         var masterLock:Entity = null;
         var door:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var voiceLock:Entity = getEntityById("voiceLockScene");
         var audio:Audio = voiceLock.get(Audio);
         audio.playCurrentAction("random");
         var securityPanel:Entity = getEntityById("securityInteraction");
         var dialog:Dialog = securityPanel.get(Dialog);
         dialog.sayById("acceptedKey");
         var timeline:Timeline = voiceLock.get(Timeline);
         timeline.gotoAndStop(1);
         shellApi.triggerEvent("tally_ho_down",true);
         if(shellApi.checkEvent("code_entered"))
         {
            masterLock = getEntityById("masterLockScene");
            timeline = masterLock.get(Timeline);
            timeline.gotoAndStop(1);
            audio = masterLock.get(Audio);
            audio.playCurrentAction("random");
            door = getEntityById("doorGrounds");
            sceneInteraction = door.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            sceneInteraction.reached.add(toTheGrounds);
            removeEntity(getEntityById("securityInteraction"));
         }
      }
      
      private function thoughtHandler() : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(!shellApi.checkItemEvent("voiceRecording"))
         {
            dialog.sayById("no_recording");
         }
         else
         {
            dialog.sayById("tally_ho");
         }
      }
      
      private function tryTheDoor(player:Entity, door:Entity) : void
      {
         var audio:Audio = door.get(Audio);
         audio.playCurrentAction("random");
         CharUtils.setAnim(player,Pull);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("loop",lockedTight);
      }
      
      private function toTheGrounds(player:Entity, doorGrounds:Entity) : void
      {
         var door:Door = doorGrounds.get(Door);
         var doorData:DoorData = door.allData["default"];
         var audio:Audio = doorGrounds.get(Audio);
         audio.playCurrentAction("doorOpened");
         shellApi.loadScene(Grounds,doorData.destinationSceneX,doorData.destinationSceneY,doorData.destinationSceneDirection);
      }
      
      private function wantToGoHome(player:Entity, door:Entity) : void
      {
         var winston:Entity = null;
         var dialog:Dialog = player.get(Dialog);
         var id:Id = door.get(Id);
         if(!shellApi.checkEvent("dinner_sequence"))
         {
            dialog.sayById("get_on_with_it");
         }
         else if(id.id == "doorVanBuren")
         {
            winston = getEntityById("winston");
            dialog = winston.get(Dialog);
            dialog.sayById("dinner");
         }
         else
         {
            dialog.sayById("nom_noms");
         }
      }
   }
}

