package game.scenes.examples.audioExample
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.data.AudioWrapper;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.util.AudioUtils;
   import game.util.TimelineUtils;
   
   public class AudioExample extends PlatformerGameScene
   {
      
      private var _currentMusicType:String;
      
      public function AudioExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/audioExample/";
         super.showHits = true;
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupButtons();
         var npc:Entity = super.getEntityById("npc");
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(npc);
         Interaction(npc.get(Interaction)).click.add(npcClicked);
         createPositionalSoundSource();
      }
      
      private function doEventSound(... args) : void
      {
         super.shellApi.triggerEvent("bigPow");
      }
      
      private function doGlobalSound(... args) : void
      {
         AudioUtils.play(this,"effects/bathroom_toilet_flush_01.mp3");
      }
      
      private function createPositionalSoundSource() : void
      {
         var entity:Entity = new Entity();
         var audio:Audio = new Audio();
         audio.play("ambient/bubbling.mp3",true,"position");
         entity.add(new Display(super.hitContainer["soundSource"]));
         entity.add(audio);
         entity.add(new Spatial());
         entity.add(new AudioRange(1000,0.01,1,Quad.easeIn));
         entity.add(new Id("soundSource"));
         TimelineUtils.convertClip(super.hitContainer["soundSource"],this,entity);
         super.addEntity(entity);
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(entity);
      }
      
      private function npcClicked(entity:Entity) : void
      {
         var audioComponent:Audio = entity.get(Audio);
         var wrapper:AudioWrapper = audioComponent.playCurrentAction("effects");
         wrapper.complete.addOnce(handleEffectComplete);
      }
      
      private function handleEffectComplete() : void
      {
         trace("effect complete!");
      }
      
      private function switchMusic(button:Entity, type:String) : void
      {
         var url:String = null;
         var audio:Audio = AudioUtils.getAudio(this,"sceneSound");
         audio.fadeAll(0,NaN,1,"music");
         if(type == _currentMusicType)
         {
            MovieClip(super._hitContainer).happyMusicLight.gotoAndStop("off");
            MovieClip(super._hitContainer).sadMusicLight.gotoAndStop("off");
            _currentMusicType = null;
            return;
         }
         _currentMusicType = type;
         if(type == "sad")
         {
            url = "vh_video_romantic_loop.mp3";
            MovieClip(super._hitContainer).happyMusicLight.gotoAndStop("off");
            MovieClip(super._hitContainer).sadMusicLight.gotoAndStop("on");
         }
         else if(type == "happy")
         {
            url = "PoptropicaTheme.mp3";
            MovieClip(super._hitContainer).happyMusicLight.gotoAndStop("on");
            MovieClip(super._hitContainer).sadMusicLight.gotoAndStop("off");
         }
         AudioUtils.play(this,"music/" + url,1,true,null,"sceneSound");
      }
      
      private function playAlarm(button:Entity) : void
      {
         var entity:Entity = super.getEntityById("soundSource");
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("effects");
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",12,14017023);
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).eventSoundButton,this,doEventSound);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).eventSoundButton,"Trigger Event Sound",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).sadMusicButton,this,Command.create(switchMusic,"sad"));
         ButtonCreator.addLabel(MovieClip(super._hitContainer).sadMusicButton,"Sad Music",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).happyMusicButton,this,Command.create(switchMusic,"happy"));
         ButtonCreator.addLabel(MovieClip(super._hitContainer).happyMusicButton,"Happy Music",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).globalSoundButton,this,doGlobalSound);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).globalSoundButton,"Play Global Sound",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).playAlarmButton,this,playAlarm);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).playAlarmButton,"Play Positional Alarm",labelFormat,"centered");
      }
   }
}

