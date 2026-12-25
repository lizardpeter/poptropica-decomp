package game.scenes.poptropolis.coliseum.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import game.creators.ui.ToolTipCreator;
   import game.data.ui.TransitionData;
   import game.scenes.poptropolis.archery.Archery;
   import game.scenes.poptropolis.diving.Diving;
   import game.scenes.poptropolis.hurdles.Hurdles;
   import game.scenes.poptropolis.javelin.Javelin;
   import game.scenes.poptropolis.longJump.LongJump;
   import game.scenes.poptropolis.poleVault.PoleVault;
   import game.scenes.poptropolis.shotput.Shotput;
   import game.scenes.poptropolis.skiing.Skiing;
   import game.scenes.poptropolis.tripleJump.TripleJump;
   import game.scenes.poptropolis.volleyball.Volleyball;
   import game.scenes.poptropolis.weightLift.WeightLift;
   import game.ui.hud.HudPopBrowser;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   
   public class EventPopup extends Popup
   {
      
      private var isTesting:Boolean = true;
      
      private var isMember:Boolean;
      
      private var gCampaignName:String = "PoptropolisPromo";
      
      private var indicator:MovieClip;
      
      private var _events:Vector.<String> = new <String>["archery","shotput"];
      
      private var _memberEvents:Vector.<String> = new <String>["diving","hurdles","javelin","long_jump","pole_vault","weight_lifting","skiing","triple_jump","volleyball"];
      
      private var scenes:Dictionary = new Dictionary();
      
      public function EventPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.startPos = new Point(0,super.shellApi.viewportHeight);
         super.transitionIn.endPos = new Point(0,0);
         super.transitionIn.duration = 0.3;
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.transitionOut.duration = 0.2;
         super.darkenBackground = true;
         super.darkenAlpha = 0.6;
         groupPrefix = "scenes/poptropolis/coliseum/";
         super.screenAsset = "eventPopup.swf";
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.centerWithinDimensions(this.screen.content);
         this.pinToEdgeAbsolute(this.screen.background,"bottomLeft",0,394);
         this.screen.background.width = this.shellApi.viewportWidth;
         super.loadCloseButton();
         this.isMember = true;
         this.refreshText();
         this.setupScenes();
         this.setupEvents();
         this.setupButtons();
         this.setupMembershipButton();
      }
      
      private function refreshText() : void
      {
         var i:int = 0;
         TextUtils.refreshText(this.screen.content.select_tf,"GhostKid AOE");
         var text:TextField = TextUtils.refreshText(this.screen.content.nonMemberBlock.message_tf,"CreativeBlock BB");
         text.name = "message_tf";
         text.parent["message_tf"] = text;
         i = 1;
         while(i <= 11)
         {
            TextUtils.refreshText(this.screen.content["event_tf_" + i],"Diogenes");
            i++;
         }
      }
      
      private function setupScenes() : void
      {
         this.scenes["archery"] = Archery;
         this.scenes["diving"] = Diving;
         this.scenes["hurdles"] = Hurdles;
         this.scenes["javelin"] = Javelin;
         this.scenes["long_jump"] = LongJump;
         this.scenes["pole_vault"] = PoleVault;
         this.scenes["weight_lifting"] = WeightLift;
         this.scenes["shotput"] = Shotput;
         this.scenes["skiing"] = Skiing;
         this.scenes["triple_jump"] = TripleJump;
         this.scenes["volleyball"] = Volleyball;
      }
      
      private function setupEvents() : void
      {
         if(this.isMember || this.isTesting)
         {
            while(_memberEvents.length > 0)
            {
               _events.push(_memberEvents.pop());
            }
         }
         else
         {
            for each(var memberEvent:String in _memberEvents)
            {
               this.screen.content[memberEvent].alpha = 0.3;
            }
         }
         var events:Vector.<String> = this._events.concat(_memberEvents);
         for each(var event:String in events)
         {
            this.screen.content[event + "_completed"].visible = false;
         }
      }
      
      private function setupButtons() : void
      {
         var i:int = 0;
         this.indicator = this.screen.content["indicator"];
         this.indicator.visible = false;
         for(i = 0; i < _events.length; )
         {
            this.configureButton(_events[i],false);
            i++;
         }
         for(i = 0; i < _memberEvents.length; )
         {
            this.configureButton(_memberEvents[i],true);
            i++;
         }
      }
      
      private function configureButton(event:String, showMembership:Boolean) : void
      {
         if(this.shellApi.checkEvent(event + "_completed"))
         {
            this.screen.content[event].alpha = 0.3;
            this.screen.content[event + "_completed"].visible = true;
            return;
         }
         var button:Entity = EntityUtils.createSpatialEntity(this,this.screen.content[event]);
         button.add(new Id(event));
         var interaction:Interaction = InteractionCreator.addToEntity(button,["over","out","down"]);
         interaction.over.add(Command.create(setIndicator,true));
         interaction.out.add(Command.create(setIndicator,false));
         if(showMembership)
         {
            interaction.over.add(Command.create(resizeMembershipButton,true));
            interaction.out.add(Command.create(resizeMembershipButton,false));
            Display(button.get(Display)).alpha = 0.3;
         }
         else
         {
            interaction.down.add(loadScene);
         }
         ToolTipCreator.addUIRollover(button,"click");
      }
      
      private function resizeMembershipButton(entity:Entity, larger:Boolean) : void
      {
         var spatial:Spatial = this.getEntityById("membership").get(Spatial);
         var message:DisplayObject = this.screen.content.nonMemberBlock.message_tf;
         if(larger)
         {
            spatial.scaleX = spatial.scaleY = 1.2;
            message.scaleX = message.scaleY = 1.04;
         }
         else
         {
            spatial.scaleX = spatial.scaleY = 1;
            message.scaleX = message.scaleY = 1;
         }
      }
      
      private function setupMembershipButton() : void
      {
         if(this.isMember)
         {
            this.screen.content.nonMemberBlock.visible = false;
            return;
         }
         var button:Entity = EntityUtils.createSpatialEntity(this,this.screen.content.nonMemberBlock.buyMembership);
         button.add(new Id("membership"));
         var interaction:Interaction = InteractionCreator.addToEntity(button,["down"]);
         interaction.down.add(clickMembershipButton);
         ToolTipCreator.addUIRollover(button,"click");
      }
      
      private function setIndicator(entity:Entity, show:Boolean) : void
      {
         var spatial:Spatial = null;
         if(show)
         {
            spatial = entity.get(Spatial);
            this.indicator.visible = true;
            this.indicator.x = spatial.x;
            this.indicator.y = spatial.y;
         }
         else
         {
            this.indicator.visible = false;
         }
      }
      
      private function loadScene(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ui_button_click.mp3");
         this.shellApi.loadScene(this.scenes[entity.get(Id).id]);
         _events = null;
         this.scenes = null;
      }
      
      private function clickMembershipButton(entity:Entity) : void
      {
         super.shellApi.track("ClickToSponsor","Bonus Quest Block",null,gCampaignName);
         HudPopBrowser.buyMembership();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

