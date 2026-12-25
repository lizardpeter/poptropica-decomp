package game.scenes.shrink.schoolCafetorium
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.FollowClipInTimeline;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.DuckDown;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.Stand;
   import game.data.comm.PopResponse;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeck;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeckSystem;
   import game.systems.entity.FollowClipInTimelineSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class SchoolCafetorium extends PlatformerGameScene
   {
      
      private var shrinkRay:ShrinkEvents;
      
      private var timelines:Array = ["squid","volcano","rocket"];
      
      public function SchoolCafetorium()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/schoolCafetorium/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new HitTheDeckSystem(),2);
         addSystem(new FollowClipInTimelineSystem(),2);
         super.addBaseSystems();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         shrinkRay = events as ShrinkEvents;
         shellApi.eventTriggered.add(onEventTriggered);
         setUpTimelines();
         setUpBalloon();
         setUpRocket();
         setUpCJExhibit();
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var timeline:Timeline = null;
         if(event == "give_medallion")
         {
            shellApi.getItem("medal_shrink",null,true);
         }
         if(event == "gotItem_" + "medal_shrink")
         {
            CharUtils.setAnim(player,Proud);
            timeline = player.get(Timeline);
            timeline.handleLabel("ending",returnControl);
         }
      }
      
      private function returnControl() : void
      {
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
      }
      
      private function setUpCJExhibit() : void
      {
         var spatial:Spatial = null;
         var clip:MovieClip = _hitContainer["exhibit1"];
         BitmapUtils.convertContainer(clip);
         var exhibit:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         DisplayUtils.moveToBack(clip);
         TimelineUtils.convertClip(clip,this,exhibit,null,false);
         if(shellApi.checkEvent("shrunk_silva"))
         {
            removeEntity(getEntityById("char6"));
            Timeline(exhibit.get(Timeline)).gotoAndStop(1);
            if(!shellApi.checkHasItem("medal_shrink"))
            {
               SceneUtil.lockInput(this,true);
               Dialog(getEntityById("cj").get(Dialog)).setCurrentById("thanks");
               Dialog(getEntityById("char9").get(Dialog)).setCurrentById("famous");
               spatial = player.get(Spatial);
               spatial.x = 2200;
               spatial.y = 611;
               startTheDialog();
            }
         }
      }
      
      private function startTheDialog(... args) : void
      {
         Dialog(getEntityById("cj").get(Dialog)).sayById("thanks");
      }
      
      private function setUpRocket() : void
      {
         var char:Entity = null;
         var i:int = 0;
         var entity:Entity = getEntityById("rocket");
         entity.remove(Sleep);
         var clip:MovieClip = Display(entity.get(Display)).displayObject as MovieClip;
         clip.rocket.gotoAndStop("stand");
         var projectile:MovieClip = new MovieClip();
         var rocket:Entity = EntityUtils.createSpatialEntity(this,projectile,_hitContainer);
         rocket.add(new FollowClipInTimeline(clip.rocket,null,entity.get(Spatial)));
         setUpDuck(player,rocket);
         for(i = 4; i < 9; )
         {
            char = getEntityById("char" + i);
            setUpDuck(char,rocket);
            i++;
         }
         char = getEntityById("cj");
         setUpDuck(char,rocket);
         var time:Timeline = entity.get(Timeline);
         time.handleLabel("ending",Command.create(removeRocket,entity,rocket));
         time.handleLabel("startRocket",Command.create(startRocket,entity));
         time.handleLabel("flying",youBetterDuck);
      }
      
      private function startRocket(rocket:Entity) : void
      {
         var clip:MovieClip = Display(rocket.get(Display)).displayObject as MovieClip;
         clip.rocket.gotoAndPlay(1);
      }
      
      private function youBetterDuck() : void
      {
         var char:Entity = null;
         var i:int = 0;
         for(i = 4; i < 9; )
         {
            char = getEntityById("char" + i);
            if(char != null)
            {
               HitTheDeck(char.get(HitTheDeck)).ignoreProjectile = false;
            }
            i++;
         }
         char = getEntityById("cj");
         if(char != null)
         {
            HitTheDeck(char.get(HitTheDeck)).ignoreProjectile = false;
         }
         HitTheDeck(player.get(HitTheDeck)).ignoreProjectile = false;
      }
      
      private function removeRocket(entity:Entity, rocket:Entity) : void
      {
         removeEntity(entity,true);
         removeEntity(rocket,true);
      }
      
      private function setUpDuck(char:Entity, rocket:Entity) : void
      {
         char.add(new HitTheDeck(rocket.get(Spatial),100));
         var hitTheDeck:HitTheDeck = char.get(HitTheDeck);
         hitTheDeck.duck.add(duck);
         hitTheDeck.coastClear.add(coastClear);
      }
      
      public function duck(char:Entity) : void
      {
         CharUtils.setAnim(char,DuckDown);
      }
      
      public function coastClear(char:Entity) : void
      {
         CharUtils.setAnim(char,Stand);
         if(char.get(FSMControl))
         {
            FSMControl(char.get(FSMControl)).active = true;
         }
      }
      
      private function setUpBalloon() : void
      {
         var clip:MovieClip = _hitContainer["balloon"];
         var balloon:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         balloon.add(new Id("balloon"));
         var interaction:Interaction = InteractionCreator.addToEntity(balloon,["click"]);
         interaction.click.add(clickBalloon);
         ToolTipCreator.addToEntity(balloon);
         Display(balloon.get(Display)).moveToBack();
         EntityUtils.createSpatialEntity(this,_hitContainer["balloonString"]).add(new Id("balloonString"));
      }
      
      private function clickBalloon(entity:Entity) : void
      {
         var spatial:Spatial = entity.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         spatial.scale /= playerSpatial.scale;
         spatial.rotation = 360 * Math.random();
         Display(entity.get(Display)).setContainer(Display(player.get(Display)).displayObject);
         spatial = CharUtils.getPart(player,"headSkin").get(Spatial);
         var follow:FollowTarget = new FollowTarget(spatial,0.75);
         follow.offset = new Point(-spatial.x,spatial.y + 30);
         entity.add(follow);
         removeEntity(getEntityById("balloonString"));
      }
      
      private function setUpTimelines() : void
      {
         var i:int = 0;
         var clipName:String = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         var time:Timeline = null;
         var interaction:Interaction = null;
         for(i = 0; i < timelines.length; )
         {
            clipName = timelines[i];
            clip = _hitContainer[clipName];
            BitmapUtils.convertContainer(clip);
            entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            entity.add(new Id(clipName));
            TimelineUtils.convertClip(clip,this,entity,null,false);
            time = entity.get(Timeline);
            time.handleLabel("ending",Command.create(stopTime,time),false);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(clickTime);
            ToolTipCreator.addToEntity(entity);
            Display(entity.get(Display)).moveToBack();
            i++;
         }
      }
      
      private function clickTime(entity:Entity) : void
      {
         var interactionName:String = entity.get(Id).id;
         var time:Timeline = entity.get(Timeline);
         if(!time.playing)
         {
            shellApi.triggerEvent(interactionName);
            Timeline(entity.get(Timeline)).play();
         }
      }
      
      private function stopTime(timeline:Timeline) : void
      {
         trace("stop");
         timeline.gotoAndStop(0);
      }
   }
}

