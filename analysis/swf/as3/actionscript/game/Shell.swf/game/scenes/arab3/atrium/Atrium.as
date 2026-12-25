package game.scenes.arab3.atrium
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.Door;
   import game.components.render.Reflection;
   import game.components.render.Reflective;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.PointItem;
   import game.scenes.arab3.Arab3Events;
   import game.scenes.arab3.Arab3Scene;
   import game.scenes.arab3.atriumGame.AtriumGame;
   import game.systems.render.ReflectionSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class Atrium extends Arab3Scene
   {
      
      private var _lampRoomDoor:Door;
      
      public function Atrium()
      {
         super();
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new ReflectionSystem(),93);
         super.addBaseSystems();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/arab3/atrium/";
         super.init(container);
      }
      
      override public function smokeReady() : void
      {
         super.smokeReady();
         this.setupGenie();
         this.setupReflection();
         this.setupFloorWater();
         this.setupLampRoom();
         this.setupPortraits();
      }
      
      private function setupPortraits() : void
      {
         var index:int = 0;
         var portrait:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         for(index = 1; index <= 5; )
         {
            portrait = this.getEntityById("portrait" + index + "Interaction");
            sceneInteraction = portrait.get(SceneInteraction);
            sceneInteraction.approach = false;
            sceneInteraction.triggered.add(this.onPortraitClicked);
            ToolTipCreator.removeFromEntity(portrait);
            ToolTipCreator.addToEntity(portrait);
            index++;
         }
      }
      
      private function onPortraitClicked(player:Entity, portrait:Entity) : void
      {
         var id:String = Id(portrait.get(Id)).id;
         id = id.replace("Interaction","");
         Dialog(player.get(Dialog)).sayById(id);
      }
      
      private function setupLampRoom() : void
      {
         var entity:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var lampRoomDoor:Entity = TimelineUtils.convertClip(this._hitContainer["lampRoomDoor"],this,null,null,false);
         if(!this.shellApi.checkEvent("lamp_room_unlocked"))
         {
            entity = this.getEntityById("doorLamp");
            this._lampRoomDoor = entity.remove(Door) as Door;
            sceneInteraction = entity.get(SceneInteraction);
            sceneInteraction.reached.add(this.sayKeyDialog);
         }
         else
         {
            Timeline(lampRoomDoor.get(Timeline)).gotoAndStop("closed");
         }
      }
      
      private function sayKeyDialog(player:Entity, door:Entity) : void
      {
         AudioUtils.play(this,"effects/lock_jiggle_01.mp3",1,false,["effects"]);
         Dialog(this.player.get(Dialog)).sayById("key");
      }
      
      private function setupFloorWater() : void
      {
         this.createBitmap(this._hitContainer["floorTint"]);
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var genie:Entity = null;
         var tween:Tween = null;
         var spatial:Spatial = null;
         if(event == "genie_run")
         {
            genie = this.getEntityById("genie");
            CharUtils.setDirection(genie,true);
            tween = this.getGroupEntityComponent(Tween);
            tween.to(genie.get(Spatial),1.2,{
               "x":1400,
               "ease":Linear.easeIn,
               "onComplete":playerChaseGenie
            });
         }
         else if(event == "use_skeleton_key")
         {
            spatial = this.player.get(Spatial);
            if(!this.shellApi.checkEvent("lamp_room_unlocked") && Utils.distance(spatial.x,spatial.y,207,520) < 200)
            {
               CharUtils.moveToTarget(this.player,300,520,true,onLampDoorReached,new Point(10,100));
            }
         }
      }
      
      private function onLampDoorReached(... args) : void
      {
         CharUtils.setDirection(this.player,false);
         CharUtils.setAnim(this.player,PointItem);
         this.shellApi.completeEvent("lamp_room_unlocked");
         AudioUtils.play(this,"effects/door_heavy_wood_open_01.mp3",1,false,["effects"]);
         Timeline(this.getEntityById("lampRoomDoor").get(Timeline)).play();
         var entity:Entity = this.getEntityById("doorLamp");
         entity.add(this._lampRoomDoor);
         var sceneInteraction:SceneInteraction = entity.get(SceneInteraction);
         sceneInteraction.reached.remove(this.sayKeyDialog);
      }
      
      private function playerChaseGenie() : void
      {
         var spatial:Spatial = this.player.get(Spatial);
         CharUtils.moveToTarget(this.player,1400,1240,true,playerNearHidingSpots);
      }
      
      private function playerNearHidingSpots(player:Entity) : void
      {
         this.shellApi.loadScene(AtriumGame);
      }
      
      private function setupGenie() : void
      {
         var tween:Tween = null;
         var genie:Entity = this.getEntityById("genie");
         this.addGenieWaveMotion(genie);
         _smokePuffGroup.addJinnTailSmoke(genie);
         var arab3Events:Arab3Events = Arab3Events(this.events);
         if(this.shellApi.checkEvent("genie_in_atrium") && !this.shellApi.checkEvent("spot_the_difference_complete"))
         {
            SceneUtil.lockInput(this,true);
            SceneUtil.setCameraPoint(this,715,1080);
            Spatial(this.player.get(Spatial)).x = 590;
            CharUtils.setDirection(this.player,true);
            Dialog(this.player.get(Dialog)).sayById("hide");
         }
         else if(this.shellApi.checkEvent("spot_the_difference_complete") && !this.shellApi.checkEvent("genie_in_lamp_room"))
         {
            SceneUtil.lockInput(this,true);
            SceneUtil.setCameraTarget(this,genie);
            CharUtils.setDirection(this.player,false);
            CharUtils.setDirection(genie,false);
            tween = this.getGroupEntityComponent(Tween);
            tween.to(genie.get(Spatial),2,{
               "x":207,
               "y":400,
               "ease":Linear.easeInOut,
               "onComplete":panBackToPlayer
            });
         }
         else
         {
            this.removeEntity(genie);
         }
      }
      
      private function panBackToPlayer() : void
      {
         this.shellApi.completeEvent("genie_in_lamp_room");
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,this.player);
         this.removeEntity(this.getEntityById("genie"));
         Dialog(this.player.get(Dialog)).sayById("lamp");
      }
      
      private function setupReflection() : void
      {
         var typesArray:Array = ["mirror"];
         player.add(new Reflection(typesArray));
         var waterIndex:int = this._hitContainer.getChildIndex(this._hitContainer.getChildByName("floorTint"));
         var clip:MovieClip = _hitContainer["reflection"];
         var bitmap:Bitmap = new Bitmap(new BitmapData(clip.width,clip.height,true,0));
         this._hitContainer.addChildAt(bitmap,waterIndex);
         var entity:Entity = new Entity();
         var spatial:Spatial = new Spatial();
         spatial.x = clip.x;
         spatial.y = clip.y;
         entity.add(spatial);
         entity.add(new Display(bitmap)).add(new Reflective(1,"mirror",0,0));
         super.addEntity(entity);
      }
   }
}

