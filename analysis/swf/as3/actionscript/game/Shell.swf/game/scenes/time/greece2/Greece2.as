package game.scenes.time.greece2
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.scene.characterDialog.Conversation;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.greece2.components.SmokeWisp;
   import game.scenes.time.greece2.components.smokePoint;
   import game.scenes.time.greece2.systems.SmokeWispSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Fire;
   import game.scenes.time.shared.emitters.FireSmoke;
   import game.scenes.time.shared.emitters.FlickeringLight;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Greece2 extends PlatformerGameScene
   {
      
      private var tEvents:TimeEvents;
      
      private var timeButton:Entity;
      
      public function Greece2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/greece2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addSystem(new SmokeWispSystem(),2);
         tEvents = events as TimeEvents;
         torchFlames();
         incenseSmoke();
         setupGreekTranslations();
         InitProphesyDialog();
         placeTimeDeviceButton();
      }
      
      private function setupGreekTranslations() : void
      {
         var text:Entity = EntityUtils.createSpatialEntity(this,super._hitContainer["sign1"]);
         text = TimelineUtils.convertClip(super._hitContainer["sign1"],this,text);
         var interaction:Interaction = InteractionCreator.addToEntity(text,["click"],super._hitContainer["sign1"]);
         interaction.click.add(toggleTextTrans);
         ToolTipCreator.addUIRollover(text,"click");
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
      
      public function torchFlames() : void
      {
         var name:String = "fireInteraction";
         var fire:Fire = new Fire();
         fire.init(5,new RectangleZone(-13,-4,13,-4));
         EmitterCreator.create(this,this._hitContainer[name],fire);
         var smoke:FireSmoke = new FireSmoke();
         smoke.init(9,new LineZone(new Point(-2,-20),new Point(2,-40)),new RectangleZone(-10,-5,10,-5));
         EmitterCreator.create(this,this._hitContainer[name],smoke);
         var fireEnt:Entity = getEntityById(name);
         SceneInteraction(fireEnt.get(SceneInteraction)).reached.add(fireComment);
         lightFlicker();
      }
      
      private function fireComment(entity:Entity, ent2:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("fireHot");
      }
      
      private function lightFlicker() : void
      {
         var light:FlickeringLight = new FlickeringLight();
         light.init(300);
         EmitterCreator.create(this,super._hitContainer,light,350,557);
      }
      
      private function incenseSmoke() : void
      {
         var i:int = 0;
         var smokeWisp:SmokeWisp = null;
         var smokeEnt:Entity = null;
         for(i = 0; i < 5; )
         {
            smokeWisp = new SmokeWisp();
            smokeWisp.lineMc = _hitContainer["smoke" + i];
            smokeWisp.shiftRange = 20 + 5 * i;
            smokeWisp.drawPoints = new Vector.<smokePoint>();
            smokeEnt = EntityUtils.createSpatialEntity(this,smokeWisp.lineMc);
            smokeEnt.add(smokeWisp);
            i++;
         }
      }
      
      private function switchAnswer(prophecies:Dialog, event:String) : Boolean
      {
         var answer:String = null;
         var dialog:* = undefined;
         if(shellApi.checkItemUsedUp("goldenVase"))
         {
            answer = "N";
            dialog = DialogData(prophecies.getDialog(event + "R"));
            if(dialog != null)
            {
               answer = dialog.dialog;
               Conversation(prophecies.current).questions[0].answer.dialog = answer;
               if(answer != "N")
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function switchAnswers(prophecies:Dialog, items:Vector.<String>) : Boolean
      {
         var answer:* = null;
         var rand:int = 0;
         for each(var event:String in items)
         {
            switch(event)
            {
               case "hasItem_medalTime":
                  switchAnswer(prophecies,event);
                  return true;
               case "time_repaired":
                  switchAnswer(prophecies,event);
                  return true;
               case "hasItem_ability_glider":
               case "hasItem_timeDevice":
               case "hasItem_warriorMask":
               case "hasItem_printout":
               case "hasItem_vikingSuit":
               case "hasItem_gunpowder":
               case "hasItem_goldenVase":
               case "returned_goldenVase":
                  items.splice(items.indexOf(event),1);
            }
         }
         if(items.length > 10)
         {
            switchAnswer(prophecies,items[items.length - 1]);
            return true;
         }
         if(items.length > 0)
         {
            rand = Math.random() * (items.length - 1);
            switchAnswer(prophecies,items[rand]);
            return true;
         }
         return false;
      }
      
      private function InitProphesyDialog() : void
      {
         var prophecies:Dialog = Dialog(getEntityById("char1").get(Dialog));
         var currEvents:Vector.<String> = shellApi.gameEventManager.getEvents(shellApi.island);
         var validEvents:Vector.<String> = new Vector.<String>();
         validEvents.push("returned_" + "amulet");
         validEvents.push("returned_" + "declaration");
         validEvents.push("returned_" + "goggles");
         validEvents.push("returned_" + "goldenVase");
         validEvents.push("returned_" + "notebook");
         validEvents.push("returned_" + "phonograph");
         validEvents.push("returned_" + "saltRocks");
         validEvents.push("returned_" + "silverMedal");
         validEvents.push("returned_" + "statuette");
         validEvents.push("returned_" + "stoneBowl");
         validEvents.push("returned_" + "sunstone");
         for each(var event:String in currEvents)
         {
            if(event.substring(0,"hasItem_".length) == "hasItem_")
            {
               validEvents.push(event);
            }
            if(event.substring(0,"returned_".length) == "returned_")
            {
               validEvents.splice(validEvents.indexOf(event),1);
            }
            if(event == "time_repaired")
            {
               validEvents.push(event);
            }
         }
         switchAnswers(prophecies,validEvents);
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

