package game.scenes.hub.arcade
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.CurrentHit;
   import game.components.hit.Zone;
   import game.components.smartFox.SFScenePlayer;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Disco;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SFSceneGroup;
   import game.scenes.hub.arcade.particles.BallParticles;
   import game.scenes.hub.arcade.systems.BallBounceSystem;
   import game.scenes.hub.balloons.Balloons;
   import game.scenes.hub.skydive.Skydive;
   import game.scenes.hub.starLink.StarLink;
   import game.scenes.hub.town.Town;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Arcade extends PlatformerGameScene
   {
      
      private var _starLink:Entity;
      
      private var _starLinkVid:Entity;
      
      private var _skyDive:Entity;
      
      private var _skyDiveVid:Entity;
      
      private var _balloons:Entity;
      
      private var _testNPC:Entity;
      
      private var _ballParticles1:BallParticles;
      
      private var _ballParticles2:BallParticles;
      
      private var _ballParticles3:BallParticles;
      
      private var _ballParticles4:BallParticles;
      
      private var _ballParticleEmitter1:Entity;
      
      private var _ballParticleEmitter2:Entity;
      
      private var _ballParticleEmitter3:Entity;
      
      private var _ballParticleEmitter4:Entity;
      
      private var _turbineA:Entity;
      
      private var _turbineB:Entity;
      
      private var _danceTiles:Entity;
      
      private var _danceScreen:Entity;
      
      private var _danceArrows:Entity;
      
      private var _danceBot:Entity;
      
      private var _lights1:Entity;
      
      private var _lights2:Entity;
      
      private var _lights3:Entity;
      
      private var _lights4:Entity;
      
      private var _lights5:Entity;
      
      private var _fan1:Entity;
      
      private var _fan2:Entity;
      
      private var _spotlight1:Entity;
      
      private var _spotlight2:Entity;
      
      private var _holdConnection:Boolean;
      
      private var _balloonsVid:Entity;
      
      public function Arcade()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/arcade/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         setupMachines();
         setupAnimations();
         setupSounds();
         setupZones();
         if(PerformanceUtils.qualityLevel >= 40)
         {
            setupBallParticles();
            this.addSystem(new BallBounceSystem(this));
         }
         shellApi.smartFoxManager.disconnected.addOnce(onDisconnect);
         shellApi.sceneManager.enableMultiplayer(false,true,false);
         shellApi.track("ArcadeEntered");
         super.loaded();
      }
      
      override public function destroy() : void
      {
         shellApi.smartFoxManager.leaveRoom();
         shellApi.smartFoxManager.disconnected.remove(onDisconnect);
         shellApi.smartFoxManager.loginError.removeAll();
         shellApi.smartFoxManager.loggedIn.removeAll();
         if(!_holdConnection)
         {
            shellApi.smartFox.disconnect();
         }
         super.destroy();
      }
      
      private function setupZones() : void
      {
         var entity:Entity = super.getEntityById("zoneDance");
         var zone:Zone = entity.get(Zone);
         zone.pointHit = true;
         zone.entered.add(handleDanceZone);
      }
      
      private function handleDanceZone(zoneId:String, characterId:String) : void
      {
         var entity:Entity = this.getEntityById(characterId);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(startDance,entity)));
      }
      
      private function startDance($entity:Entity) : void
      {
         var sfPlayer:SFScenePlayer = null;
         var sfSceneGroup:SFSceneGroup = null;
         var currentHit:CurrentHit = $entity.get(CurrentHit);
         var plat:Entity = this.getEntityById("danceFloor");
         if(currentHit && plat)
         {
            if($entity == this.shellApi.player)
            {
               sfSceneGroup = this.getGroupById("sfsSceneGroup") as SFSceneGroup;
               sfPlayer = sfSceneGroup.mySFPlayer.get(SFScenePlayer);
            }
            else
            {
               sfPlayer = $entity.get(SFScenePlayer);
            }
            if(currentHit.hit == plat && !sfPlayer.do_not_disturb)
            {
               CharUtils.setAnim($entity,Disco,false,0,0,false,true);
            }
         }
      }
      
      private function setupMachines() : void
      {
         _starLink = ButtonCreator.createButtonEntity(_hitContainer["starLink"],this,gotoMachine,null,null);
         ToolTipCreator.addToEntity(_starLink,"exit3D","PLAY",new Point(0,-80));
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(_hitContainer["starLink"],PerformanceUtils.defaultBitmapQuality + 0.1);
            _starLinkVid = BitmapTimelineCreator.createBitmapTimeline(_hitContainer["starLink"]["vidScreen"],true,true,null,PerformanceUtils.defaultBitmapQuality + 0.1);
            this.addEntity(_starLinkVid);
            Timeline(_starLinkVid.get(Timeline)).play();
         }
         else
         {
            _starLinkVid = TimelineUtils.convertClip(_hitContainer["starLink"]["vidScreen"],this);
         }
         _starLinkVid.add(new Sleep());
         _skyDive = ButtonCreator.createButtonEntity(_hitContainer["skydive"],this,gotoMachine,null,null);
         ToolTipCreator.addToEntity(_skyDive,"exit3D","PLAY",new Point(0,-80));
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(_hitContainer["skydive"],PerformanceUtils.defaultBitmapQuality + 0.1);
            _skyDiveVid = BitmapTimelineCreator.createBitmapTimeline(_hitContainer["skydive"]["vidScreen"],true,true,null,PerformanceUtils.defaultBitmapQuality + 0.1);
            this.addEntity(_skyDiveVid);
            Timeline(_skyDiveVid.get(Timeline)).play();
         }
         else
         {
            _skyDiveVid = TimelineUtils.convertClip(_hitContainer["skydive"]["vidScreen"],this);
         }
         _skyDiveVid.add(new Sleep());
         _balloons = ButtonCreator.createButtonEntity(_hitContainer["balloons"],this,gotoMachine,null,null);
         ToolTipCreator.addToEntity(_balloons,"exit3D","PLAY",new Point(0,-80));
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(_hitContainer["balloons"],PerformanceUtils.defaultBitmapQuality + 0.1);
            _balloonsVid = BitmapTimelineCreator.createBitmapTimeline(_hitContainer["balloons"]["vidScreen"],true,true,null,PerformanceUtils.defaultBitmapQuality + 0.1);
            this.addEntity(_balloonsVid);
            Timeline(_balloonsVid.get(Timeline)).play();
         }
         else
         {
            _balloonsVid = TimelineUtils.convertClip(_hitContainer["balloons"]["vidScreen"],this);
         }
         _balloonsVid.add(new Sleep());
      }
      
      private function setupSounds() : void
      {
         var entity:Entity = new Entity();
         var audio:Audio = new Audio();
         audio.play("music/music_ingame_theme_01_L.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(Spatial(_starLink.get(Spatial)));
         entity.add(new AudioRange(520,0.01,1.5,Quad.easeIn));
         entity.add(new Id("soundSource"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("music/music_stats_screen_01_L.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(Spatial(_balloons.get(Spatial)));
         entity.add(new AudioRange(480,0.01,1.3,Quad.easeIn));
         entity.add(new Id("soundSource4"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("music/MFB_Classroom_Game_filtered.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(Spatial(_danceScreen.get(Spatial)));
         entity.add(new AudioRange(440,0.01,1));
         entity.add(new Id("soundSource2"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("ambient/AMB_airDuctFans.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(Spatial(_turbineA.get(Spatial)));
         entity.add(new AudioRange(440,0.01,8));
         entity.add(new Id("soundSource3"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("ambient/AMB_airDuctFans.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(Spatial(_turbineB.get(Spatial)));
         entity.add(new AudioRange(440,0.01,8));
         entity.add(new Id("soundSource4"));
         super.addEntity(entity);
      }
      
      private function setupAnimations() : void
      {
         _turbineA = EntityUtils.createSpatialEntity(this,_hitContainer["turbineA"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["turbineA"],this,_turbineA);
         BitmapTimelineCreator.convertToBitmapTimeline(_turbineA,_hitContainer["turbineA"]);
         _turbineA.add(new Sleep());
         _turbineB = EntityUtils.createSpatialEntity(this,_hitContainer["turbineB"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["turbineB"],this,_turbineB);
         BitmapTimelineCreator.convertToBitmapTimeline(_turbineB,_hitContainer["turbineB"]);
         _turbineB.add(new Sleep());
         _fan1 = EntityUtils.createSpatialEntity(this,_hitContainer["fan1"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["fan1"],this,_fan1);
         _fan1.add(new Sleep());
         _fan2 = EntityUtils.createSpatialEntity(this,_hitContainer["fan2"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["fan2"],this,_fan2);
         _fan2.add(new Sleep());
         _danceTiles = EntityUtils.createSpatialEntity(this,BitmapUtils.createBitmapSprite(_hitContainer["danceTiles"],PerformanceUtils.defaultBitmapQuality),_hitContainer);
         TimelineUtils.convertClip(_hitContainer["danceTiles"],this,_danceTiles);
         _danceTiles.add(new Sleep());
         _danceScreen = EntityUtils.createSpatialEntity(this,_hitContainer["danceAni"],_hitContainer);
         _danceArrows = TimelineUtils.convertClip(_hitContainer["danceAni"]["danceArrows"],this);
         _danceArrows.add(new Sleep());
         _danceBot = BitmapTimelineCreator.createBitmapTimeline(_hitContainer["danceAni"]["bot"]);
         _danceBot.add(new Sleep());
         _lights1 = EntityUtils.createSpatialEntity(this,_hitContainer["lights1"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["lights1"],this,_lights1);
         _lights1.add(new Sleep());
         _lights2 = EntityUtils.createSpatialEntity(this,_hitContainer["lights2"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["lights2"],this,_lights2);
         _lights2.add(new Sleep());
         _lights3 = EntityUtils.createSpatialEntity(this,_hitContainer["lights3"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["lights3"],this,_lights3);
         _lights3.add(new Sleep());
         _lights4 = EntityUtils.createSpatialEntity(this,_hitContainer["lights4"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["lights4"],this,_lights4);
         _lights4.add(new Sleep());
         _lights5 = EntityUtils.createSpatialEntity(this,_hitContainer["lights5"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["lights5"],this,_lights5);
         _lights5.add(new Sleep());
         _spotlight1 = EntityUtils.createSpatialEntity(this,_hitContainer["spotlight1"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["spotlight1"],this,_spotlight1);
         _spotlight1.add(new Sleep());
         _spotlight2 = EntityUtils.createSpatialEntity(this,_hitContainer["spotlight2"],_hitContainer);
         TimelineUtils.convertClip(_hitContainer["spotlight2"],this,_spotlight2);
         _spotlight2.add(new Sleep());
         if(PerformanceUtils.qualityLevel < 40)
         {
            Timeline(_lights1.get(Timeline)).stop();
            Timeline(_lights2.get(Timeline)).stop();
            Timeline(_lights3.get(Timeline)).stop();
            Timeline(_lights4.get(Timeline)).stop();
            Timeline(_lights5.get(Timeline)).stop();
            Timeline(_danceTiles.get(Timeline)).stop();
            Timeline(_fan1.get(Timeline)).stop();
            Timeline(_fan2.get(Timeline)).stop();
            Timeline(_spotlight1.get(Timeline)).stop();
            Timeline(_spotlight2.get(Timeline)).stop();
            _lights1.remove(Sleep);
            _lights2.remove(Sleep);
            _lights3.remove(Sleep);
            _lights4.remove(Sleep);
            _lights5.remove(Sleep);
            _danceTiles.remove(Sleep);
            _fan1.remove(Sleep);
            _fan2.remove(Sleep);
            _spotlight1.remove(Sleep);
            _spotlight2.remove(Sleep);
         }
         if(PerformanceUtils.qualityLevel < 20)
         {
            Timeline(_danceArrows.get(Timeline)).stop();
            _danceArrows.remove(Sleep);
            Timeline(_starLinkVid.get(Timeline)).gotoAndStop(193);
            _starLinkVid.remove(Sleep);
            BitmapUtils.convertContainer(_hitContainer["starLink"]);
            Timeline(_skyDiveVid.get(Timeline)).gotoAndStop(210);
            _skyDiveVid.remove(Sleep);
            BitmapUtils.convertContainer(_hitContainer["skydive"]);
            Timeline(_balloonsVid.get(Timeline)).gotoAndStop(145);
            _balloonsVid.remove(Sleep);
            BitmapUtils.convertContainer(_hitContainer["balloons"]);
         }
      }
      
      private function setupBallParticles() : void
      {
         _ballParticles1 = new BallParticles();
         _ballParticles1.init(this,_hitContainer["ball_red"],_hitContainer["ball_blue"],_hitContainer["ball_yellow"],120);
         _ballParticles2 = new BallParticles();
         _ballParticles2.init(this,_hitContainer["ball_red"],_hitContainer["ball_blue"],_hitContainer["ball_yellow"],120);
         _ballParticles3 = new BallParticles();
         _ballParticles3.init(this,_hitContainer["ball_red"],_hitContainer["ball_blue"],_hitContainer["ball_yellow"]);
         _ballParticles4 = new BallParticles();
         _ballParticles4.init(this,_hitContainer["ball_red"],_hitContainer["ball_blue"],_hitContainer["ball_yellow"]);
         _ballParticleEmitter1 = EmitterCreator.create(this,_hitContainer,_ballParticles1,0,-20,null,null,new Spatial(1000,840));
         _ballParticleEmitter2 = EmitterCreator.create(this,_hitContainer,_ballParticles2,0,-20,null,null,new Spatial(1000,565));
         _ballParticleEmitter3 = EmitterCreator.create(this,_hitContainer,_ballParticles3,0,-20,null,null,new Spatial(825,300));
         _ballParticleEmitter4 = EmitterCreator.create(this,_hitContainer,_ballParticles4,0,-20,null,null,new Spatial(1180,300));
      }
      
      public function burstBalls($platId:String) : void
      {
         if(PerformanceUtils.qualityLevel >= 40)
         {
            switch($platId)
            {
               case "bounce1":
                  _ballParticles1.burst();
                  break;
               case "bounce2":
                  _ballParticles2.burst();
                  break;
               case "bounce3":
                  _ballParticles3.burst();
                  break;
               case "bounce4":
                  _ballParticles4.burst();
            }
         }
      }
      
      private function gotoMachine($entity:Entity) : void
      {
         var spatial:Spatial = null;
         switch($entity)
         {
            case _starLink:
               spatial = $entity.get(Spatial);
               CharUtils.followPath(player,new <Point>[new Point(spatial.x,spatial.y)],Command.create(playGame,"starLink"),false,false,new Point(100,100),true);
               break;
            case _skyDive:
               spatial = $entity.get(Spatial);
               CharUtils.followPath(player,new <Point>[new Point(spatial.x,spatial.y)],Command.create(playGame,"skydive"),false,false,new Point(100,100),true);
               break;
            case _balloons:
               spatial = $entity.get(Spatial);
               CharUtils.followPath(player,new <Point>[new Point(spatial.x,spatial.y)],Command.create(playGame,"balloons"),false,false,new Point(100,100),true);
               break;
            default:
               Dialog(player.get(Dialog)).say("Looks like that is out of order.");
         }
      }
      
      private function playGame($entity:Entity, $gameId:String) : void
      {
         var dialogBox:ConfirmationDialogBox = null;
         switch($gameId)
         {
            case "starLink":
               dialogBox = this.addChildGroup(new ConfirmationDialogBox(2,"Leave the arcade and play Star Link?",Command.create(connectToGame,StarLink))) as ConfirmationDialogBox;
               break;
            case "skydive":
               dialogBox = this.addChildGroup(new ConfirmationDialogBox(2,"Leave the arcade and play Sky Dive?",Command.create(connectToGame,Skydive))) as ConfirmationDialogBox;
               break;
            case "balloons":
               dialogBox = this.addChildGroup(new ConfirmationDialogBox(2,"Leave the arcade and play Balloons?",Command.create(connectToGame,Balloons))) as ConfirmationDialogBox;
         }
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = false;
         dialogBox.init(this.overlayContainer);
      }
      
      private function connectToGame($gameSceneClass:Class, $attemptAfterLogin:Boolean = false) : void
      {
         SceneUtil.lockInput(this);
         if(shellApi.smartFox.isConnected && shellApi.smartFox.currentZone == AppConfig.multiplayerZone)
         {
            _holdConnection = true;
            shellApi.loadScene($gameSceneClass);
         }
         else if(!$attemptAfterLogin)
         {
            shellApi.smartFoxManager.loggedIn.addOnce(Command.create(connectToGame,$gameSceneClass,true));
            shellApi.smartFoxManager.loginError.addOnce(Command.create(cancelGame,$gameSceneClass));
            shellApi.smartFoxManager.connect();
         }
         else
         {
            cancelGame();
         }
      }
      
      private function cancelGame($SFSEvent:SFSEvent = null, $gameSceneClass:Class = null) : void
      {
         shellApi.smartFoxManager.loggedIn.remove(Command.create(connectToGame,$gameSceneClass,true));
         shellApi.smartFoxManager.loginError.remove(Command.create(cancelGame,$gameSceneClass));
         SceneUtil.lockInput(this,false);
      }
      
      public function inviteToGame($targetPlayer:Entity, $param:String) : void
      {
      }
      
      public function confirmInvite($targetPlayer:Entity, $param:String) : void
      {
      }
      
      private function onDisconnect() : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,"Disconnected from server!",leaveArcade)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
      
      private function leaveArcade() : void
      {
         shellApi.loadScene(Town,4720,880);
      }
      
      public function stopSend() : void
      {
         shellApi.smartFox.send(new ExtensionRequest("DEV",null,shellApi.smartFox.lastJoinedRoom));
      }
      
      public function disconnect() : void
      {
         shellApi.smartFoxManager.disconnect();
      }
   }
}

