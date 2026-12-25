package game.scenes.survival3.intro
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Spatial;
   import engine.systems.PositionalAudioSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Walk;
   import game.scene.template.CutScene;
   import game.scenes.survival3.radioTower.RadioTower;
   import game.util.CharUtils;
   import game.util.ColorUtil;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class Intro extends CutScene
   {
      
      private const INTRO_MUSIC:String = "Survival_3_Intro_Cutscene.mp3";
      
      private const FOREST_AMBIANCE:String = "forest_ambiance_01_loop.mp3";
      
      private const WINTER_WINDS:String = "winter_wind_01_loop.mp3";
      
      private const WATER_SOUND:String = "water_flow_02_loop.mp3";
      
      private const BIRD_SOUNDS:String = "geese_ambiance_01.mp3";
      
      private var _volume:Number = 1;
      
      public function Intro()
      {
         super();
         configData("scenes/survival3/intro/","played_intro");
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         SceneUtil.removeIslandParts(this);
         super.init(container);
      }
      
      override public function load() : void
      {
         if(shellApi.checkEvent(completeEvent))
         {
            shellApi.loadScene(RadioTower);
            return;
         }
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setUpWater();
         sceneAudio.play("ambient/" + "winter_wind_01_loop.mp3",true,null,1);
      }
      
      private function setUpWater() : void
      {
         addSystem(new PositionalAudioSystem());
         var clip:MovieClip = new MovieClip();
         clip.x = 1075;
         clip.y = 750;
         var waterAudio:Entity = EntityUtils.createSpatialEntity(this,clip,screen);
         var range:AudioRange = new AudioRange(1000,0,1,Quad.easeIn);
         waterAudio.add(new Audio()).add(range);
         Audio(waterAudio.get(Audio)).play("effects/" + "water_flow_02_loop.mp3",true,"position");
         TweenUtils.entityTo(waterAudio,Spatial,7,{
            "x":-75,
            "y":300,
            "ease":Linear.easeNone
         });
         audioGroup.addAudioToEntity(waterAudio,"waterFlow");
      }
      
      override public function setUpCharacters() : void
      {
         setEntityContainer(player,screen.player.player);
         ColorUtil.colorize(EntityUtils.getDisplayObject(player),3038602);
         CharUtils.setAnim(player,Walk);
         start();
      }
      
      override public function onLabelReached(label:String) : void
      {
         var head:Entity = null;
         var hair:Entity = null;
         if(label.indexOf("run") != -1)
         {
            CharUtils.setAnim(player,Walk);
         }
         if(label.indexOf("stand") != -1)
         {
            CharUtils.setAnim(player,Stand);
         }
         if(label.indexOf("lookUp") != -1)
         {
            head = CharUtils.getJoint(player,"head");
            TweenUtils.entityTo(head,Spatial,1,{"rotation":20});
            hair = CharUtils.getJoint(player,"hair");
            if(hair != null)
            {
               TweenUtils.entityTo(hair,Spatial,1,{"rotation":20});
            }
            sceneAudio.setVolume(_volume = _volume + 5);
         }
         if(label.indexOf("geese") != -1)
         {
            sceneAudio.setVolume(_volume = _volume + 5);
            shellApi.triggerEvent(label);
         }
      }
      
      override public function end() : void
      {
         super.end();
         shellApi.loadScene(RadioTower);
      }
   }
}

