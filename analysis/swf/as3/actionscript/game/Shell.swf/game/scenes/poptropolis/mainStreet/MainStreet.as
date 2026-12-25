package game.scenes.poptropolis.mainStreet
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraZoomSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.net.SharedObject;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.motion.Proximity;
   import game.components.motion.Threshold;
   import game.components.render.PlatformDepthCollider;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.LabelHandler;
   import game.data.profile.TribeData;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.emitter.Storm;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.poptropolis.PoptropolisEvents;
   import game.scenes.poptropolis.mainStreet.components.ScreenShake;
   import game.scenes.poptropolis.mainStreet.systems.ScreenShakeSystem;
   import game.scenes.poptropolis.shared.TribeSelectPopup;
   import game.scenes.poptropolis.volcano.Volcano;
   import game.systems.motion.ProximitySystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TribeUtils;
   import game.util.Utils;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Droplet;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _popEvents:PoptropolisEvents;
      
      private var _master:Entity;
      
      private var _frog:Entity;
      
      private var _frogStates:Array = ["blink","croak","swell","jump"];
      
      private var tribeSelect:TribeSelectPopup;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/mainStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         var lso:SharedObject = SharedObject.getLocal("Char","/");
         lso.objectEncoding = 0;
         var skipIntro:Boolean = lso.data.login && lso.data.login.substr(0,9) == "TESTGUEST";
         trace("adShortCut: skipIntro: " + skipIntro);
         if(!this.shellApi.checkEvent("poptropolis_started") && !skipIntro)
         {
            this.shellApi.completeEvent("poptropolis_started");
            this.shellApi.loadScene(Volcano,0,0,null,0,0);
            return;
         }
         super.load();
      }
      
      override public function loaded() : void
      {
         var target:Spatial = null;
         var tween:Tween = null;
         super.loaded();
         _master = this.getEntityById("master");
         getEntityById("char2").add(new PlatformDepthCollider());
         _popEvents = this.events as PoptropolisEvents;
         setupFrog();
         setupRain();
         setupMaster();
         setupTribeMemberAndColumn();
         if(!this.shellApi.checkEvent("selected_tribe"))
         {
            target = new Spatial(1200,550);
            CameraZoomSystem(this.getSystem(CameraZoomSystem)).scaleTarget = 0.8;
            this.shellApi.camera.scale = 0.8;
            this.shellApi.camera.target = target;
            tween = new Tween();
            this.player.add(tween);
            tween.to(target,8,{
               "y":1100,
               "ease":Quad.easeInOut,
               "onComplete":this.introFinished
            });
         }
         else
         {
            selectTribe();
            setupEarthquake();
         }
      }
      
      private function introFinished() : void
      {
         CameraZoomSystem(this.getSystem(CameraZoomSystem)).scaleTarget = 1;
         this.shellApi.camera.scale = 1;
         selectTribe();
         setupEarthquake();
      }
      
      private function selectTribe() : void
      {
         var tribeSelectPopup:TribeSelectPopup = null;
         var tribeData:TribeData = TribeUtils.getTribeOfPlayer(super.shellApi);
         if(tribeData == null)
         {
            tribeSelectPopup = super.addChildGroup(new TribeSelectPopup("scenes/poptropolis/shared/tribeSelectPopup.swf",super.overlayContainer)) as TribeSelectPopup;
            tribeSelectPopup.onTribeSelected.add(tribeSelected);
         }
         else
         {
            tribeSelected(tribeData);
         }
      }
      
      private function tribeSelected(tribeData:TribeData) : void
      {
         var dialog:Dialog = null;
         var data:DialogData = null;
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,this.getJersey));
         this.shellApi.completeEvent("selected_tribe");
         if(_master)
         {
            dialog = _master.get(Dialog);
            if(dialog)
            {
               data = dialog.getDialog("late");
               data.dialog = data.dialog.replace("[tribe]",tribeData.name);
            }
         }
      }
      
      private function getJersey() : void
      {
         super.shellApi.getItem("tribal_jersey",null,true);
      }
      
      private function setupEarthquake() : void
      {
         var shake:ScreenShakeSystem = new ScreenShakeSystem();
         shake.playAudio.add(this.playerAudio);
         this.addSystem(shake);
         var target:Spatial = new Spatial();
         this.shellApi.camera.target = target;
         this.player.add(new ScreenShake(target));
      }
      
      private function playerAudio(boolean:Boolean) : void
      {
         if(boolean)
         {
            AudioUtils.play(this,"effects/earthquake_alt_01.mp3",1,true,["effects"]);
         }
         else
         {
            AudioUtils.getAudio(this).stop("effects/earthquake_alt_01.mp3");
         }
      }
      
      private function setupFrog() : void
      {
         _frog = this.getEntityById("interaction1");
         var audio:Audio = new Audio();
         _frog.add(audio);
         audio.play("effects/single_frog_01_L.mp3",true,["effects","position"]);
         _frog.add(new AudioRange(800));
         var clip:MovieClip = this._hitContainer["interaction1"];
         TimelineUtils.convertClip(clip,this,_frog);
         var timeline:Timeline = _frog.get(Timeline);
         timeline.playing = false;
         var display:Display = _frog.get(Display);
         display.syncedWithSpatial = true;
         var sleep:Sleep = _frog.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         var interation:SceneInteraction = _frog.get(SceneInteraction);
         interation.approach = false;
         interation.triggered.add(handleFrogClick);
         this.handleFrogAnimationEnd();
      }
      
      private function handleFrogAnimationEnd(... args) : void
      {
         var delay:Number = Utils.randNumInRange(1,1);
         var state:String = _frogStates[Utils.randInRange(0,_frogStates.length - 2)];
         SceneUtil.addTimedEvent(this,new TimedEvent(delay,-1,Command.create(this.updateFrog,state)));
      }
      
      private function updateFrog(state:String) : void
      {
         var timeline:Timeline = _frog.get(Timeline);
         if(timeline.playing)
         {
            return;
         }
         timeline.gotoAndPlay(state);
         timeline.handleLabel("blink",handleFrogAnimationEnd);
      }
      
      private function handleFrogClick(player:Entity, frog:Entity) : void
      {
         var audio:Audio = _frog.get(Audio);
         audio.play("effects/clickable_frog_01.mp3",false,["effects","position"]);
         var timeline:Timeline = _frog.get(Timeline);
         timeline.labelHandlers = new Vector.<LabelHandler>();
         timeline.gotoAndPlay("jump");
         timeline.handleLabel("jumpland",hitSand);
         timeline.handleLabel("blink",handleFrogJumpEnd);
      }
      
      private function hitSand() : void
      {
         AudioUtils.play(this,"effects/ls_sand_0" + Utils.randInRange(1,2) + ".mp3",1,false,["effects"]);
      }
      
      private function handleFrogJumpEnd() : void
      {
         var spatial:Spatial = _frog.get(Spatial);
         spatial.x -= 224;
         var clip:MovieClip = this._hitContainer["interaction1"];
         clip.x -= 224;
         this.handleFrogAnimationEnd();
      }
      
      private function setupRain() : void
      {
         var sprite:Sprite = new Sprite();
         sprite.mouseEnabled = false;
         sprite.mouseChildren = false;
         sprite.x = -this.shellApi.viewportWidth * 0.5;
         sprite.y = -this.shellApi.viewportHeight * 0.5;
         this.groupContainer.addChild(sprite);
         var colors:Array = [13171455];
         var random:Random = new Random(1,5);
         var box:RectangleZone = new RectangleZone(0,0,this.shellApi.viewportWidth * 2,this.shellApi.viewportHeight);
         var rain:Storm = new Storm();
         rain.init(random,Droplet,[3],box,new RectangleZone(0,0,0,200),new Point(0,650),new Point(100,0),colors,0.5,true);
         var entity:Entity = EmitterCreator.create(this,sprite,rain,-box.right / 2,-box.bottom / 2,null,"rain");
      }
      
      private function setupMaster() : void
      {
         var proximity:Proximity = null;
         var door:Entity = null;
         var interaction:SceneInteraction = null;
         if(this.shellApi.checkEvent("started_games"))
         {
            this.removeEntity(this.getEntityById("master"));
         }
         else
         {
            this.addSystem(new ProximitySystem());
            _master = this.getEntityById("master");
            this.shellApi.eventTriggered.add(handleEventTriggered);
            if(!this.shellApi.checkEvent("talked_to_mc"))
            {
               proximity = new Proximity(300,this.player.get(Spatial));
               proximity.entered.addOnce(handleNearMaster);
               this._master.add(proximity);
               door = this.getEntityById("doorAdGroundH22");
               interaction = door.get(SceneInteraction);
               interaction.approach = false;
               interaction.triggered.addOnce(this.handleDoorClick);
            }
         }
      }
      
      private function handleDoorClick(player:Entity, door:Entity) : void
      {
         SceneUtil.lockInput(this);
         this.shellApi.camera.target = this._master.get(Spatial);
         Dialog(this._master.get(Dialog)).sayById("meet_you");
      }
      
      private function handleNearMaster(master:Entity) : void
      {
         this.removeSystemByClass(ProximitySystem);
         var sleep:Sleep = this._master.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         this.player.remove(Threshold);
         CharUtils.lockControls(this.player);
         var dialog:Dialog = _master.get(Dialog);
         dialog.sayById("late");
      }
      
      private function setupTribeMemberAndColumn() : void
      {
         var interaction:SceneInteraction = null;
         var entity:Entity = null;
         entity = this.getEntityById("tribeMember");
         interaction = entity.get(SceneInteraction);
         interaction.reached.add(this.sayTribeDialog);
         entity = this.getEntityById("columnInteraction");
         interaction = entity.get(SceneInteraction);
         interaction.approach = false;
         interaction.triggered.add(this.sayTribeDialog);
      }
      
      private function sayTribeDialog(player:Entity, entity:Entity) : void
      {
         var npc:Entity = this.getEntityById("tribeMember");
         var dialog:Dialog = npc.get(Dialog);
         dialog.sayById("hail");
         dialog.complete.addOnce(this.sayTribeResponse);
      }
      
      private function sayTribeResponse(data:DialogData) : void
      {
         var dialog:Dialog = this.player.get(Dialog);
         var playerTribe:TribeData = TribeUtils.getTribeOfPlayer(shellApi);
         if(playerTribe && playerTribe.id == "wildfire")
         {
            dialog.sayById("best");
         }
         else
         {
            dialog.sayById("beaten");
         }
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "run")
         {
            this.shellApi.camera.target = this._master.get(Spatial);
            CharUtils.followPath(_master,new <Point>[new Point(4200,1705)],handleRunComplete);
         }
         if(event == "unlock_door")
         {
            this.shellApi.camera.target = this._master.get(Spatial);
            CharUtils.followPath(_master,new <Point>[new Point(4200,1705)],unlockDoor);
         }
         else if(event == "games")
         {
            Dialog(this._master.get(Dialog)).sayById("games");
         }
         else if(event == "talked_to_mc")
         {
            CharUtils.lockControls(this.player,false,false);
            CharUtils.stateDrivenOn(this.player);
         }
      }
      
      private function handleRunComplete(master:Entity) : void
      {
         CharUtils.lockControls(this.player,false,false);
         CharUtils.stateDrivenOn(this.player);
         this.shellApi.completeEvent("talked_to_mc");
         this.shellApi.camera.target = this.player.get(Spatial);
         this.removeEntity(master);
         var door:Entity = this.getEntityById("doorAdGroundH22");
         var interaction:SceneInteraction = door.get(SceneInteraction);
         interaction.approach = true;
         interaction.triggered.remove(this.handleDoorClick);
      }
      
      private function unlockDoor(master:Entity) : void
      {
         var door:Entity = this.getEntityById("doorAdGroundH22");
         Door(door.get(Door)).open = true;
      }
   }
}

