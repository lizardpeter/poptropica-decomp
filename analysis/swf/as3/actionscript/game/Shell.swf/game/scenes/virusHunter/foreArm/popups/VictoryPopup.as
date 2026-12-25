package game.scenes.virusHunter.foreArm.popups
{
   import ash.core.Entity;
   import engine.components.Tween;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Proud;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   import game.util.DisplayPositionUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class VictoryPopup extends Popup
   {
      
      public var closeSignal:Signal = new Signal();
      
      private var _tween:Tween;
      
      private var _joe:Entity;
      
      public function VictoryPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.1;
         super.transitionIn.startPos = new Point(0,0);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.addSystem(new TweenSystem());
         super.darkenBackground = true;
         super.groupPrefix = "scenes/virusHunter/foreArm/popups/";
         super.init(container);
         super.autoOpen = false;
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("gym.swf","npcsVictory.xml","dialog.xml"));
      }
      
      override public function loaded() : void
      {
         super.addSystem(new TweenSystem(),2);
         super.screen = super.getAsset("gym.swf",true) as MovieClip;
         DisplayPositionUtils.centerWithinDimensions(this.screen.content,this.shellApi.viewportWidth,this.shellApi.viewportHeight,1013,654);
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupGroup(this,super.screen,super.getData("npcsVictory.xml"),allCharactersLoaded);
         var characterDialogGroup:CharacterDialogGroup = new CharacterDialogGroup();
         characterDialogGroup.setupGroup(this,super.getData("dialog.xml",true),super.screen);
         super.loaded();
      }
      
      private function allCharactersLoaded() : void
      {
         _joe = super.getEntityById("joe");
         Dialog(_joe.get(Dialog)).container = this.screen.content;
         var barbell:Entity = EntityUtils.createSpatialEntity(this,super.screen.content.barbell);
         EntityUtils.position(barbell,583,494);
         super.open();
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,easePain));
      }
      
      private function easePain() : void
      {
         CharUtils.setAnim(_joe,Proud,true);
         Dialog(_joe.get(Dialog)).sayById("victory");
         Dialog(_joe.get(Dialog)).complete.addOnce(closePopup);
      }
      
      private function closePopup(... args) : void
      {
         closeSignal.dispatch();
      }
   }
}

