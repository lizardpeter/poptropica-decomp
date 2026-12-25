package game.scenes.survival3.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.timeline.Timeline;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival3.Survival3Events;
   import game.scenes.survival3.shared.components.RadioSignal;
   import game.scenes.survival3.shared.components.SignalGui;
   import game.scenes.survival3.shared.systems.RadioSignalSystem;
   import game.scenes.survival3.shared.systems.SignalGuiSystem;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.TimelineUtils;
   
   public class Survival3Scene extends PlatformerGameScene
   {
      
      private static const SURVIVAL3_HUD:String = "scenes/survival3/shared/hud.swf";
      
      public var bitmapQuailty:Number;
      
      public var signal:RadioSignal;
      
      public var signalHud:Entity;
      
      private var _events:Survival3Events;
      
      public function Survival3Scene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         bitmapQuailty = PerformanceUtils.qualityLevel > 40 ? 1 : PerformanceUtils.qualityLevel / 50 * 0.5 + 0.5;
         _events = super.events as Survival3Events;
         super.loaded();
         addSystem(new RadioSignalSystem());
         signal = new RadioSignal(shellApi.camera.camera.area.bottom);
         player.add(signal);
         if(shellApi.checkEvent("powered_radio"))
         {
            setUpRadio();
         }
         else
         {
            if(shellApi.checkHasItem("radio"))
            {
               shellApi.eventTriggered.add(onEventTriggered);
            }
            Display(signalHud.get(Display)).visible = false;
         }
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "powered_radio")
         {
            setUpRadio();
         }
      }
      
      private function setUpRadio() : void
      {
         addSystem(new SignalGuiSystem());
         Display(signalHud.get(Display)).visible = true;
         signalHud.add(new SignalGui(signal));
      }
      
      override protected function addUI(container:Sprite) : void
      {
         super.addUI(container);
         shellApi.loadFile(shellApi.assetPrefix + "scenes/survival3/shared/hud.swf",addSurvival3Hud);
      }
      
      private function addSurvival3Hud(hud:MovieClip) : void
      {
         var hudEntity:Entity = EntityUtils.createSpatialEntity(this,hud,overlayContainer);
         Display(hudEntity.get(Display)).moveToBack();
         var clip:MovieClip = hud["radioHUD"];
         signalHud = EntityUtils.createSpatialEntity(this,clip,hud);
         var hudSpatial:Spatial = signalHud.get(Spatial);
         hudSpatial.x = 10 + hudSpatial.width / 2;
         hudSpatial.y = shellApi.camera.viewportHeight - 10;
         TimelineUtils.convertClip(clip,this,signalHud,null,false);
         var time:Timeline = signalHud.get(Timeline);
         time.gotoAndStop(time.data.duration - 1);
      }
   }
}

