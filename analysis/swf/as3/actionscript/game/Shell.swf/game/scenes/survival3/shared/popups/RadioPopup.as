package game.scenes.survival3.shared.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.Draggable;
   import game.components.motion.TargetSpatial;
   import game.components.render.DynamicWire;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.scene.template.ItemGroup;
   import game.scenes.survival3.Survival3Events;
   import game.scenes.survival3.shared.components.Connector;
   import game.systems.motion.DraggableSystem;
   import game.systems.render.DynamicWireSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class RadioPopup extends Popup
   {
      
      private var _content:MovieClip;
      
      private var _radio:Entity;
      
      private var _penny:Entity;
      
      private var _nail:Entity;
      
      private var _redEnd:Entity;
      
      private var _blackEnd:Entity;
      
      private var _redWire:Entity;
      
      private var _blackWire:Entity;
      
      private var originalBlack:Point;
      
      private var originalRed:Point;
      
      private var switchOn:Boolean = false;
      
      private var batterySetUp:Boolean = false;
      
      private var pennyInLemon:Boolean = false;
      
      private var nailInLemon:Boolean = false;
      
      private var redOnNail:Boolean = false;
      
      private var redOnPenny:Boolean = false;
      
      private var blackOnNail:Boolean = false;
      
      private var blackOnPenny:Boolean = false;
      
      private var radioOn:Boolean = false;
      
      private var radioComplete:Boolean = false;
      
      private var _timedEvent:TimedEvent;
      
      private var _events:Survival3Events;
      
      public function RadioPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival3/shared/popups/";
         super.screenAsset = "radioPopup.swf";
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addSystem(new DraggableSystem());
         addSystem(new DynamicWireSystem());
         _content = screen.content;
         var background:MovieClip = _content.getChildByName("background") as MovieClip;
         var ratio:Number = Math.max(shellApi.viewportWidth / background.width,shellApi.viewportHeight / background.height);
         background.width *= ratio;
         background.height *= ratio;
         setUpRadio();
         setUpPageButton();
         setupMetals();
         setupWires();
         setupLemon();
         super.loadCloseButton();
      }
      
      private function setUpPageButton() : void
      {
         var pageButton:MovieClip = _content.getChildByName("pageButton") as MovieClip;
         pageButton.x *= shellApi.viewportWidth / 960;
         pageButton.y *= shellApi.viewportHeight / 640;
         if(!shellApi.checkHasItem("batteryNote"))
         {
            _content.removeChild(pageButton);
         }
         else
         {
            pageButton.mouseChildren = false;
            ButtonCreator.createButtonEntity(pageButton,this,openNote,null,null,null,true,true,2);
         }
      }
      
      private function openNote(entity:Entity) : void
      {
         addChildGroup(new BatteryNotePopup(this.groupContainer));
      }
      
      private function setupWires() : void
      {
         var redDraggable:Draggable = null;
         var redDynamic:DynamicWire = null;
         var blackDraggable:Draggable = null;
         var blackDynamic:DynamicWire = null;
         var redStart:MovieClip = _content["redStart"];
         redStart.x = redStart.x * (shellApi.viewportWidth / 960);
         redStart.y *= shellApi.viewportHeight / 640;
         var redEnd:MovieClip = _content["redEnd"];
         redEnd.x = redEnd.x * (shellApi.viewportWidth / 960);
         redEnd.y *= shellApi.viewportHeight / 640;
         var blackStart:MovieClip = _content["blackStart"];
         blackStart.x = blackStart.x * (shellApi.viewportWidth / 960);
         blackStart.y *= shellApi.viewportHeight / 640;
         var blackEnd:MovieClip = _content["blackEnd"];
         blackEnd.x *= shellApi.viewportWidth / 960;
         blackEnd.y *= shellApi.viewportHeight / 640;
         if(!shellApi.checkHasItem("wire"))
         {
            _content.removeChild(redStart);
            _content.removeChild(redEnd);
            _content.removeChild(blackStart);
            _content.removeChild(blackEnd);
         }
         else
         {
            _redEnd = EntityUtils.createSpatialEntity(this,redEnd);
            InteractionCreator.addToEntity(_redEnd,["down","up","releaseOutside"]);
            ToolTipCreator.addToEntity(_redEnd);
            originalRed = new Point(redEnd.x,redEnd.y);
            DisplayUtils.moveToTop(redEnd);
            redDraggable = new Draggable();
            redDraggable.drag.add(redWireDragged);
            redDraggable.drop.add(redWireDropped);
            _redEnd.add(redDraggable);
            _redWire = EntityUtils.createSpatialEntity(this,redStart);
            _redWire.add(new TargetSpatial(_redEnd.get(Spatial)));
            redDynamic = new DynamicWire(650,12533024,0,15,1);
            _redWire.add(redDynamic);
            _blackEnd = EntityUtils.createSpatialEntity(this,blackEnd);
            InteractionCreator.addToEntity(_blackEnd,["down","up","releaseOutside"]);
            ToolTipCreator.addToEntity(_blackEnd);
            originalBlack = new Point(blackEnd.x,blackEnd.y);
            DisplayUtils.moveToTop(blackEnd);
            blackDraggable = new Draggable();
            blackDraggable.dragging.add(blackWireDragged);
            blackDraggable.drop.add(blackWireDropped);
            _blackEnd.add(blackDraggable);
            _blackWire = EntityUtils.createSpatialEntity(this,blackStart);
            _blackWire.add(new TargetSpatial(_blackEnd.get(Spatial)));
            blackDynamic = new DynamicWire(650,3488320,0,15,1);
            _blackWire.add(blackDynamic);
         }
      }
      
      private function deactivateWires() : void
      {
         _redWire.get(DynamicWire).active = false;
         _blackWire.get(DynamicWire).active = false;
      }
      
      private function setupLemon() : void
      {
         var lemon:Entity = null;
         var lemonMC:MovieClip = _content.getChildByName("lemon") as MovieClip;
         lemonMC.x *= shellApi.viewportWidth / 960;
         lemonMC.y *= shellApi.viewportHeight / 640;
         if(!shellApi.checkHasItem("lemon"))
         {
            _content.removeChild(lemonMC);
            _content.removeChild(_content["pennyCover"]);
            _content.removeChild(_content["nailCover"]);
         }
         else
         {
            _content["pennyCover"].x *= shellApi.viewportWidth / 960;
            _content["pennyCover"].y *= shellApi.viewportHeight / 640;
            _content["nailCover"].x *= shellApi.viewportWidth / 960;
            _content["nailCover"].y *= shellApi.viewportHeight / 640;
            lemon = EntityUtils.createSpatialEntity(this,lemonMC);
            DisplayUtils.bitmapDisplayComponent(lemon);
         }
      }
      
      private function setupMetals() : void
      {
         var draggable:Draggable = null;
         var dragged:Draggable = null;
         var pennyMC:MovieClip = _content.getChildByName("penny") as MovieClip;
         pennyMC.x = pennyMC.x * (shellApi.viewportWidth / 960);
         pennyMC.y *= shellApi.viewportHeight / 640;
         var nailMC:MovieClip = _content.getChildByName("nail") as MovieClip;
         nailMC.x *= shellApi.viewportWidth / 960;
         nailMC.y *= shellApi.viewportHeight / 640;
         if(!shellApi.checkHasItem("penny"))
         {
            _content.removeChild(pennyMC);
         }
         else
         {
            _penny = EntityUtils.createSpatialEntity(this,pennyMC,_content);
            BitmapTimelineCreator.convertToBitmapTimeline(_penny);
            InteractionCreator.addToEntity(_penny,["down","up","releaseOutside"]);
            ToolTipCreator.addToEntity(_penny);
            _penny.add(new Connector());
            draggable = new Draggable();
            draggable.drop.add(pennyDropped);
            _penny.add(draggable);
         }
         if(!shellApi.checkHasItem("nail"))
         {
            _content.removeChild(nailMC);
         }
         else
         {
            _nail = EntityUtils.createSpatialEntity(this,nailMC,_content);
            BitmapTimelineCreator.convertToBitmapTimeline(_nail);
            InteractionCreator.addToEntity(_nail,["down","up","releaseOutside"]);
            ToolTipCreator.addToEntity(_nail);
            _nail.add(new Connector());
            dragged = new Draggable();
            dragged.drop.add(nailDropped);
            _nail.add(dragged);
         }
      }
      
      private function nailDropped(nail:Entity) : void
      {
         var nailDisplay:Display = null;
         var nailSpatial:Spatial = nail.get(Spatial);
         if(shellApi.checkHasItem("lemon"))
         {
            if(nailSpatial.x > 640 && nailSpatial.y > 430)
            {
               AudioUtils.play(this,"effects/flesh_impact_04.mp3");
               nailDisplay = nail.get(Display);
               nailSpatial.x = _content["nailCover"].x;
               nailSpatial.y = _content["nailCover"].y;
               DisplayUtils.moveToOverUnder(_content["nailCover"],nailDisplay.displayObject);
               nail.get(Draggable).drop.removeAll();
               nail.remove(Draggable);
               EntityUtils.removeInteraction(nail);
               nailDisplay.displayObject.mouseEnabled = false;
               nailDisplay.displayObject.mouseChildren = false;
               nailInLemon = true;
            }
         }
      }
      
      private function pennyDropped(penny:Entity) : void
      {
         var pennyDisplay:Display = null;
         var pennySpatial:Spatial = penny.get(Spatial);
         if(shellApi.checkHasItem("lemon"))
         {
            if(pennySpatial.x > 715 && pennySpatial.y > 360 && pennySpatial.y < 580)
            {
               AudioUtils.play(this,"effects/flesh_impact_06.mp3");
               pennyDisplay = penny.get(Display);
               pennySpatial.x = _content["pennyCover"].x;
               pennySpatial.y = _content["pennyCover"].y;
               DisplayUtils.moveToOverUnder(_content["pennyCover"],pennyDisplay.displayObject);
               penny.get(Draggable).drop.removeAll();
               penny.remove(Draggable);
               pennyDisplay.displayObject.mouseEnabled = false;
               pennyDisplay.displayObject.mouseChildren = false;
               pennyInLemon = true;
            }
         }
      }
      
      private function redWireDragged(entity:Entity) : void
      {
         if(redOnNail)
         {
            _nail.get(Timeline).gotoAndStop("noWire");
            redOnNail = false;
         }
         else if(redOnPenny)
         {
            _penny.get(Timeline).gotoAndStop("noWire");
            redOnPenny = false;
         }
      }
      
      private function redWireDropped(red:Entity) : void
      {
         var pennySpatial:Spatial = null;
         var nailSpatial:Spatial = null;
         var redDisplay:Display = red.get(Display);
         var redSpatial:Spatial = red.get(Spatial);
         if(_penny != null)
         {
            if(redDisplay.displayObject.hitTestObject(_penny.get(Display).displayObject))
            {
               if(pennyInLemon)
               {
                  if(!blackOnPenny)
                  {
                     redOnPenny = true;
                     _penny.get(Timeline).gotoAndStop("wire");
                     pennySpatial = _penny.get(Spatial);
                     redSpatial.x = pennySpatial.x;
                     redSpatial.y = pennySpatial.y;
                     AudioUtils.play(this,"effects/pick_up_wrapper_02.mp3");
                     if(blackOnNail)
                     {
                        completedRadio();
                        if(switchOn)
                        {
                           switchRadio();
                        }
                     }
                     return;
                  }
               }
            }
         }
         if(_nail != null)
         {
            if(redDisplay.displayObject.hitTestObject(_nail.get(Display).displayObject))
            {
               if(nailInLemon)
               {
                  if(!blackOnNail)
                  {
                     redOnNail = true;
                     _nail.get(Timeline).gotoAndStop("wire");
                     nailSpatial = _nail.get(Spatial);
                     redSpatial.x = nailSpatial.x;
                     redSpatial.y = nailSpatial.y;
                     AudioUtils.play(this,"effects/pick_up_wrapper_02.mp3");
                     return;
                  }
               }
            }
         }
         redSpatial.x = originalRed.x;
         redSpatial.y = originalRed.y;
      }
      
      private function blackWireDragged(entity:Entity) : void
      {
         if(blackOnNail)
         {
            _nail.get(Timeline).gotoAndStop("noWire");
            blackOnNail = false;
         }
         else if(blackOnPenny)
         {
            _penny.get(Timeline).gotoAndStop("noWire");
            blackOnPenny = false;
         }
      }
      
      private function blackWireDropped(black:Entity) : void
      {
         var pennySpatial:Spatial = null;
         var nailSpatail:Spatial = null;
         var blackDisplay:Display = black.get(Display);
         var blackSpatial:Spatial = black.get(Spatial);
         if(_penny != null)
         {
            if(blackDisplay.displayObject.hitTestObject(_penny.get(Display).displayObject))
            {
               if(pennyInLemon)
               {
                  if(!redOnPenny)
                  {
                     blackOnPenny = true;
                     _penny.get(Timeline).gotoAndStop("wire");
                     pennySpatial = _penny.get(Spatial);
                     blackSpatial.x = pennySpatial.x;
                     blackSpatial.y = pennySpatial.y;
                     AudioUtils.play(this,"effects/pick_up_wrapper_02.mp3");
                     return;
                  }
               }
            }
         }
         if(_nail != null)
         {
            if(blackDisplay.displayObject.hitTestObject(_nail.get(Display).displayObject))
            {
               if(nailInLemon)
               {
                  if(!redOnNail)
                  {
                     blackOnNail = true;
                     _nail.get(Timeline).gotoAndStop("wire");
                     nailSpatail = _nail.get(Spatial);
                     blackSpatial.x = nailSpatail.x;
                     blackSpatial.y = nailSpatail.y;
                     AudioUtils.play(this,"effects/pick_up_wrapper_02.mp3");
                     if(redOnPenny)
                     {
                        completedRadio();
                        if(switchOn)
                        {
                           switchRadio();
                        }
                     }
                     return;
                  }
               }
            }
         }
         blackSpatial.x = originalBlack.x;
         blackSpatial.y = originalBlack.y;
      }
      
      private function setUpRadio() : void
      {
         var i:int = 0;
         var radioSwitch:Entity = null;
         var interaction:Interaction = null;
         var radio:MovieClip = _content.getChildByName("radio") as MovieClip;
         radio.x = radio.x * (shellApi.viewportWidth / 960);
         radio.y *= shellApi.viewportHeight / 640;
         _radio = EntityUtils.createSpatialEntity(this,radio,_content);
         BitmapTimelineCreator.convertToBitmapTimeline(_radio);
         var time:Timeline = _radio.get(Timeline);
         time.gotoAndStop("off");
         for(i = 1; i <= 2; )
         {
            radioSwitch = EntityUtils.createSpatialEntity(this,_content["switch" + i],_content);
            BitmapTimelineCreator.convertToBitmapTimeline(radioSwitch);
            time = radioSwitch.get(Timeline);
            time.gotoAndStop("off");
            interaction = InteractionCreator.addToEntity(radioSwitch,["click"]);
            interaction.click.add(Command.create(flipSwitch,i));
            ToolTipCreator.addToEntity(radioSwitch);
            i++;
         }
      }
      
      private function flipSwitch(radioSwitch:Entity, switchNumber:int) : void
      {
         var time:Timeline = radioSwitch.get(Timeline);
         if(time.data.getFrame(time.currentIndex).label == "off")
         {
            time.gotoAndStop("on");
            switchOn = true;
         }
         else
         {
            time.gotoAndStop("off");
            switchOn = false;
         }
         AudioUtils.play(this,"effects/button_02.mp3");
         if(switchNumber == 1)
         {
            if(redOnPenny && blackOnNail)
            {
               switchRadio();
            }
         }
      }
      
      private function switchRadio() : void
      {
         var radioTimeline:Timeline = _radio.get(Timeline);
         if(switchOn)
         {
            AudioUtils.play(this,"effects/radio_static_01_loop.mp3",1,true);
            radioTimeline.gotoAndStop("on");
            if(_timedEvent == null)
            {
               _timedEvent = new TimedEvent(3,1,close);
               SceneUtil.addTimedEvent(this,_timedEvent);
            }
         }
         else
         {
            AudioUtils.stop(this,"effects/radio_static_01_loop.mp3");
            radioTimeline.gotoAndStop("off");
         }
      }
      
      private function completedRadio() : void
      {
         radioComplete = true;
         shellApi.triggerEvent("powered_radio",true);
         shellApi.removeItem("wire");
         shellApi.removeItem("lemon");
         shellApi.removeItem("penny");
         shellApi.removeItem("nail");
         shellApi.getItem("radio");
      }
      
      override public function remove() : void
      {
         var itemGroup:ItemGroup = null;
         if(radioComplete)
         {
            itemGroup = getGroupById("itemGroup") as ItemGroup;
            itemGroup.showItem("radio");
         }
         super.remove();
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         if(_timedEvent)
         {
            _timedEvent.stop();
            _timedEvent = null;
         }
         super.close();
         super.shellApi.defaultCursor = "navigationArrow";
      }
   }
}

