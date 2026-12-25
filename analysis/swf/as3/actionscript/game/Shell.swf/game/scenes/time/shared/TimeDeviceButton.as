package game.scenes.time.shared
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.util.Command;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.PlatformerGameScene;
   
   public class TimeDeviceButton extends Component
   {
      
      public var scene:PlatformerGameScene;
      
      public var buttonTimeline:Timeline;
      
      private var owner:Entity;
      
      public function TimeDeviceButton()
      {
         super();
      }
      
      public function placeButton(timeButton:Entity, scene:PlatformerGameScene) : void
      {
         this.scene = scene;
         this.scene.shellApi.loadFile(scene.shellApi.assetPrefix + "scenes/" + scene.shellApi.island + "/shared/timeDeviceButton.swf",Command.create(onDeviceLoaded,scene,timeButton));
      }
      
      private function onDeviceLoaded(clip:MovieClip, scene:PlatformerGameScene, timeButton:Entity) : void
      {
         clip.x = 51;
         clip.y = scene.shellApi.viewportHeight - 42;
         owner = timeButton = ButtonCreator.createButtonEntity(clip,scene,timeClickHandler,scene.overlayContainer,["click","over","out"],null,true,true);
         Display(timeButton.get(Display)).container.setChildIndex(Display(timeButton.get(Display)).displayObject,0);
         buttonTimeline = Timeline(timeButton.get(Timeline));
         buttonTimeline.gotoAndStop("up");
      }
      
      public function flashButton(... p) : void
      {
         buttonTimeline.gotoAndPlay("start");
      }
      
      private function timeClickHandler(timeButton:Entity) : void
      {
         Timeline(timeButton.get(Timeline)).gotoAndStop("up");
         var popup:TimeDeviceView = scene.addChildGroup(new TimeDeviceView(scene.overlayContainer)) as TimeDeviceView;
         popup.id = "timeDevice";
      }
   }
}

