package game.scenes.time.greece
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Score;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class Greece extends PlatformerGameScene
   {
      
      public var _events:TimeEvents;
      
      private var vase:Entity;
      
      private var timeButton:Entity;
      
      private var itemReturned:Boolean = false;
      
      public function Greece()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "scenes/time/greece/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         _events = this.events as TimeEvents;
         setupGreekTranslations();
         setupHiddenVase();
         placeTimeDeviceButton();
         this.shellApi.eventTriggered.add(eventTriggers);
         if(this.shellApi.checkEvent("teleport"))
         {
            _transportGroup = this.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char1:Entity = null;
         var char2:Entity = null;
         if(event == "gotItem_" + "goldenVase")
         {
            if(!itemReturned && !shellApi.checkHasItem("goldenVase"))
            {
               vaseAppear();
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               char1 = this.getEntityById("char1");
               char2 = this.getEntityById("char2");
               CharUtils.setAnim(char1,Score,false,0,0,true);
               CharUtils.setAnim(char2,Score,false,0,0,true);
            }
         }
      }
      
      private function setupGreekTranslations() : void
      {
         var i:uint = 0;
         var text:Entity = null;
         var interaction:Interaction = null;
         var textcount:uint = 4;
         for(i = 1; i <= textcount; )
         {
            text = EntityUtils.createSpatialEntity(this,this._hitContainer["sign" + i]);
            BitmapTimelineCreator.convertToBitmapTimeline(text);
            interaction = InteractionCreator.addToEntity(text,["click"],this._hitContainer["sign" + i]);
            interaction.click.add(toggleTextTrans);
            ToolTipCreator.addUIRollover(text,"click");
            i++;
         }
      }
      
      private function toggleTextTrans(text:Entity) : void
      {
         var txt:Timeline = text.get(Timeline) as Timeline;
         if(txt.currentIndex == 0)
         {
            (text.get(Timeline) as Timeline).gotoAndStop("english");
         }
         else
         {
            (text.get(Timeline) as Timeline).gotoAndStop("greek");
         }
      }
      
      private function setupHiddenVase() : void
      {
         if(shellApi.checkItemUsedUp("goldenVase"))
         {
            vaseVisible();
         }
         else
         {
            hideVase();
         }
      }
      
      private function hideVase() : void
      {
         vase = TimelineUtils.convertClip(this._hitContainer["vase"],this);
         (vase.get(Timeline) as Timeline).gotoAndStop("hidden");
      }
      
      private function vaseVisible() : void
      {
         itemReturned = true;
         vase = TimelineUtils.convertClip(this._hitContainer["vase"],this);
         (vase.get(Timeline) as Timeline).gotoAndStop("visible");
      }
      
      private function vaseAppear() : void
      {
         itemReturned = true;
         vase = TimelineUtils.convertClip(this._hitContainer["vase"],this);
         (vase.get(Timeline) as Timeline).gotoAndPlay("appear");
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

