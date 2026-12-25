package game.scenes.poptropolis.wrestling
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.components.ui.ToolTip;
   import game.creators.ui.ButtonCreator;
   import org.osflash.signals.Signal;
   
   public class WrestlingHud extends UIView
   {
      
      public var exitClicked:Signal;
      
      private var toolTip:ToolTip;
      
      private var _exitBtn:Entity;
      
      public function WrestlingHud(container:DisplayObjectContainer = null)
      {
         super(container);
         super.id = "gameHud";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/wrestling/";
         super.init(container);
         load();
         exitClicked = new Signal();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("practiceHud.swf"));
      }
      
      override public function loaded() : void
      {
         var clip:MovieClip = null;
         var interaction:Interaction = null;
         super.screen = super.getAsset("practiceHud.swf",true) as MovieClip;
         super.groupContainer.addChild(super.screen);
         clip = MovieClip(super.screen.btnExitPractice);
         _exitBtn = ButtonCreator.createButtonEntity(clip,this);
         interaction = Interaction(_exitBtn.get(Interaction));
         interaction.upNative.add(onExitBtnUp);
         _exitBtn.get(Display).visible = false;
         toolTip = _exitBtn.get(ToolTip);
         _exitBtn.remove(ToolTip);
         super.loaded();
      }
      
      private function onExitBtnUp(e:Event) : void
      {
         exitClicked.dispatch();
      }
      
      public function setupExitBtn() : void
      {
         _exitBtn.get(Display).visible = true;
         _exitBtn.add(toolTip);
      }
   }
}

