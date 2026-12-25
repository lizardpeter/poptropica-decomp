package game.scenes.testIsland.rickTest
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Cry;
   import game.scene.template.PlatformerGameScene;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class RickTest extends PlatformerGameScene
   {
      
      public function RickTest()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/testIsland/rickTest/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         TimelineUtils.convertClip(super._hitContainer["fan1"],this);
         TimelineUtils.convertClip(super._hitContainer["fan2"],this);
         TimelineUtils.convertClip(super._hitContainer["fan3"],this);
         super.shellApi.eventTriggered.add(handleEventTriggered);
         var player:DisplayObjectContainer = super.player.get(Display).displayObject;
         var desk:MovieClip = super.getAsset("desk.swf");
         super._hitContainer.addChild(desk);
         super._hitContainer.swapChildren(desk,player);
         super.getEntityById("mom1").get(Dialog).faceSpeaker = false;
         if(super.shellApi.checkEvent("backlot_usedHeadshot"))
         {
            super.getEntityById("gracie").get(Display).visible = false;
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var gracie:Entity = null;
         switch(event)
         {
            case "mom2a":
               CharUtils.setAnim(super.getEntityById("dakota"),Cry);
               TimelineUtils.onLabel(super.getEntityById("dakota"),"ending",fnDoneCry);
               break;
            case "mom1-3":
               Dialog(super.getEntityById("mom1").get(Dialog)).setCurrentById("default");
               break;
            case "gracie1":
               SceneUtil.lockInput(this);
               break;
            case "gracie5":
               super.shellApi.completeEvent("backlot_talkToHarvey");
               gracie = super.getEntityById("gracie");
               Dialog(gracie.get(Dialog)).setCurrentById("default");
               SceneUtil.lockInput(this,false);
               SkinUtils.setSkinPart(gracie,"facial","1");
               CharUtils.moveToTarget(gracie,650,420,true,fnDoneJump).setDirectionOnReached("right");
               break;
            case "graciejump1":
               CharUtils.moveToTarget(super.getEntityById("gracie"),650,420,false,fnDoneWalk);
         }
      }
      
      private function onLabelReached(label:String) : void
      {
         var vTimeline:Timeline = null;
         if(label == "ending")
         {
            vTimeline = super.getEntityById("dakota").get(Timeline);
            vTimeline.labelReached.remove(onLabelReached);
            super.shellApi.triggerEvent("mom2b");
         }
      }
      
      private function fnDoneJump(aEntity:Entity) : void
      {
         CharUtils.setDirection(super.player,false);
         super.shellApi.triggerEvent("graciejump");
      }
      
      private function fnDoneWalk(aEntity:Entity) : void
      {
         aEntity.get(Display).visible = false;
         super.shellApi.completeEvent("backlot_usedHeadshot");
      }
      
      private function fnDoneCry() : void
      {
         super.shellApi.triggerEvent("mom2b");
      }
   }
}

