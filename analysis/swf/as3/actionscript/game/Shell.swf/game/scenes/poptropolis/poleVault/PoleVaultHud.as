package game.scenes.poptropolis.poleVault
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.creators.ui.ButtonCreator;
   import org.osflash.signals.Signal;
   
   public class PoleVaultHud extends UIView
   {
      
      public var exitClicked:Signal;
      
      public var stopRaceClicked:Signal;
      
      private var _exitBtn:Entity;
      
      private var _stopRaceBtn:Entity;
      
      public function PoleVaultHud(container:DisplayObjectContainer = null)
      {
         super(container);
         super.id = "gameHud";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/poleVault/";
         super.init(container);
         load();
         exitClicked = new Signal();
         stopRaceClicked = new Signal();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("hud.swf"));
      }
      
      override public function loaded() : void
      {
         var clip:MovieClip = null;
         var interaction:Interaction = null;
         super.screen = super.getAsset("hud.swf",true) as MovieClip;
         super.groupContainer.addChild(super.screen);
         clip = MovieClip(super.screen.btnExitPractice);
         _exitBtn = ButtonCreator.createButtonEntity(clip,this);
         interaction = Interaction(_exitBtn.get(Interaction));
         interaction.upNative.add(onExitBtnUp);
         clip = MovieClip(super.screen.btnStopRace);
         _stopRaceBtn = ButtonCreator.createButtonEntity(clip,this);
         clip.visible = false;
         interaction = Interaction(_stopRaceBtn.get(Interaction));
         interaction.upNative.add(onStopRaceBtnUp);
         super.loaded();
      }
      
      private function onStopRaceBtnUp(e:Event) : void
      {
         exitClicked.dispatch();
      }
      
      private function onExitBtnUp(e:Event) : void
      {
         stopRaceClicked.dispatch();
      }
      
      public function setMode(s:String) : void
      {
         trace("[SkiingHud setMode:" + s + "   _stopRaceBtn:" + _stopRaceBtn + " _stopRaceBtn.get(Display):" + _stopRaceBtn.get(Display));
         if(_stopRaceBtn.get(Display))
         {
            switch(s)
            {
               case "game":
                  (_exitBtn.get(Display) as Display).visible = false;
                  (_stopRaceBtn.get(Display) as Display).visible = false;
                  break;
               case "practice":
                  (_exitBtn.get(Display) as Display).visible = true;
                  (_stopRaceBtn.get(Display) as Display).visible = false;
                  break;
               case "clear":
                  (_exitBtn.get(Display) as Display).visible = false;
                  (_stopRaceBtn.get(Display) as Display).visible = false;
            }
         }
      }
      
      private function setVisibleFalse(mc:MovieClip) : void
      {
         mc.visible = false;
      }
   }
}

