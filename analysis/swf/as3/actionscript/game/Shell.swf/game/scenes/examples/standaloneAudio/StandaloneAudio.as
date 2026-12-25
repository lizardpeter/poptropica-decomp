package game.scenes.examples.standaloneAudio
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.AudioSequence;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.managers.SoundManager;
   import engine.systems.RenderSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.sound.SoundData;
   import game.scene.template.AudioGroup;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   
   public class StandaloneAudio extends Scene
   {
      
      private var _previousTrack:int = 0;
      
      private var _screen:MovieClip;
      
      private var _soundEntity:Entity;
      
      [Inject]
      public var _soundManager:SoundManager;
      
      public function StandaloneAudio()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/standaloneAudio/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["background.swf","sounds.xml"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         _screen = super.groupContainer.addChild(super.getAsset("background.swf",true)) as MovieClip;
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new InteractionSystem(),2);
         setupAudio();
         setupButtons();
         super.loaded();
      }
      
      private function setupAudio() : void
      {
         var audioGroup:AudioGroup = new AudioGroup();
         audioGroup.setupGroup(this,super.getData("sounds.xml"));
         _soundManager.cache("music/Sneaky_Suspense.mp3");
         _soundManager.cache("music/poseidon_realm.mp3");
         setupSoundEntity();
         audioGroup.addAudioToAllEntities();
         makeEntityFollowInput(_soundEntity);
      }
      
      private function toggleAudioSequence(button:Entity) : void
      {
         var audioSequence:AudioSequence = _soundEntity.get(AudioSequence);
         if(audioSequence == null)
         {
            audioSequence = new AudioSequence();
            audioSequence.loop = false;
            audioSequence.sequence.push("effects/bear_growl_01.mp3");
            audioSequence.sequence.push("effects/being_swallowed.mp3");
            audioSequence.sequence.push("effects/bells_01.mp3");
            audioSequence.sequence.push(new SoundData("effects/buzzer_02.mp3",["position"]));
            audioSequence.sequence.push(new SoundData("effects/buzzer_02.mp3",["position"]));
            audioSequence.sequence.push(new SoundData("effects/buzzer_02.mp3",["position"]));
            audioSequence.playbackComplete.add(sfxSequenceComplete);
            _soundEntity.add(audioSequence);
         }
         audioSequence.play = !audioSequence.play;
         if(audioSequence.play)
         {
            _screen.sfxSequenceLight.gotoAndStop("on");
         }
         else
         {
            _screen.sfxSequenceLight.gotoAndStop("off");
         }
      }
      
      private function setupSoundEntity() : void
      {
         _soundEntity = new Entity();
         _soundEntity.add(new Audio());
         _soundEntity.add(new Id("soundEntity"));
         super.addEntity(_soundEntity);
      }
      
      private function playEntitySound(button:Entity) : void
      {
         var audio:Audio = _soundEntity.get(Audio);
         audio.play("effects/camera_01.mp3");
      }
      
      private function playEntitySoundData(button:Entity) : void
      {
         var audio:Audio = _soundEntity.get(Audio);
         var soundData:SoundData = new SoundData();
         soundData.asset = "effects/cat_meow_01.mp3";
         audio.playFromSoundData(soundData);
      }
      
      private function playEntitySoundAction(button:Entity) : void
      {
         var audio:Audio = _soundEntity.get(Audio);
         audio.playCurrentAction("myAction");
      }
      
      private function playGlobalSound(button:Entity) : void
      {
         AudioUtils.play(this,"effects/cannon_shot_01.mp3");
      }
      
      private function switchMusic(button:Entity, track:int) : void
      {
         var audio:Audio = null;
         if(track != _previousTrack)
         {
            super.shellApi.triggerEvent("playTrack" + track);
            _screen["track" + track + "Light"].gotoAndStop("on");
            if(_previousTrack != 0)
            {
               _screen["track" + _previousTrack + "Light"].gotoAndStop("off");
            }
            _previousTrack = track;
         }
         else
         {
            audio = AudioUtils.getAudio(this,"sceneSound");
            audio.stopAll("music");
            _screen["track" + _previousTrack + "Light"].gotoAndStop("off");
            _previousTrack = 0;
         }
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",16,14017023);
         ButtonCreator.createButtonEntity(_screen.track1Button,this,Command.create(switchMusic,1));
         ButtonCreator.addLabel(_screen.track1Button,"Play Track 1",labelFormat,"centered");
         _screen.track1Light.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.track2Button,this,Command.create(switchMusic,2));
         ButtonCreator.addLabel(_screen.track2Button,"Play Track 2",labelFormat,"centered");
         _screen.track2Light.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.track3Button,this,Command.create(switchMusic,3));
         ButtonCreator.addLabel(_screen.track3Button,"Play Track 3",labelFormat,"centered");
         _screen.track3Light.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.track4Button,this,Command.create(switchMusic,4));
         ButtonCreator.addLabel(_screen.track4Button,"Play Track 4",labelFormat,"centered");
         _screen.track4Light.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.track5Button,this,Command.create(switchMusic,5));
         ButtonCreator.addLabel(_screen.track5Button,"Play Track 5",labelFormat,"centered");
         _screen.track5Light.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.sfxSequenceButton,this,toggleAudioSequence);
         ButtonCreator.addLabel(_screen.sfxSequenceButton,"Play SFX Sequence",labelFormat,"centered");
         _screen.sfxSequenceLight.gotoAndStop("off");
         ButtonCreator.createButtonEntity(_screen.playEntitySoundButton,this,playEntitySound);
         ButtonCreator.addLabel(_screen.playEntitySoundButton,"Play Entity Sound",labelFormat,"centered");
         ButtonCreator.createButtonEntity(_screen.playEntitySoundDataButton,this,playEntitySoundData);
         ButtonCreator.addLabel(_screen.playEntitySoundDataButton,"Play Entity SoundData",labelFormat,"centered");
         ButtonCreator.createButtonEntity(_screen.playEntityActionButton,this,playEntitySoundAction);
         ButtonCreator.addLabel(_screen.playEntityActionButton,"Play Entity Sound Action",labelFormat,"centered");
         ButtonCreator.createButtonEntity(_screen.playGlobalSoundButton,this,playGlobalSound);
         ButtonCreator.addLabel(_screen.playGlobalSoundButton,"Play Global Sound",labelFormat,"centered");
      }
      
      private function makeEntityFollowInput(entity:Entity) : void
      {
         _soundEntity.add(new AudioRange(400,0.1,1,Quad.easeIn));
         _soundEntity.add(new Spatial(480,320));
         _soundEntity.add(new Display(_screen.soundTarget));
         EntityUtils.followTarget(entity,super.shellApi.inputEntity,0.02,null,true);
         super.addSystem(new FollowTargetSystem(),10);
      }
      
      private function sfxSequenceComplete() : void
      {
         _screen.sfxSequenceLight.gotoAndStop("off");
         var audioSequence:AudioSequence = _soundEntity.get(AudioSequence);
         audioSequence._index = 0;
      }
   }
}

