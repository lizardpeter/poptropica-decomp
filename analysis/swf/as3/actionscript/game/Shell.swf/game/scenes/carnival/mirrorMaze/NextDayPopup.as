package game.scenes.carnival.mirrorMaze
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.scenes.carnival.CarnivalEvents;
   import game.scenes.carnival.ridesEmpty.RidesEmpty;
   import game.ui.popup.Popup;
   import game.util.TimelineUtils;
   
   public class NextDayPopup extends Popup
   {
      
      private var carnivalEvents:CarnivalEvents;
      
      private var content:MovieClip;
      
      private var cutScene:Entity;
      
      public function NextDayPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/mirrorMaze/";
         super.screenAsset = "nextDay.swf";
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         content = screen.content as MovieClip;
         setUp();
      }
      
      private function setUp() : void
      {
         super.shellApi.setFPS(31);
         var clip:MovieClip = content["cutScene"];
         cutScene = new Entity();
         cutScene = TimelineUtils.convertClip(clip,this,cutScene);
         super.addEntity(cutScene);
         cutScene.get(Timeline).gotoAndPlay(1);
         cutScene.get(Timeline).handleLabel("end",moveToNextScene);
      }
      
      private function moveToNextScene() : void
      {
         super.shellApi.setFPS(60);
         super.shellApi.removeEvent("set_day");
         super.shellApi.removeEvent("set_night");
         super.shellApi.removeEvent("set_evening");
         super.shellApi.completeEvent("set_morning");
         super.shellApi.loadScene(RidesEmpty,50,1758);
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.close();
      }
   }
}

