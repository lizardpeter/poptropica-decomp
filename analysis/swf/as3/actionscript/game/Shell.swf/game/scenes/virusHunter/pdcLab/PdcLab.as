package game.scenes.virusHunter.pdcLab
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.data.AudioWrapper;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Wall;
   import game.components.hit.Zone;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.KeyboardTyping;
   import game.data.animation.entity.character.Salute;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Tremble;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.pdcLab.components.DoorWalls;
   import game.scenes.virusHunter.pdcLab.components.SensorMC;
   import game.scenes.virusHunter.pdcLab.components.SensorTargetMC;
   import game.scenes.virusHunter.pdcLab.components.Sensors;
   import game.scenes.virusHunter.pdcLab.particles.ParticleExample1;
   import game.scenes.virusHunter.pdcLab.systems.SensorsSystem;
   import game.ui.card.CardView;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class PdcLab extends PlatformerGameScene
   {
      
      private var isMember:Boolean;
      
      private var _goingUp:Boolean = false;
      
      private var _elevatorMoving:Boolean = false;
      
      private var cardView:CardView;
      
      private var _gasEmitter:ParticleExample1;
      
      private var _gasEmitterEntity:Entity;
      
      private var _timer:Timer;
      
      private var _downButton:Entity;
      
      private var _upButton:Entity;
      
      private var _movingElevator:Boolean = false;
      
      private var elevator:Entity;
      
      private var _downPoints:Array;
      
      private var _upPoints:Array;
      
      private var _doorSensors:Entity;
      
      private var _sensors:Entity;
      
      private var _doorC:Entity;
      
      private var virusEvents:VirusHunterEvents;
      
      private var usedPhoto:Boolean = false;
      
      private var popup:VirusPopupVideo;
      
      private var _beadString1:Entity;
      
      private var _beadString2:Entity;
      
      private var _beadString3:Entity;
      
      private var _beadString4:Entity;
      
      private var _beadString5:Entity;
      
      private var _beadString6:Entity;
      
      public function PdcLab()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/pdcLab/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var i:uint = 0;
         virusEvents = super.events as VirusHunterEvents;
         elevator = super.getEntityById("elevator");
         var downMC:MovieClip = super._hitContainer["eDownButton"];
         var upMC:MovieClip = super._hitContainer["eUpButton"];
         _downButton = new Entity();
         _upButton = new Entity();
         _downButton.add(new Display(downMC));
         _upButton.add(new Display(upMC));
         var interaction:Interaction = InteractionCreator.addToEntity(_downButton,["down"]);
         interaction.down.add(downClicked);
         var interaction2:Interaction = InteractionCreator.addToEntity(_upButton,["down"]);
         interaction2.down.add(upClicked);
         var tipDown:Entity = ToolTipCreator.create("click",downMC.x,downMC.y);
         EntityUtils.addParentChild(tipDown,_downButton);
         this.addEntity(tipDown);
         var tipUp:Entity = ToolTipCreator.create("click",upMC.x,upMC.y);
         EntityUtils.addParentChild(tipUp,_upButton);
         this.addEntity(tipUp);
         super.addEntity(_downButton);
         super.addEntity(_upButton);
         super.addSystem(new SensorsSystem(super._hitContainer),58);
         var doorA:Entity = new Entity().add(new SensorTargetMC(super._hitContainer["doorA"])).add(new Id("doorA")).add(new SensorMC(super._hitContainer["sensorA"]));
         var doorB:Entity = new Entity().add(new SensorTargetMC(super._hitContainer["doorB"])).add(new Id("doorB")).add(new SensorMC(super._hitContainer["sensorB"]));
         var doorC:Entity = new Entity().add(new SensorTargetMC(super._hitContainer["doorC"])).add(new Id("doorC")).add(new SensorMC(super._hitContainer["sensorC"],true));
         super._hitContainer["doorC"].doorMech.passLight.gotoAndStop("locked");
         _doorC = doorC;
         super.addEntity(doorA);
         super.addEntity(doorB);
         super.addEntity(doorC);
         _sensors = new Entity().add(new DoorWalls(new <Entity>[super.getEntityById("wallA"),super.getEntityById("wallB"),super.getEntityById("wallC")])).add(new Sensors(new <Entity>[doorA,doorB,doorC],new <Entity>[super.player]));
         super.addEntity(_sensors);
         var dr1:Entity = super.getEntityById("npc");
         var dr2:Entity = super.getEntityById("npc2");
         var lange:Entity = super.getEntityById("npc3");
         var clerk:Entity = super.getEntityById("npc4");
         var langeInteraction:SceneInteraction = lange.get(SceneInteraction);
         langeInteraction.reached.removeAll();
         langeInteraction.reached.add(langeClicked);
         super.shellApi.eventTriggered.add(handleEventTriggered);
         initParticles();
         var zoneHitEntity:Entity = super.getEntityById("zoneGas");
         var zoneHit:Zone = zoneHitEntity.get(Zone);
         zoneHit.entered.add(startParticles);
         zoneHit.exitted.add(stopParticles);
         zoneHit.shapeHit = false;
         zoneHit.pointHit = true;
         var zoneBackRoomEntity:Entity = super.getEntityById("zoneBackRoom");
         var zoneBackRoom:Zone = zoneBackRoomEntity.get(Zone);
         zoneBackRoom.entered.add(moveOutOfBackRoom);
         zoneBackRoom.shapeHit = false;
         zoneBackRoom.pointHit = true;
         super._hitContainer["monitors"].mouseEnabled = false;
         super._hitContainer["server"].mouseEnabled = false;
         super._hitContainer["mixer1"].mouseEnabled = false;
         super._hitContainer["mixer2"].mouseEnabled = false;
         super._hitContainer["labCreatures"].mouseEnabled = false;
         super._hitContainer["labAnimals"].mouseEnabled = false;
         super._hitContainer["animalGlass"].mouseEnabled = false;
         super._hitContainer["monitors"].mouseChildren = false;
         super._hitContainer["server"].mouseChildren = false;
         super._hitContainer["mixer1"].mouseChildren = false;
         super._hitContainer["mixer2"].mouseChildren = false;
         super._hitContainer["labCreatures"].mouseChildren = false;
         super._hitContainer["labAnimals"].mouseChildren = false;
         super._hitContainer["animalGlass"].mouseChildren = false;
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToAllEntities();
         trace("virusEvents.TALKED_TO_GIRL:talked_to_girl");
         trace("super.shellApi.checkEvent(talked_to_girl):" + super.shellApi.checkEvent("talked_to_girl"));
         trace("super.shellApi.checkEvent(virusEvents.TALKED_TO_GIRL):" + super.shellApi.checkEvent("talked_to_girl"));
         var doorBackRoom:Entity = super.getEntityById("door2");
         if(!super.shellApi.checkEvent("lange_in_back_room"))
         {
            Interaction(doorBackRoom.get(Interaction)).lock = true;
         }
         else if(!super.shellApi.checkEvent("talked_to_girl"))
         {
            super._hitContainer["doorC"].doorMech.passLight.gotoAndStop("open");
            SensorMC(_doorC.get(SensorMC)).locked = false;
            Interaction(doorBackRoom.get(Interaction)).lock = false;
            zoneBackRoom.entered.removeAll();
            super.removeEntity(lange);
         }
         else
         {
            trace("DAY 2 STUFF");
            super._hitContainer["doorC"].doorMech.passLight.gotoAndStop("open");
            SensorMC(_doorC.get(SensorMC)).locked = true;
            Interaction(doorBackRoom.get(Interaction)).lock = true;
         }
         var entity:Entity = new Entity();
         var audio:Audio = new Audio();
         audio.play("effects/insect_flies_02_L.mp3",true,["position","effects"]);
         entity.add(audio);
         entity.add(new Spatial(680,1000));
         entity.add(new AudioRange(500,0,0.4,Quad.easeIn));
         entity.add(new Id("soundSource"));
         super.addEntity(entity);
         if(super.shellApi.checkEvent("completed_tutorial") && !this.shellApi.checkEvent("talked_to_girl"))
         {
            super.removeEntity(lange);
         }
         for(i = 1; i <= 6; )
         {
            this["_beadString" + i] = TimelineUtils.convertClip(super._hitContainer["string" + i],this);
            i++;
         }
         SceneInteraction(super.getEntityById("door1").get(SceneInteraction)).reached.add(shakeBeadDoor);
         super.loaded();
      }
      
      private function downClicked($entity:Entity) : void
      {
         var downMC:MovieClip = null;
         var movingHitData:MovingHitData = null;
         var elevatorAudio:Audio = null;
         var wrapper:AudioWrapper = null;
         if(!_elevatorMoving)
         {
            _elevatorMoving = true;
            downMC = Display($entity.get(Display)).displayObject as MovieClip;
            downMC.play();
            movingHitData = elevator.get(MovingHitData);
            movingHitData.pause = false;
            movingHitData.reachedFinalPoint.addOnce(elevatorReachedPoint);
            if(_goingUp)
            {
               movingHitData.points.reverse();
               movingHitData.pointIndex = 0;
               _goingUp = false;
            }
            super.shellApi.triggerEvent("playButtonSound");
            elevatorAudio = elevator.get(Audio);
            wrapper = elevatorAudio.playCurrentAction("effects");
         }
      }
      
      private function upClicked($entity:Entity) : void
      {
         var upMC:MovieClip = null;
         var movingHitData:MovingHitData = null;
         var elevatorAudio:Audio = null;
         var wrapper:AudioWrapper = null;
         if(!_elevatorMoving)
         {
            _elevatorMoving = true;
            upMC = Display($entity.get(Display)).displayObject as MovieClip;
            upMC.play();
            movingHitData = elevator.get(MovingHitData);
            if(movingHitData.pointIndex != 0)
            {
               movingHitData.points.reverse();
               movingHitData.pointIndex = 0;
               _goingUp = true;
            }
            else
            {
               movingHitData.pause = false;
            }
            movingHitData.reachedFinalPoint.addOnce(elevatorReachedPoint);
            super.shellApi.triggerEvent("playButtonSound");
            elevatorAudio = elevator.get(Audio);
            wrapper = elevatorAudio.playCurrentAction("effects");
         }
      }
      
      private function elevatorReachedPoint() : void
      {
         _elevatorMoving = false;
         var elevatorAudio:Audio = elevator.get(Audio);
         elevatorAudio.stopActionAudio("effects");
      }
      
      private function langeClicked(player:Entity, npc:Entity) : void
      {
         if(!super.shellApi.checkHasItem("dossier"))
         {
            SceneUtil.lockInput(this,true);
            super.shellApi.triggerEvent("talkToLange");
         }
         else if(!super.shellApi.checkHasItem("photo"))
         {
            super.shellApi.triggerEvent("findJoe");
         }
         else if(!super.shellApi.checkEvent("talked_to_girl"))
         {
            super.shellApi.triggerEvent("givePicture");
         }
         else if(!super.shellApi.checkEvent("talked_to_lange_d2"))
         {
            SceneUtil.lockInput(this,true);
            Dialog(super.player.get(Dialog)).sayById("borrow_ship");
         }
         else
         {
            Dialog(npc.get(Dialog)).sayById("contain_dog");
         }
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var lange:Entity = null;
         var doorBackRoom:Entity = null;
         var zoneBackRoomEntity:Entity = null;
         var zoneBackRoom:Zone = null;
         var charGroup:CharacterGroup = null;
         switch(event)
         {
            case "talkedToLange9":
               CharUtils.setAnim(super.player,Tremble,false);
               break;
            case "playerAgrees":
               lange = super.getEntityById("npc3");
               CharUtils.setAnim(lange,KeyboardTyping,false);
               CharUtils.setAnim(super.player,Stand,false);
               _timer = new Timer(3000,1);
               _timer.addEventListener("timerComplete",pullUpBriefing);
               _timer.start();
               break;
            case "showBriefing":
               showPopup();
               break;
            case "showBriefing3":
               break;
            case "gotItem_camera":
               SceneUtil.lockInput(this,false);
               CharUtils.stateDrivenOn(super.player);
               break;
            case "givePicture":
               if(usedPhoto || super.shellApi.checkEvent("completed_tutorial"))
               {
                  Dialog(super.player.get(Dialog)).sayById("alreadyUsedPhoto");
               }
               else if(Spatial(super.player.get(Spatial)).x > 850)
               {
                  Dialog(super.player.get(Dialog)).sayById("hereIsPhoto");
                  SceneUtil.lockInput(this,true);
                  CharUtils.moveToTarget(super.player,1350,super.sceneData.bounds.bottom,false,langeStartsTyping);
               }
               else
               {
                  Dialog(super.player.get(Dialog)).sayById("bringPhotoToLange");
               }
               break;
            case "talkAboutJoe5":
               lange = super.getEntityById("npc3");
               CharUtils.setAnim(lange,Stand,false);
               break;
            case "talkedAboutJoe":
               usedPhoto = true;
               SceneUtil.lockInput(this,false);
               super.getEntityById("wallC").remove(Wall);
               super._hitContainer["doorC"].triggered = true;
               super._hitContainer["doorC"].gotoAndPlay("Down");
               super._hitContainer["doorC"].doorMech.passLight.gotoAndStop("open");
               super.shellApi.triggerEvent("playDoorSound");
               SensorMC(_doorC.get(SensorMC)).locked = false;
               doorBackRoom = super.getEntityById("door2");
               Interaction(doorBackRoom.get(Interaction)).lock = false;
               zoneBackRoomEntity = super.getEntityById("zoneBackRoom");
               zoneBackRoom = zoneBackRoomEntity.get(Zone);
               zoneBackRoom.entered.removeAll();
               lange = super.getEntityById("npc3");
               charGroup = super.getGroupById("characterGroup") as CharacterGroup;
               charGroup.addFSM(lange);
               Sleep(lange.get(Sleep)).ignoreOffscreenSleep = true;
               Sleep(lange.get(Sleep)).sleeping = false;
               CharUtils.moveToTarget(lange,1765,1350,false,reachedTarget);
               break;
            case "talked_to_lange_d2":
               SceneUtil.lockInput(this,false);
         }
      }
      
      private function langeStartsTyping(playerEntity:Entity) : void
      {
         CharUtils.setDirection(super.player,true);
         CharUtils.setAnim(super.player,Salute,false);
         var lange:Entity = super.getEntityById("npc3");
         CharUtils.setAnim(lange,KeyboardTyping,false);
         _timer = new Timer(3600,1);
         _timer.addEventListener("timerComplete",pullUpJoe);
         _timer.start();
      }
      
      private function pullUpBriefing($event:TimerEvent) : void
      {
         _timer.removeEventListener("timerComplete",pullUpBriefing);
         var lange:Entity = super.getEntityById("npc3");
         CharUtils.setAnim(lange,Stand,false);
         super.shellApi.triggerEvent("pullUpBriefing");
      }
      
      private function pullUpJoe($event:TimerEvent) : void
      {
         super._hitContainer["monitors"].display.play();
         super.shellApi.triggerEvent("talkAboutJoe");
      }
      
      private function reachedTarget($entity:Entity) : void
      {
         Display($entity.get(Display)).visible = false;
         super._hitContainer["doorC"].triggered = false;
         super._hitContainer["doorC"].play();
         super.shellApi.triggerEvent("playDoorSound");
         super.shellApi.triggerEvent("lange_in_back_room",true);
      }
      
      private function showPopup() : void
      {
         var sceneSoundEntity:Entity = super.getEntityById("sceneSound");
         var sceneAudio:Audio = sceneSoundEntity.get(Audio);
         sceneAudio.stop("Sneaky_Suspense.mp3");
         sceneAudio.stop("tech_lab.mp3");
         popup = super.addChildGroup(new VirusPopupVideo(super.overlayContainer)) as VirusPopupVideo;
         popup.id = "virusPopupVideo";
         popup.ready.addOnce(handleStartedVideo);
         popup.removed.addOnce(finishedVideo);
      }
      
      private function handleStartedVideo(group:Group) : void
      {
         _timer = new Timer(70000,1);
         _timer.addEventListener("timerComplete",closeVideo);
         _timer.start();
      }
      
      private function closeVideo($event:TimerEvent) : void
      {
         popup.close();
      }
      
      private function finishedVideo(popup:VirusPopupVideo) : void
      {
         super.shellApi.triggerEvent("shownBriefing");
      }
      
      private function initParticles() : void
      {
         var group:Group = this;
         var container:DisplayObjectContainer = super._hitContainer;
         _gasEmitter = new ParticleExample1();
         _gasEmitter.init();
         _gasEmitterEntity = EmitterCreator.create(group,container,_gasEmitter,665,1130,null,"gasEmitter");
      }
      
      private function moveOutOfBackRoom(zoneId:String, characterId:String) : void
      {
         if(characterId == "player")
         {
            Spatial(super.player.get(Spatial)).x = 1530;
         }
      }
      
      private function startParticles(zoneId:String, characterId:String) : void
      {
         _gasEmitter.startGas();
         var audioComponent:Audio = _gasEmitterEntity.get(Audio);
         audioComponent.playCurrentAction("doorOpened");
      }
      
      private function stopParticles(zoneId:String, characterId:String) : void
      {
         _gasEmitter.stopGas();
         var audioComponent:Audio = _gasEmitterEntity.get(Audio);
         audioComponent.stopActionAudio("doorOpened");
      }
      
      private function shakeBeadDoor($interactor:Entity, $interacted:Entity) : void
      {
         var i:uint = 0;
         for(i = 1; i <= 6; )
         {
            Timeline(this["_beadString" + i].get(Timeline)).gotoAndPlay(13 - i * 2);
            i++;
         }
      }
   }
}

