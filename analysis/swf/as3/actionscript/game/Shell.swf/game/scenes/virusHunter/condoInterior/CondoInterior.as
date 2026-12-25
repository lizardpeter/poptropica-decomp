package game.scenes.virusHunter.condoInterior
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.components.motion.MotionControl;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Knock;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.condoInterior.creators.FountainCreator;
   import game.scenes.virusHunter.condoInterior.popups.CondoMailPopup;
   import game.scenes.virusHunter.condoInterior.popups.SearchPopup;
   import game.scenes.virusHunter.condoInterior.systems.SimpleUpdateSystem;
   import game.scenes.virusHunter.joesCondo.components.ActionClick;
   import game.scenes.virusHunter.joesCondo.creators.ClipCreator;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.ActionExecutionSystem;
   import game.systems.actionChain.ActionList;
   import game.systems.actionChain.actions.AnimationAction;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.EventAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.hit.ZoneHitSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class CondoInterior extends PlatformerGameScene
   {
      
      private var virusEvents:VirusHunterEvents;
      
      private var clipCreator:ClipCreator;
      
      private var wrongDoorAction:ActionList;
      
      public function CondoInterior()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/condoInterior/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         this.addSystem(new ActionExecutionSystem(),2);
         this.addSystem(new SimpleUpdateSystem(),2);
         this.addSystem(new ZoneHitSystem(),2);
         virusEvents = super.events as VirusHunterEvents;
         clipCreator = new ClipCreator(this);
         initMail();
         initDoors();
         initCondoDoor();
         initFountain();
         initHorn();
         super.loaded();
      }
      
      private function actDone(action:ActionCommand) : void
      {
      }
      
      private function initMail() : void
      {
         if(!shellApi.checkEvent("searched_mail"))
         {
            clipCreator.createActionClick(this._hitContainer["mailClick"],new CallFunctionAction(this.reachedMail));
         }
         else
         {
            this._hitContainer.removeChild(this._hitContainer["mailClick"]);
         }
      }
      
      private function reachedMail() : void
      {
         var popup:CondoMailPopup = null;
         if(shellApi.checkHasItem("dossier"))
         {
            popup = super.addChildGroup(new CondoMailPopup("mailSearch.swf",this.groupPrefix,super.overlayContainer,true)) as CondoMailPopup;
            popup.onSearchComplete = popupDone;
         }
         else
         {
            popup = super.addChildGroup(new CondoMailPopup("mailSearch.swf",this.groupPrefix,super.overlayContainer)) as CondoMailPopup;
         }
         popup.id = "condoMailPopup";
      }
      
      private function popupDone(popup:SearchPopup) : void
      {
         shellApi.completeEvent("searched_mail");
         popup.removed.addOnce(this.sayStockmanFits);
         popup.close();
      }
      
      private function sayStockmanFits(group:Group) : void
      {
         var d:Dialog = player.get(Dialog);
         d.sayById("say_stockman_fits");
      }
      
      private function initCondoDoor() : void
      {
         var condoExit:Entity = super.getEntityById("condoExit");
         SceneInteraction(condoExit.get(SceneInteraction)).reached.removeAll();
         SceneInteraction(condoExit.get(SceneInteraction)).reached.add(reachedCondoExit);
      }
      
      private function initDoors() : void
      {
         var tip:Entity = null;
         var e:Entity = null;
         var i:int = 0;
         var door:MovieClip = this._hitContainer["wrongDoor" + i];
         wrongDoorAction = new ActionList();
         wrongDoorAction.lockInput = false;
         wrongDoorAction.addAction(new EventAction(this.shellApi,"doorKnock"));
         wrongDoorAction.addAction(new AnimationAction(player,Knock,"ending"));
         wrongDoorAction.addAction(new TalkAction(player,"noAnswer"));
         var actionClick:ActionClick = new ActionClick(this,wrongDoorAction);
         while(door != null)
         {
            door.alpha = 0;
            e = clipCreator.createSpatialDisplay(door);
            e.add(actionClick);
            tip = ToolTipCreator.create("click",door.x,door.y);
            EntityUtils.addParentChild(tip,e);
            this.addEntity(tip);
            i++;
            door = this._hitContainer["wrongDoor" + i];
         }
      }
      
      private function reachedCondoExit(interactor:Entity, door:Entity) : void
      {
         if(interactor != player)
         {
            return;
         }
         if(shellApi.checkEvent("searched_mail"))
         {
            CharUtils.setAnim(player,Knock,false);
            super.shellApi.triggerEvent("doorKnock");
            TimelineUtils.onLabel(player,"ending",knockComplete);
            MotionControl(super.player.get(MotionControl)).lockInput = true;
         }
         else
         {
            wrongDoorAction.run(this,null);
         }
      }
      
      private function knockComplete() : void
      {
         MotionControl(super.player.get(MotionControl)).lockInput = false;
         super.shellApi.triggerEvent("joeAtWork");
      }
      
      private function initHorn() : void
      {
         var horn:Entity = clipCreator.createSceneInteractor(this._hitContainer["hornClick"],hornReached);
      }
      
      private function initFountain() : void
      {
         var fountMaker:FountainCreator = new FountainCreator();
         var fountain:Entity = fountMaker.createFountain(_hitContainer["fountain"],_hitContainer["fountainClick"],super.getAsset("droplet.swf") as MovieClip);
         this.addEntity(fountain);
      }
      
      public function hornReached(arriver:Entity, theHorn:Entity) : void
      {
         super.shellApi.triggerEvent("honkHorn");
      }
   }
}

