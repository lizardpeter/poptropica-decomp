package game.scenes.arab1.bazaar
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.CurrentHit;
   import game.components.scene.SceneInteraction;
   import game.data.character.LookData;
   import game.data.scene.hit.HitData;
   import game.scenes.arab1.bazaar.tradePopup.TradePopup;
   import game.scenes.arab1.desertScope.DesertScope;
   import game.scenes.arab1.shared.Arab1Scene;
   import game.ui.elements.DialogPicturePopup;
   import game.util.CharUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class Bazaar extends Arab1Scene
   {
      
      private const TRADER:String = "trader";
      
      private var telescope:Entity;
      
      public function Bazaar()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/arab1/bazaar/";
         super.init(container);
      }
      
      override public function load() : void
      {
         if(!shellApi.checkEvent("intro_complete"))
         {
            SceneUtil.removeIslandParts(this);
         }
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         shellApi.eventTriggered.add(onEventTriggered);
         setUpTelescope();
         setUpCamel();
         setUpInteractions();
         setUpIntro();
      }
      
      private function setUpInteractions() : void
      {
         var interaction:Interaction = null;
         var interactionName:String = null;
         var entity:Entity = null;
         var i:int = 0;
         if(PlatformUtils.isMobileOS)
         {
            removeEntity(getEntityById("door_common"));
         }
         var interactions:Vector.<String> = new Vector.<String>();
         interactions.push("lamp","spy_glass");
         for(i = 0; i < interactions.length; )
         {
            interactionName = interactions[i];
            entity = getEntityById(interactionName + "Interaction");
            entity.remove(SceneInteraction);
            Display(entity.get(Display)).alpha = 0;
            interaction = entity.get(Interaction);
            interaction.click.add(Command.create(comment,i + 1));
            i++;
         }
      }
      
      private function comment(entity:Entity, number:int) : void
      {
         Dialog(getEntityById("trader" + number).get(Dialog)).sayById("comment");
      }
      
      private function setUpIntro() : void
      {
         if(!shellApi.checkEvent("intro_complete"))
         {
            shellApi.completeEvent("intro_complete");
            showIntroPopup();
         }
      }
      
      private function showIntroPopup() : void
      {
         var introPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         introPopup.updateText("The 40 thieves are ransacking the town. Find their hideout and put a stop to it!","Start");
         introPopup.configData("introPopup.swf","scenes/arab1/shared/popups/");
         addChildGroup(introPopup);
      }
      
      private function setUpCamel() : void
      {
         if(!shellApi.checkEvent("player_holding_camel") && !shellApi.checkEvent("camel_on_dias") && !shellApi.checkEvent("camel_taken"))
         {
            camelCreator.create(new Point(1400,this.sceneData.bounds.bottom - 100),getEntityById("trader3"),300,camelCreated);
         }
      }
      
      private function camelCreated(camel:Entity) : void
      {
         var interaction:Interaction = InteractionCreator.addToEntity(camel,["click"]);
         interaction.click.add(Command.create(comment,3));
      }
      
      private function setUpTelescope() : void
      {
         telescope = getEntityById("telescopeInteraction");
         var interaction:SceneInteraction = telescope.get(SceneInteraction);
         interaction.reached.add(lookInTelescope);
         interaction.validCharStates = new <String>["stand"];
         showSpyGlass(shellApi.checkEvent("placed_telescope"));
         if(onMinaret())
         {
            if(shellApi.checkEvent("smoke_bomb_left") && !shellApi.checkHasItem("smoke_bomb"))
            {
               Dialog(player.get(Dialog)).sayById("smoke_bomb_left");
            }
            else if(shellApi.checkEvent("camel_taken"))
            {
               Dialog(player.get(Dialog)).sayById("camel_taken");
            }
         }
      }
      
      private function showSpyGlass(show:Boolean = false) : void
      {
         if(show)
         {
            Display(telescope.get(Display)).alpha = 1;
         }
         else
         {
            Display(telescope.get(Display)).alpha = 0;
         }
      }
      
      private function lookInTelescope(... args) : void
      {
         if(shellApi.checkEvent("placed_telescope"))
         {
            shellApi.loadScene(DesertScope);
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("need_spy_glass");
         }
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var traderNumber:uint = 0;
         if(event == "hasItem_camel_harness")
         {
            getHarness();
         }
         if(event.indexOf("trader") == 0)
         {
            traderNumber = uint(event.substring("trader".length));
            openPopup(traderNumber);
         }
         if(event == "spy_glass")
         {
            useSpyGlass();
         }
         if(event == "camel_harness")
         {
            useCamelHarnes();
         }
      }
      
      private function getHarness() : void
      {
         Dialog(getEntityById("trader" + 3).get(Dialog)).sayById("gave_camel_harness");
      }
      
      override public function useCamelHarnes(... args) : void
      {
         if(getEntityById("camel1") == null)
         {
            super.useCamelHarnes();
            return;
         }
         gotoCamelTrader();
      }
      
      private function gotoCamelTrader() : void
      {
         var spatial:Spatial = getEntityById("trader3").get(Spatial);
         CharUtils.moveToTarget(player,spatial.x,spatial.y,false,pickUpReturnCamel);
      }
      
      private function pickUpReturnCamel(entity:Entity) : void
      {
         if(shellApi.checkEvent("player_holding_camel"))
         {
            camelCreator.setCamelsHandler(getEntityById("camel1"),getEntityById("trader3"));
         }
         else
         {
            camelCreator.setCamelsHandler(getEntityById("camel1"),player);
         }
      }
      
      private function openPopup(traderNumber:uint) : void
      {
         var trader:Entity = getEntityById("trader" + traderNumber);
         var look:LookData = SkinUtils.getLook(trader);
         addChildGroup(new TradePopup(overlayContainer,traderNumber,look));
      }
      
      override public function useSpyGlass(... args) : void
      {
         if(onMinaret())
         {
            if(!shellApi.checkEvent("placed_telescope"))
            {
               showSpyGlass(true);
               shellApi.completeEvent("placed_telescope");
            }
            shellApi.removeItem("spy_glass");
         }
         else
         {
            super.useSpyGlass();
         }
      }
      
      private function onMinaret() : Boolean
      {
         var hit:Entity = CurrentHit(player.get(CurrentHit)).hit;
         if(hit != null)
         {
            if(HitData(hit.get(HitData)).id == "minaret")
            {
               return true;
            }
         }
         return false;
      }
   }
}

