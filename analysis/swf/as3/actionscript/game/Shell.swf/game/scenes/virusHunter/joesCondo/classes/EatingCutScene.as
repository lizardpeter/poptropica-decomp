package game.scenes.virusHunter.joesCondo.classes
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.data.animation.AnimationSequence;
   import game.data.animation.entity.character.Grief;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterGroup;
   import game.ui.popup.Popup;
   import game.util.TimelineUtils;
   
   public class EatingCutScene extends Popup
   {
      
      public var popupFileName:String;
      
      public var useCloseButton:Boolean = false;
      
      public var endFrameLabel:String = "ending";
      
      public var autoPlay:Boolean = true;
      
      public var callback:Function;
      
      private var control:Entity;
      
      private var charGroup:CharacterGroup;
      
      private var food1:MovieClip;
      
      private var food2:MovieClip;
      
      private var food3:MovieClip;
      
      private var fakePlayer:Entity;
      
      private var fakeDisplay:DisplayObjectContainer;
      
      public function EatingCutScene(fileName:String, filePrefix:String, container:DisplayObjectContainer = null, callback:Function = null)
      {
         super(container);
         this.callback = callback;
         this.popupFileName = fileName;
         this.groupPrefix = filePrefix;
      }
      
      override public function destroy() : void
      {
         var tl:Timeline = control.get(Timeline) as Timeline;
         tl.labelReached.removeAll();
         control = null;
         callback = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.screenAsset = popupFileName;
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         this.food1 = super.screen.food1;
         this.food2 = super.screen.food2;
         this.food3 = super.screen.food3;
         this.charGroup = new CharacterGroup();
         this.charGroup.setupGroup(this,this.food1.foodInterior.ship.shipBack);
         this.fakePlayer = this.charGroup.createNpcPlayer(this.onCharLoaded,new AnimationSequence(Grief),new Point(0,22),"dummy");
         this.fakeDisplay = this.fakePlayer.get(Display).displayObject;
         this.food2.visible = false;
         this.food3.visible = false;
         this.food1.visible = false;
         if(useCloseButton)
         {
            super.loadCloseButton();
         }
         control = TimelineUtils.convertClip(super.screen,this);
         var tl:Timeline = control.get(Timeline) as Timeline;
         stop();
         super.groupReady();
      }
      
      public function onCharLoaded(... args) : void
      {
         var tl:Timeline = control.get(Timeline) as Timeline;
         tl.labelReached.add(checkLabels);
         tl.playing = true;
      }
      
      public function stop() : void
      {
         var tl:Timeline = control.get(Timeline) as Timeline;
         tl.playing = false;
      }
      
      private function checkLabels(label:String) : void
      {
         var tl:Timeline = null;
         if(label == endFrameLabel)
         {
            tl = control.get(Timeline) as Timeline;
            tl.playing = false;
            tl.labelReached.remove(this.checkLabels);
            callback();
         }
         else if(label == "startFood1")
         {
            this.food1.visible = true;
         }
         else if(label == "startFood3")
         {
            this.food3.foodInterior.ship.shipBack.addChild(this.fakeDisplay);
            this.food3.visible = true;
         }
         else if(label == "startFood2")
         {
            this.food2.foodInterior.ship.shipBack.addChild(this.fakeDisplay);
            this.food2.visible = true;
         }
      }
   }
}

