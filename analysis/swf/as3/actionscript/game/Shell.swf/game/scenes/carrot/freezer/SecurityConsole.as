package game.scenes.carrot.freezer
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.scenes.carrot.CarrotEvents;
   import game.ui.elements.BasicButton;
   import game.ui.popup.Popup;
   import game.util.DisplayPositionUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class SecurityConsole extends Popup
   {
      
      private var _wiresLeft:int;
      
      private var _cutters:Entity;
      
      private var _lightBulb:MovieClip;
      
      private var _events:CarrotEvents;
      
      public function SecurityConsole(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/freezer/";
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["securityConsole.swf","cutters.swf"]);
      }
      
      override public function loaded() : void
      {
         var wire:MovieClip = null;
         var cuttersClip:MovieClip = null;
         var basicBtn:BasicButton = null;
         super.screen = super.getAsset("securityConsole.swf",true) as MovieClip;
         DisplayPositionUtils.centerWithinDimensions(this.screen.content,this.shellApi.viewportWidth,this.shellApi.viewportHeight,706.25,542.5);
         super.loaded();
         _events = shellApi.islandEvents as CarrotEvents;
         _lightBulb = super.screen.content.lightBulb;
         _wiresLeft = MovieClip(super.screen.content.wires).numChildren;
         var totalWires:uint = uint(_wiresLeft);
         var i:uint = 0;
         if(super.shellApi.checkEvent("security_disabled"))
         {
            lightBulbOn(false);
            i;
            while(i < totalWires)
            {
               wire = MovieClip(super.screen.content.wires).getChildAt(i) as MovieClip;
               wire.gotoAndStop(2);
               i++;
            }
         }
         else
         {
            lightBulbOn(true);
            if(!super.shellApi.checkEvent("gotItem_" + "wireCutters"))
            {
               i;
               while(i < totalWires)
               {
                  wire = MovieClip(super.screen.content.wires).getChildAt(i) as MovieClip;
                  wire.gotoAndStop(1);
                  i++;
               }
            }
            else
            {
               cuttersClip = super.getAsset("cutters.swf",true) as MovieClip;
               cuttersClip.mouseEnabled = false;
               _cutters = EntityUtils.createMovingEntity(this,cuttersClip,MovieClip(super.screen));
               EntityUtils.positionByEntity(_cutters,shellApi.inputEntity);
               TimelineUtils.convertClip(cuttersClip.content,this,_cutters);
               EntityUtils.followTarget(_cutters,super.shellApi.inputEntity,0.08);
               i;
               while(i < totalWires)
               {
                  wire = MovieClip(super.screen.content.wires).getChildAt(i) as MovieClip;
                  if(super.shellApi.checkEvent("wire_cut_" + i))
                  {
                     wire.gotoAndStop(2);
                     _wiresLeft--;
                  }
                  else
                  {
                     basicBtn = ButtonCreator.createBasicButton(wire,["over","out","click"],this);
                     basicBtn.value = i;
                     basicBtn.over.add(onWireOver);
                     basicBtn.out.add(onWireOut);
                     basicBtn.click.add(Command.create(onWireClick,basicBtn));
                     wire.gotoAndStop(1);
                  }
                  i++;
               }
            }
         }
         super.loadCloseButton();
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.shellApi.triggerEvent("security_open_close");
         super.close();
      }
      
      private function onWireOver(e:Event) : void
      {
         Timeline(_cutters.get(Timeline)).gotoAndPlay("over");
      }
      
      private function onWireOut(e:Event) : void
      {
         Timeline(_cutters.get(Timeline)).gotoAndPlay("out");
      }
      
      private function onWireClick(e:Event, wireButton:BasicButton) : void
      {
         wireButton.removeSignals();
         var timeline:Timeline = _cutters.get(Timeline);
         timeline.gotoAndPlay("close");
         timeline.labelReached.add(Command.create(onLabelHandler,wireButton));
      }
      
      private function onLabelHandler(label:String, wireButton:BasicButton) : void
      {
         if(label == "snip")
         {
            Timeline(_cutters.get(Timeline)).labelReached.removeAll();
            cutWire(wireButton);
         }
      }
      
      private function cutWire(wireButton:BasicButton) : void
      {
         MovieClip(wireButton.displayObject).gotoAndStop(2);
         _wiresLeft--;
         super.shellApi.triggerEvent("wire_cut_" + wireButton.value,true);
         if(_wiresLeft == 0)
         {
            lightBulbOn(false);
            super.shellApi.triggerEvent("security_disabled",true);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,onWaitToClose));
         }
      }
      
      private function lightBulbOn(bool:Boolean) : void
      {
         if(bool)
         {
            _lightBulb.gotoAndStop(1);
         }
         else
         {
            _lightBulb.gotoAndStop(2);
         }
      }
      
      public function onWaitToClose() : void
      {
         this.close();
      }
   }
}

