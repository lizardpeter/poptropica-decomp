package game.scenes.poptropolis.coliseum
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionControl;
   import game.components.motion.RotateToVelocity;
   import game.components.motion.Threshold;
   import game.components.particles.Flame;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Celebrate;
   import game.data.animation.entity.character.Cry;
   import game.data.animation.entity.character.FrontAimFire;
   import game.data.animation.entity.character.PointItem;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.emitter.Storm;
   import game.particles.emitter.specialAbility.Fire;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.poptropolis.PoptropolisEvents;
   import game.scenes.poptropolis.coliseum.popups.BonusQuestPopup;
   import game.scenes.poptropolis.coliseum.popups.EventPopup;
   import game.scenes.poptropolis.coliseum.popups.GameOverPopup;
   import game.scenes.poptropolis.mainStreet.components.ScreenShake;
   import game.scenes.poptropolis.mainStreet.systems.ScreenShakeSystem;
   import game.scenes.poptropolis.shared.Poptropolis;
   import game.scenes.poptropolis.shared.TribeRanksPopup;
   import game.scenes.poptropolis.shared.data.Competitor;
   import game.scenes.poptropolis.shared.data.Opponent;
   import game.scenes.poptropolis.wrestling.Wrestling;
   import game.systems.motion.RotateToVelocitySystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.particles.FlameSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Droplet;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Coliseum extends PlatformerGameScene
   {
      
      private const OPPONENT:String = "opponent";
      
      private var _isMember:Boolean = false;
      
      private var _events:PoptropolisEvents;
      
      private var _master:Entity;
      
      private var _warrior:Entity;
      
      private var _scorekeeper:Entity;
      
      private var arrow:Entity;
      
      private var oldArrow:Spatial;
      
      private var _winnerSteps:Array = [new Point(1041.25,1097.5),new Point(958.25,1120.5),new Point(1129.25,1141.5)];
      
      private var _poptropolis:Poptropolis;
      
      public function Coliseum()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/coliseum/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var i:int = 0;
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         _events = super.events as PoptropolisEvents;
         _isMember = super.shellApi.profileManager.active.isMember;
         this._hitContainer["podium"].visible = false;
         this._hitContainer["tribalFlag"].visible = false;
         _master = this.getEntityById("master");
         _warrior = this.getEntityById("warrior");
         _scorekeeper = this.getEntityById("scorekeeper");
         var allEvents:Array = ["archery_completed","diving_completed","hurdles_completed","javelin_completed","long_jump_completed","pole_vault_completed","weight_lifting_completed","shotput_completed","triple_jump_completed","skiing_completed","volleyball_completed"];
         if(false)
         {
            for(i = 0; i < allEvents.length; )
            {
               this.shellApi.completeEvent(allEvents[i]);
               i++;
            }
         }
         this.setupScoreboard();
         this.setupArrow();
         this.setupRain();
         this.setupCrowdFar();
         this.setupCrowdNear();
         this.setupFlames();
         this.setupCeremony();
         this.setupFinale();
         this.setupBonus();
         _poptropolis = new Poptropolis(this.shellApi,this.poptropolisLoaded);
         _poptropolis.setup();
      }
      
      private function poptropolisLoaded(gameInfo:Poptropolis) : void
      {
         this.setupRankedCompetitors(gameInfo);
      }
      
      private function setupRankedCompetitors(poptropolis:Poptropolis) : void
      {
         var i:int = 0;
         var opponent:Opponent = null;
         var npc:Entity = null;
         var competitors:Vector.<Competitor> = undefined;
         var dialog:Dialog = null;
         var npcCount:int = 0;
         if(this.shellApi.checkEvent("event_completed") && !this.shellApi.checkEvent("wrestling_completed"))
         {
            this.shellApi.removeEvent("event_completed");
            if(!this.shellApi.checkEvent("all_events_completed"))
            {
               competitors = poptropolis.getRankings();
               this.setupCompetitors(competitors,poptropolis);
               this.setupPodium(true,competitors.slice(0,3));
               this.setupMasterDialog(poptropolis,competitors[0]);
               SceneUtil.lockInput(this);
               dialog = _master.get(Dialog);
               dialog.sayById("congratulations");
               dialog.complete.addOnce(finshedCongrats);
            }
            else
            {
               competitors = poptropolis.getLeaders();
               this.setupCompetitors(competitors,poptropolis);
               this.setupPodium(true,competitors.slice(0,3));
               this.setupMasterDialog(poptropolis,competitors[0]);
            }
         }
         else
         {
            i = 0;
            while(i < poptropolis.opponents.length)
            {
               npc = this.getEntityById("opponent" + (i + 1));
               opponent = poptropolis.opponents[i];
               opponent.applyLook(npc);
               this.replaceTribeDialog(npc,opponent.tribe.name);
               i++;
            }
            this.setupPodium(false);
            this.setupMasterDialog(poptropolis);
         }
      }
      
      private function setupCompetitors(competitors:Vector.<Competitor>, poptropolis:Poptropolis) : void
      {
         var npc:Entity = null;
         var j:int = 0;
         var opponent:Opponent = null;
         var npcCount:int = 0;
         for each(var competitor:Competitor in competitors)
         {
            if(competitor.isNpc())
            {
               npcCount++;
               npc = getEntityById("opponent" + npcCount);
               for(j = 0; j < poptropolis.opponents.length; )
               {
                  opponent = poptropolis.opponents[j];
                  if(competitor.tribe.name == opponent.tribe.name)
                  {
                     opponent.applyLook(npc);
                     this.replaceTribeDialog(npc,opponent.tribe.name);
                  }
                  j++;
               }
            }
         }
      }
      
      private function setupPodium(eventCompleted:Boolean, winners:Vector.<Competitor> = null) : void
      {
         var winner:Competitor = null;
         var spatial:Spatial = null;
         var npcCount:int = 0;
         var placePlayer:Boolean = false;
         var i:int = 0;
         var step:Point = null;
         var entity:Entity = null;
         var flag:Entity = null;
         var podium:MovieClip = this._hitContainer["podium"];
         var tribeFlag:MovieClip = this._hitContainer["tribalFlag"];
         if(!eventCompleted)
         {
            this._hitContainer.removeChild(podium);
            this._hitContainer.removeChild(tribeFlag);
            this.removeEntity(this.getEntityById("podiumSteps"));
         }
         else
         {
            podium.visible = true;
            podium.mouseEnabled = false;
            podium.mouseChildren = false;
            tribeFlag.visible = true;
            tribeFlag.mouseEnabled = false;
            tribeFlag.mouseChildren = false;
            npcCount = 0;
            placePlayer = true;
            for(i = 0; i < winners.length; )
            {
               step = _winnerSteps[i];
               winner = winners[i];
               if(!winner.isNpc())
               {
                  placePlayer = false;
                  entity = this.player;
               }
               else
               {
                  npcCount++;
                  entity = this.getEntityById("opponent" + npcCount);
               }
               spatial = entity.get(Spatial);
               spatial.x = step.x;
               spatial.y = step.y;
               CharUtils.setDirection(entity,false);
               if(i == 0)
               {
                  CharUtils.setAnim(entity,Score);
               }
               else
               {
                  CharUtils.setAnim(entity,Cry);
               }
               i++;
            }
            if(placePlayer)
            {
               CharUtils.setDirection(this.player,false);
               spatial = this.player.get(Spatial);
               spatial.x = 1185;
               spatial.y = 1288;
            }
            winner = winners[0];
            flag = TimelineUtils.convertClip(tribeFlag,this);
            Timeline(flag.get(Timeline)).gotoAndStop(winner.tribe.id);
         }
      }
      
      private function setupMasterDialog(poptropolis:Poptropolis, winner:Competitor = null) : void
      {
         if(!this._master)
         {
            return;
         }
         if(winner)
         {
            this.replaceTribeDialog(this._master,winner.tribe.name);
         }
         this.replaceTribeDialog(this._master,this.shellApi.profileManager.active.avatarName,"[player name]");
      }
      
      private function replaceTribeDialog(npc:Entity, tribeName:String, replaceMarker:String = "[tribe]") : void
      {
         var dialogObj:Object = null;
         var playerName:String = this.shellApi.profileManager.active.avatarName;
         var dict:Dictionary = (npc.get(Dialog) as Dialog).allDialog;
         for(var s:String in dict)
         {
            dialogObj = dict[s];
            if(dialogObj is DialogData)
            {
               (dialogObj as DialogData).dialog = (dialogObj as DialogData).dialog.replace(replaceMarker,tribeName);
            }
            else if(dialogObj is String)
            {
               dict[s] = (dialogObj as String).replace(replaceMarker,tribeName);
            }
         }
      }
      
      private function displayRanksPopup() : TribeRanksPopup
      {
         return _poptropolis.displayRanksPopup();
      }
      
      private function setupScoreboard() : void
      {
         var scoreboard:Entity = this.getEntityById("scoreboardInteraction");
         var interaction:SceneInteraction = scoreboard.get(SceneInteraction);
         interaction.approach = false;
         interaction.triggered.add(this.openScoreboard);
      }
      
      private function openScoreboard(... args) : void
      {
         this.displayRanksPopup();
      }
      
      private function setupArrow() : void
      {
         var clip:MovieClip = this._hitContainer["arrow"];
         if(this.shellApi.checkEvent("started_games"))
         {
            clip.parent.removeChild(clip);
            return;
         }
         this.oldArrow = new Spatial(clip.x,clip.y);
         this.oldArrow.rotation = clip.rotation;
         this.oldArrow.scale = clip.scaleX;
         clip.x = clip.y = 0;
         clip.scaleX = clip.scaleY = 3;
         var item:Entity = CharUtils.getPart(_scorekeeper,"item");
         var display:Display = item.get(Display);
         this.arrow = EntityUtils.createMovingEntity(this,clip,display.displayObject);
         var spatial:Spatial = this.arrow.get(Spatial);
         spatial.rotation = spatial.rotation + 75;
         var sprite:Sprite = new Sprite();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         sprite.x = 24;
         sprite.y = 0;
         sprite.scaleX = sprite.scaleY = 0.3;
         sprite.rotation = -90;
         this.arrow.get(Display).displayObject.addChild(sprite);
         this.arrow.add(new Audio());
         this.arrow.add(new AudioRange(400));
         var audio:Audio = new Audio();
         _scorekeeper.add(audio);
         audio.play("effects/fire_01_L.mp3",true,["effects","position"]);
         _scorekeeper.add(new AudioRange(400));
         var fire:Fire = new Fire();
         fire.init();
         var entity:Entity = EmitterCreator.create(this,sprite,fire,0,0,this.arrow);
      }
      
      private function setupCeremony() : void
      {
         var i:uint = 0;
         if(this.shellApi.checkEvent("started_games"))
         {
            return;
         }
         SceneUtil.lockInput(this);
         player.get(Spatial).x = 50;
         var numOpps:int = Poptropolis.NUM_OPPONENTS;
         for(i = 1; i <= numOpps; )
         {
            this.getEntityById("opponent" + i).get(Spatial).x = 2420 + Math.random() * 100;
            i++;
         }
         _master.get(Spatial).x = 200;
         SceneUtil.setCameraTarget(this,_master);
         CharUtils.followPath(_master,new <Point>[new Point(1230,1288),new Point(1230,1136)],reachedChar1Target);
         SceneUtil.setCameraTarget(this,_master);
      }
      
      private function finshedCongrats(data:DialogData) : void
      {
         SceneUtil.lockInput(this,false);
         CharUtils.stateDrivenOn(this.player);
      }
      
      private function setupFinale() : void
      {
         if(!this.shellApi.checkEvent("all_events_completed"))
         {
            return;
         }
         if(!this.shellApi.checkEvent("event_completed"))
         {
            return;
         }
         if(this.shellApi.checkEvent("bonus_started") || this.shellApi.checkEvent("blocked_from_bonus"))
         {
            return;
         }
         player.get(Spatial).x = _master.get(Spatial).x + 300;
         player.get(Spatial).y = 1288;
         CharUtils.setDirection(player,false);
         SceneUtil.lockInput(this);
         _master.get(Spatial).x = 817;
         _master.get(Spatial).y = 665;
         CharUtils.setDirection(_master,true);
         SceneUtil.setCameraTarget(this,_master);
         this.moveMic();
         Dialog(_master.get(Dialog)).sayById("finale1");
      }
      
      private function setupBonus() : void
      {
         var dialog:Dialog = null;
         if(this.shellApi.checkEvent("bonus_completed"))
         {
            this.removeEntity(this._warrior);
         }
         else if(this.shellApi.checkEvent("bonus_started") && this.shellApi.checkEvent("wrestling_completed"))
         {
            this.shellApi.triggerEvent("bonus_completed",true);
            dialog = this._warrior.get(Dialog);
            dialog.sayById("strength");
            dialog.complete.addOnce(this.fadeWarrior);
         }
      }
      
      private function fadeWarrior(data:DialogData) : void
      {
         var tween:Tween = new Tween();
         this._warrior.add(tween);
         tween.to(this._warrior.get(Display),2,{
            "alpha":0,
            "onComplete":this.removeEntity,
            "onCompleteParams":[this._warrior]
         });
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
      
      private function setupFlames(start:Boolean = false) : void
      {
         var sound:Entity = null;
         var audio:Audio = null;
         var flames:Array = null;
         var i:int = 0;
         var entity:Entity = null;
         var clip:MovieClip = this._hitContainer["flame"];
         if(this.shellApi.checkEvent("started_games") || start)
         {
            clip.visible = true;
            sound = new Entity();
            this.addEntity(sound);
            audio = new Audio();
            audio.play("effects/torch_fire_01_L.mp3",true,["effects","position"]);
            sound.add(audio);
            sound.add(new Spatial(1463,1020));
            sound.add(new AudioRange(1000));
            this.addSystem(new FlameSystem(),114);
            flames = [clip["flame1"],clip["flame2"]];
            for(i = 0; i < flames.length; )
            {
               entity = new Entity();
               if(i == 0)
               {
                  entity.add(new Flame(flames[i],true));
               }
               else
               {
                  entity.add(new Flame(flames[i],false));
               }
               this.addEntity(entity);
               i++;
            }
         }
         else
         {
            clip.visible = false;
         }
      }
      
      private function setupCrowdFar() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var entity:Entity = this.getEntityById("backdrop2");
         var display:DisplayObjectContainer = entity.get(Display).displayObject;
         for(i = 1; i <= 4; )
         {
            clip = display["crowdFar" + i];
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            TimelineUtils.convertClip(clip,this);
            i++;
         }
      }
      
      private function setupCrowdNear() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var skin:int = 0;
         var integer:int = 0;
         var emotion:String = null;
         var spectator:Entity = null;
         var emotions:Array = ["cheer","ooh","angry","sad","clap"];
         for(i = 1; i <= 4; )
         {
            clip = this._hitContainer["crowd" + i];
            clip.gotoAndStop(1);
            skin = Utils.randInRange(1,3);
            integer = Utils.randInRange(0,emotions.length - 1);
            emotion = emotions[integer];
            clip["head"]["expression"].gotoAndStop(integer + 1);
            clip["body"]["shirt"].gotoAndStop(Utils.randInRange(1,5));
            clip["hair"].gotoAndStop(Utils.randInRange(1,5));
            clip["feet"].gotoAndStop(skin);
            clip["hand1"].gotoAndStop(skin);
            clip["hand2"].gotoAndStop(skin);
            clip["head"]["head"].gotoAndStop(skin);
            clip["head"]["expression"]["eyeLids"].gotoAndStop(skin);
            spectator = TimelineUtils.convertClip(clip,this);
            changeExpression(spectator,emotions,skin);
            i++;
         }
      }
      
      private function changeExpression(spectator:Entity, emotions:Array, skin:int) : void
      {
         var integer:int = Utils.randInRange(0,emotions.length - 1);
         var emotion:String = emotions[integer];
         var timeline:Timeline = spectator.get(Timeline);
         timeline.gotoAndPlay(emotion);
         var clip:MovieClip = TimelineClip(spectator.get(TimelineClip)).mc;
         clip["head"]["expression"].gotoAndStop(integer + 1);
         clip["head"]["expression"]["eyeLids"].gotoAndStop(skin);
         SceneUtil.addTimedEvent(this,new TimedEvent(Utils.randInRange(4,6),1,Command.create(changeExpression,spectator,emotions,skin)));
      }
      
      private function reachedChar1Target(entity:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,-1,waitForLanding));
      }
      
      private function waitForLanding() : void
      {
         CharUtils.setDirection(_master,true);
         this.moveMic();
         Dialog(_master.get(Dialog)).sayById("ceremony1");
      }
      
      private function cameraToMaster() : void
      {
         SceneUtil.setCameraTarget(this,_master);
         _master.get(Dialog).sayById("ceremony2");
      }
      
      private function reachedLineTarget(entity:Entity) : void
      {
         var npc:Entity = null;
         var i:uint = 0;
         var motion:CharacterMotionControl = null;
         SceneUtil.setCameraTarget(this,this.getEntityById("opponent2"));
         var wait:uint = 10;
         var numOpps:int = Poptropolis.NUM_OPPONENTS;
         for(i = 1; i <= numOpps; )
         {
            npc = this.getEntityById("opponent" + i);
            CharUtils.followPath(npc,new <Point>[new Point(1400 + 80 * wait / 10,npc.get(Spatial).y)],null,true);
            wait += 10;
            motion = npc.get(CharacterMotionControl);
            motion.baseAcceleration = Utils.randNumInRange(10,20);
            motion.maxVelocityX = Utils.randNumInRange(200,400);
            i++;
         }
         CharUtils.setDirection(player,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(5,-1,cameraToLineTarget3));
      }
      
      private function cameraToLineTarget3() : void
      {
         this.shellApi.camera.target = new Spatial(1489,1288);
         _master.get(Dialog).sayById("ceremony3");
      }
      
      private function shootArrow() : void
      {
         this.addSystem(new RotateToVelocitySystem());
         this.addSystem(new ThresholdSystem());
         AudioUtils.play(this,"effects/snap_band_01.mp3",1,false,["effects"]);
         var spatial:Spatial = this.arrow.get(Spatial);
         var display:Display = this.arrow.get(Display);
         var motion:Motion = this.arrow.get(Motion);
         this.arrow.add(new RotateToVelocity());
         spatial.x = oldArrow.x;
         spatial.y = oldArrow.y;
         spatial.scale = oldArrow.scale;
         spatial.rotation = 0;
         display.setContainer(this._hitContainer);
         _scorekeeper.remove(Audio);
         var audio:Audio = this.arrow.get(Audio);
         audio.play("effects/fire_01_L.mp3",true,["effects","position"]);
         motion.velocity.x = 170;
         motion.velocity.y = -1200;
         motion.acceleration.y = 600;
         CharUtils.eyesFollowTarget(_scorekeeper,this.arrow);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,addArrowThreshold));
         SceneUtil.setCameraTarget(this,this.arrow);
      }
      
      private function addArrowThreshold() : void
      {
         var threshold:Threshold = new Threshold("y",">=");
         threshold.threshold = 900;
         threshold.entered.addOnce(finishedFlame);
         this.arrow.add(threshold);
      }
      
      private function finishedFlame() : void
      {
         var i:uint = 0;
         CharUtils.setAnim(_scorekeeper,Stand);
         CharUtils.eyesFollowMouse(_scorekeeper);
         this.removeEntity(this.arrow);
         AudioUtils.play(this,"effects/arrow_02.mp3",1,false,["effects"]);
         this.setupFlames(true);
         var animations:Array = [Score,Proud,Celebrate];
         var numOpps:int = Poptropolis.NUM_OPPONENTS;
         for(i = 1; i <= numOpps; )
         {
            CharUtils.setAnim(super.getEntityById("opponent" + i),animations[Math.floor(Math.random() * animations.length)]);
            i++;
         }
         CharUtils.setAnim(player,Score);
         SceneUtil.setCameraTarget(this,_master);
         CharUtils.setDirection(_master,true);
         _master.get(Dialog).sayById("ceremony4");
      }
      
      private function reachedChar1StartTarget(entity:Entity) : void
      {
         CharUtils.setDirection(_master,true);
         _master.get(Dialog).sayById("ceremony5");
      }
      
      private function reachedChar1StartTargetFinale(entity:Entity) : void
      {
         Dialog(_master.get(Dialog)).sayById("finale4");
      }
      
      private function warriorVanished() : void
      {
         _warrior.get(Display).alpha = _warrior.get(Display).alpha - 0.15;
         if(_warrior.get(Display).alpha <= 0)
         {
            this.removeEntity(_warrior);
            CharUtils.setDirection(player,false);
            _master.get(Dialog).sayById("bonus_completed2");
         }
      }
      
      private function reachedChar10Target(entity:Entity) : void
      {
         this.removeSystemByClass(ScreenShakeSystem);
         this.shellApi.camera.target = this.player.get(Spatial);
         _warrior.get(Dialog).sayById("bonus4");
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog;
         var blocker:BonusQuestPopup;
         var numOpps:int;
         var i:uint;
         var interaction:SceneInteraction;
         var firstEvent:*;
         var scorekeeper:*;
         var popup:TribeRanksPopup;
         var action:SceneInteraction;
         var target:Spatial;
         var shake:ScreenShake;
         var control:CharacterMotionControl;
         if(event == "popup_game_over")
         {
            if(!this.shellApi.checkHasItem("medal_poptropolis"))
            {
               this.addChildGroup(new GameOverPopup(this.overlayContainer));
            }
         }
         else if(event == "popup_events")
         {
            this.addChildGroup(new EventPopup(this.overlayContainer));
         }
         else if(event == "popup_score")
         {
            if(_poptropolis.loaded)
            {
               this.displayRanksPopup();
            }
         }
         else if(event == "popup_blocker")
         {
            if(_isMember)
            {
               dialog = this._warrior.get(Dialog);
               dialog.complete.addOnce(this.loadWrestling);
            }
            else
            {
               this.shellApi.completeEvent("blocked_from_bonus");
               blocker = this.addChildGroup(new BonusQuestPopup(this.overlayContainer)) as BonusQuestPopup;
               blocker.id = "bounsQuestPopup";
               blocker.popupRemoved.addOnce(this.loadColiseum);
            }
         }
         else if(event == "ceremony1")
         {
            CharUtils.setDirection(_master,true);
            this.shellApi.camera.target = new Spatial(1463,951);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,-1,cameraToMaster));
         }
         else if(event == "ceremony2")
         {
            CharUtils.setDirection(_master,true);
            CharUtils.followPath(player,new <Point>[new Point(1400,1288)],reachedLineTarget,true);
            SceneUtil.setCameraTarget(this,_master);
         }
         else if(event == "ceremony3")
         {
            CharUtils.setDirection(_master,false);
            CharUtils.setDirection(_scorekeeper,true);
            SceneUtil.setCameraTarget(this,_scorekeeper);
            CharUtils.setAnim(_scorekeeper,FrontAimFire);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,shootArrow));
         }
         else if(event == "ceremony4")
         {
            this.moveMic(false);
            CharUtils.followPath(_master,new <Point>[new Point(863,1288)],reachedChar1StartTarget,true);
            SceneUtil.setCameraTarget(this,_master);
         }
         else if(event == "ceremony5")
         {
            firstEvent = function(player:Entity, master:Entity):void
            {
               Dialog(master.get(Dialog)).sayById("first");
            };
            scorekeeper = function(player:Entity, scorekeeper:Entity):void
            {
               Dialog(scorekeeper.get(Dialog)).sayById("scorekeeper");
            };
            CharUtils.removeCollisions(_master);
            this.shellApi.completeEvent("started_games");
            SceneUtil.setCameraTarget(this,player);
            SceneUtil.lockInput(this,false);
            numOpps = Poptropolis.NUM_OPPONENTS;
            for(i = 1; i <= numOpps; )
            {
               CharUtils.removeCollisions(this.getEntityById("opponent" + i));
               i = i + 1;
            }
            this.moveMic(false);
            MotionControl(this.player.get(MotionControl)).lockInput = false;
            interaction = _master.get(SceneInteraction);
            interaction.reached.removeAll();
            interaction.reached.add(firstEvent);
            interaction = _scorekeeper.get(SceneInteraction);
            interaction.reached.removeAll();
            interaction.reached.add(scorekeeper);
         }
         else if(event == "finale1")
         {
            SceneUtil.lockInput(this,false);
            if(_poptropolis.loaded)
            {
               popup = this.displayRanksPopup();
               popup.removed.addOnce(this.lockInput);
            }
            Dialog(_master.get(Dialog)).sayById("finale2");
         }
         else if(event == "finale3")
         {
            this.moveMic(false);
            CharUtils.followPath(_master,new <Point>[new Point(1050,810),new Point(1200,1190),new Point(863,1288)],reachedChar1StartTargetFinale,true);
            SceneUtil.setCameraTarget(this,_master);
         }
         else if(event == "finale4")
         {
            if(this._poptropolis.loaded)
            {
               if(this._poptropolis.getLeaders()[0].isNpc())
               {
                  CharUtils.setAnim(this.getEntityById("opponent" + 1),Proud);
               }
               else
               {
                  CharUtils.setAnim(this.player,Proud);
                  if(!this.shellApi.checkHasItem("medal_poptropolis"))
                  {
                     this.shellApi.getItem("medal_poptropolis",null,true,medallionReceived);
                  }
                  else
                  {
                     medallionReceived();
                  }
               }
            }
         }
         else if(event == "finale5")
         {
            action = this._master.get(SceneInteraction);
            action.reached.removeAll();
            action.reached.add(sayAllEvents);
            if(this.shellApi.checkHasItem("medal_poptropolis"))
            {
               Dialog(this.player.get(Dialog)).sayById("bonus_started1");
               this.addSystem(new ScreenShakeSystem());
               target = new Spatial();
               this.shellApi.camera.target = target;
               shake = new ScreenShake(target);
               shake.pauseTime = 100;
               this.player.add(shake);
            }
            else
            {
               SceneUtil.setCameraTarget(this,player);
               SceneUtil.lockInput(this,false);
               this.addChildGroup(new GameOverPopup(this.overlayContainer));
            }
         }
         else if(event == "bonus3")
         {
            SceneUtil.setCameraTarget(this,_warrior);
            CharUtils.followPath(_warrior,new <Point>[new Point(733,1288)],reachedChar10Target,true);
            control = _warrior.get(CharacterMotionControl);
            control.maxVelocityX = 200;
         }
         else if(event == "bonus4")
         {
            SceneUtil.setCameraTarget(this,player);
            CharUtils.followPath(this.player,new <Point>[new Point(1295,1160),new Point(1065,1288)]);
         }
         else if(event == "bonus5")
         {
            SceneUtil.setCameraTarget(this,_warrior);
         }
         else if(event == "bonus_started")
         {
            SceneUtil.setCameraTarget(this,player);
            SceneUtil.lockInput(this,false);
            CharUtils.lockControls(this.player);
         }
         else if(event == "coward")
         {
            CharUtils.lockControls(this.player,false,false);
         }
      }
      
      private function medallionReceived() : void
      {
         shellApi.completedIsland("",showEndingPopup);
      }
      
      private function showEndingPopup(... args) : void
      {
         SceneUtil.lockInput(this,false);
         var islandEndingPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndingPopup.hasBonusQuestButton = true;
         islandEndingPopup.removed.addOnce(lockInput);
         this.addChildGroup(islandEndingPopup);
      }
      
      private function lockInput(group:Group) : void
      {
         SceneUtil.lockInput(this);
      }
      
      public function sayAllEvents(player:Entity, master:Entity) : void
      {
         Dialog(this._master.get(Dialog)).sayById("all_events_completed");
      }
      
      private function moveMic(up:Boolean = true) : void
      {
         var timeline:Timeline;
         var stopPoint:*;
         if(up)
         {
            stopPoint = function(timeline:Timeline):void
            {
               timeline.stop();
            };
            CharUtils.setAnim(_master,PointItem);
            timeline = _master.get(Timeline);
            timeline.handleLabel("pointing",Command.create(stopPoint,timeline));
         }
         else
         {
            CharUtils.setAnim(_master,Stand);
            CharUtils.stateDrivenOn(_master);
         }
      }
      
      private function loadWrestling(data:DialogData = null) : void
      {
         this.shellApi.loadScene(Wrestling);
      }
      
      private function loadColiseum(popup:Popup = null) : void
      {
         this.shellApi.loadScene(Coliseum);
      }
   }
}

