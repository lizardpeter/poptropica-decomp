package game.scenes.mocktropica.university
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.particles.emitter.Rain;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.shared.*;
   import game.util.CharUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.common.counters.Steady;
   
   public class University extends MocktropicaScene
   {
      
      private var _events:MocktropicaEvents;
      
      private var radioSoundEntity:Entity;
      
      private var radioAudio:Audio;
      
      private var _timeControlSystem:ClockTimeSystem;
      
      private var _adManager:Entity;
      
      private var _adGroup:AdvertisementGroup;
      
      public function University()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/university/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var rain:Rain = null;
         var num:Number = NaN;
         var fireEmitter:Fire = null;
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         var entity:Entity = new Entity();
         entity.add(new Display(MovieClip(super._hitContainer).hourHand));
         entity.add(new Spatial());
         super.addEntity(entity);
         _adManager = super.getEntityById("adManager");
         var entitym:Entity = new Entity();
         entitym.add(new Display(MovieClip(super._hitContainer).minuteHand));
         entitym.add(new Spatial());
         super.addEntity(entitym);
         _timeControlSystem = new ClockTimeSystem();
         _timeControlSystem.init(entity,entitym);
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).horn_btn,this,handleHornButtonClicked,null,null,"click");
         super.addSystem(_timeControlSystem,2);
         _adGroup = super.addChildGroup(new AdvertisementGroup(this,super._hitContainer)) as AdvertisementGroup;
         radioSoundEntity = new Entity();
         radioAudio = new Audio();
         radioAudio.play("music/Short_Funky_Drum_Loop.mp3",true,["position","effects"]);
         radioSoundEntity.add(radioAudio);
         radioSoundEntity.add(new Spatial(850,1100));
         radioSoundEntity.add(new AudioRange(800,0,1,Quad.easeIn));
         radioSoundEntity.add(new Id("soundSource"));
         super.addEntity(radioSoundEntity);
         var glitch:Entity = TimelineUtils.convertClip(MovieClip(super._hitContainer).statue_mc,this);
         var timeline:Timeline = glitch.get(Timeline);
         if(super.shellApi.checkEvent("set_rain"))
         {
            rain = new Rain();
            rain.init(new Steady(50),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight),2);
            EmitterCreator.createSceneWide(this,rain);
         }
         if(!this.shellApi.checkEvent("developer_returned"))
         {
            num = Math.random() * 60 + 1;
            timeline.gotoAndPlay(num);
         }
         else
         {
            timeline.gotoAndStop(1);
         }
         if(this.shellApi.checkEvent("writer_left_classroom") && !this.shellApi.checkEvent("bought_ads"))
         {
            showPopup();
         }
         if(this.shellApi.checkEvent("writer_left_classroom") && !this.shellApi.checkEvent("spoke_sales_manager_ad"))
         {
            Dialog(_adManager.get(Dialog)).sayById("obtrusiveAd");
         }
         if(!this.shellApi.checkEvent("set_day"))
         {
            fireEmitter = new Fire();
            EmitterCreator.create(this,MovieClip(super._hitContainer).fire_mc,fireEmitter,0,0);
            fireEmitter.init();
         }
      }
      
      private function handleHornButtonClicked(entity:Entity) : void
      {
         super.shellApi.triggerEvent("hornClickSFX");
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var npc:Entity = null;
         if(event == "salesMangagerLeave")
         {
            npc = super.getEntityById("adManager");
            CharUtils.moveToTarget(npc,-100,1672,false);
            super.shellApi.triggerEvent("spoke_sales_manager_ad",true);
         }
      }
      
      private function showPopup() : void
      {
         _adGroup.createAdvertisement("advertisement_boss_3",completeAds);
      }
      
      private function completeAds(... args) : void
      {
      }
   }
}

