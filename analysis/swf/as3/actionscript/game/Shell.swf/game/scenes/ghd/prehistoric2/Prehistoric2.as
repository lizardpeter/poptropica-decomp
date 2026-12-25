package game.scenes.ghd.prehistoric2
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.components.hit.CurrentHit;
   import game.components.hit.Hazard;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Celebrate;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scenes.ghd.GalacticHotDogScene;
   import game.scenes.ghd.shared.PrehistoricGroup;
   import game.ui.showItem.ShowItem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class Prehistoric2 extends GalacticHotDogScene
   {
      
      private const DACTYL:String = "dactyl";
      
      private const TRIGGER:String = "trigger";
      
      private const BUSH_RUSTLE:String = "bush_rustle_01.mp3";
      
      private var _cosmoe:Entity;
      
      private var _swat:Hazard;
      
      private var _wingHit:Entity;
      
      private var _audioGroup:AudioGroup;
      
      public function Prehistoric2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/prehistoric2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var display:Display = null;
         var goober:Entity = null;
         super.loaded();
         this.shellApi.setUserField("current_planet","Prehistoric1",this.shellApi.island,true);
         _cosmoe = getEntityById("cosmoe");
         _wingHit = getEntityById("wingSpan");
         _swat = _wingHit.get(Hazard);
         _wingHit.remove(Hazard);
         if(!shellApi.checkEvent("recovered_cosmoe") && shellApi.checkEvent("worm_hole_appeared"))
         {
            display = _cosmoe.get(Display);
            display.setContainer(_hitContainer["cosmoeContainer"]);
            ToolTipCreator.removeFromEntity(_cosmoe);
            _hitContainer["egg"].alpha = 0;
            goober = SkinUtils.getSkinPartEntity(_cosmoe,"item");
            display = goober.get(Display);
            display.moveToFront();
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["crackedEgg"]);
         }
         var prehistoricGroup:PrehistoricGroup = this.addChildGroup(new PrehistoricGroup()) as PrehistoricGroup;
         prehistoricGroup.createDactyls(this,_hitContainer,approachNest);
      }
      
      override protected function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var currentHitId:Id = null;
         var clickHit:Entity = null;
         var spatial:Spatial = null;
         var dialog:Dialog = null;
         if(player)
         {
            currentHitId = CurrentHit(player.get(CurrentHit)).hit.get(Id);
            if(event == "use_egg" && shellApi.checkHasItem("egg"))
            {
               if(currentHitId.id == "nest")
               {
                  clickHit = getEntityById("actionClip");
                  spatial = clickHit.get(Spatial);
                  SceneUtil.lockInput(this);
                  CharUtils.moveToTarget(player,spatial.x,spatial.y,true,placeEgg);
               }
               else
               {
                  dialog = player.get(Dialog);
                  dialog.sayById("not_here");
               }
            }
         }
         super.eventTriggers(event,save,init,removeEvent);
      }
      
      private function approachNest(player:Entity, click:Entity) : void
      {
         var dactyl:Entity = getEntityById("baby");
         var timeline:Timeline = dactyl.get(Timeline);
         var audio:Audio = dactyl.get(Audio);
         audio.playCurrentAction("trigger");
         timeline.gotoAndPlay("cry");
         timeline.handleLabel("loop",momaSwat);
      }
      
      private function momaSwat() : void
      {
         var dactyl:Entity = getEntityById("moma");
         var timeline:Timeline = dactyl.get(Timeline);
         timeline.gotoAndPlay("turn");
         timeline.handleLabel("slap",addHazard);
         timeline.handleLabel("turnBack",resetNestDactyls);
      }
      
      private function addHazard() : void
      {
         _wingHit.add(_swat);
      }
      
      private function resetNestDactyls() : void
      {
         var dialog:Dialog = null;
         var dactyl:Entity = getEntityById("baby");
         var timeline:Timeline = dactyl.get(Timeline);
         timeline.gotoAndPlay("idle");
         var audio:Audio = dactyl.get(Audio);
         audio.stopAll();
         _wingHit.remove(Hazard);
         if(!shellApi.checkEvent("recovered_cosmoe"))
         {
            dialog = _cosmoe.get(Dialog);
            dialog.sayById("baby");
         }
      }
      
      private function placeEgg(player:Entity) : void
      {
         var showItem:ShowItem = super.getGroupById("showItemGroup") as ShowItem;
         var clipHit:Entity = getEntityById("actionClip");
         if(!showItem)
         {
            showItem = new ShowItem();
            addChildGroup(showItem);
         }
         showItem.takeItem("egg","ghd",clipHit);
         showItem.transitionComplete.addOnce(releaseCosmoe);
      }
      
      private function releaseCosmoe() : void
      {
         _hitContainer.removeChild(_hitContainer["crackedEgg"]);
         _hitContainer["egg"].alpha = 1;
         AudioUtils.play(this,"effects/" + "bush_rustle_01.mp3");
         shellApi.removeItem("egg");
         var display:Display = _cosmoe.get(Display);
         var spatial:Spatial = player.get(Spatial);
         display.setContainer(_hitContainer);
         CharUtils.moveToTarget(_cosmoe,spatial.x + 100,spatial.y,true,savedMyButt);
         CharUtils.setDirection(player,true);
      }
      
      private function savedMyButt(cosmoe:Entity) : void
      {
         CharUtils.setAnim(_cosmoe,Celebrate);
         var timeline:Timeline = _cosmoe.get(Timeline);
         timeline.handleLabel("ending",backToTheShip);
      }
      
      private function backToTheShip() : void
      {
         var dialog:Dialog = _cosmoe.get(Dialog);
         dialog.sayById("free");
         dialog.complete.addOnce(exitCosmoe);
      }
      
      private function exitCosmoe(dialogData:DialogData) : void
      {
         CharUtils.moveToTarget(_cosmoe,1900,1880,true,removeCosmoe);
      }
      
      private function removeCosmoe(... args) : void
      {
         SceneUtil.lockInput(this,false,false);
         shellApi.completeEvent("recovered_cosmoe");
         removeEntity(_cosmoe);
      }
   }
}

