package game.scenes.carnival.clearing
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.util.Command;
   import fl.transitions.easing.None;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.Door;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Sit;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carnival.CarnivalEvents;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class Clearing extends PlatformerGameScene
   {
      
      private var _monsters:Vector.<Entity>;
      
      private var _charIDs:Array = ["tunnelLove","duckGame","ralph","foodStand","ferrisWheel","testStrength","weightGuesser","macchio"];
      
      private var _monsterSwfs:Array = ["tunnelLoveTrans.swf","duckGameTrans.swf","ralphTrans.swf","foodStandTrans.swf","ferrisWheelTrans.swf","stengthTestTrans.swf","weightGuesserTrans.swf","macchioTrans.swf"];
      
      private var _events:CarnivalEvents;
      
      private var cameraDummy:Entity;
      
      private var nightFallsTL:Entity;
      
      public function Clearing()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/clearing/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         addSystem(new ThresholdSystem());
         _monsters = new Vector.<Entity>();
         _events = events as CarnivalEvents;
         cameraDummy = new Entity();
         cameraDummy.add(new Spatial(0,0));
         addEntity(cameraDummy);
         loadMonsters();
         loadDuskScene();
         shellApi.triggerEvent("set_night",true);
         shellApi.removeEvent("set_day");
         shellApi.removeEvent("set_morning");
         shellApi.removeEvent("set_evening");
         super.loaded();
      }
      
      private function loadDuskScene() : void
      {
         loadFile("dusktoNight.swf",duskLoaded);
      }
      
      private function duskLoaded(clip:MovieClip) : void
      {
         overlayContainer.addChild(clip);
         nightFallsTL = TimelineUtils.convertClip(clip,this,null,null,false);
      }
      
      private function loadMonsters() : void
      {
         getEntityById("ralphMonsterForm").get(Display).visible = false;
         getEntityById("macchioMonsterForm").get(Display).visible = false;
         loadFiles(_monsterSwfs,false,true,allMonstersLoaded);
      }
      
      private function allMonstersLoaded() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var monster:Entity = null;
         for(i = 0; i < _monsterSwfs.length; )
         {
            clip = getAsset(_monsterSwfs[i]) as MovieClip;
            monster = EntityUtils.createSpatialEntity(this,clip,hitContainer);
            monster = TimelineUtils.convertClip(clip,this,monster,null,false);
            monster.add(new Id(_charIDs[i] + "monster"));
            _monsters.push(monster);
            i++;
         }
         SceneUtil.lockInput(this);
         movePlayer("nav0",reachedBush);
      }
      
      private function movePlayer(nav:String, complete:Function) : void
      {
         var clip:MovieClip = _hitContainer[nav] as MovieClip;
         CharUtils.moveToTarget(player,clip.x,clip.y,true,complete,new Point(50,100));
      }
      
      private function reachedBush(player:Entity) : void
      {
         CharUtils.setAnim(player,Sit);
         player.get(Dialog).sayById("seeCarnies");
         player.get(Dialog).complete.addOnce(startMonsters);
      }
      
      private function startMonsters(... p) : void
      {
         var end:Point = EntityUtils.getPosition(getEntityById(_charIDs[0]));
         EntityUtils.positionByEntity(cameraDummy,player);
         SceneUtil.setCameraTarget(this,cameraDummy);
         TweenUtils.globalTo(this,cameraDummy.get(Spatial),2,{
            "x":end.x,
            "y":end.y,
            "ease":None.easeNone,
            "onComplete":showShadow
         },"cam",1);
      }
      
      private function showShadow() : void
      {
         var end:Point = EntityUtils.getPosition(getEntityById("shadow"));
         EntityUtils.positionByEntity(cameraDummy,getEntityById(_charIDs[0]));
         SceneUtil.setCameraTarget(this,cameraDummy);
         TweenUtils.globalTo(this,cameraDummy.get(Spatial),2,{
            "x":end.x,
            "y":end.y,
            "ease":None.easeNone,
            "onComplete":speak
         },"cam",1);
      }
      
      private function speak() : void
      {
         var shadow:Entity = getEntityById("shadow");
         shadow.get(Dialog).sayById("speech");
         shadow.get(Dialog).complete.addOnce(poseShadow);
      }
      
      private function poseShadow(... p) : void
      {
         var shadow:Entity = getEntityById("shadow");
         CharUtils.setAnim(shadow,Grief);
         CharUtils.getTimeline(shadow).handleLabel("end",startMorphing);
         shellApi.triggerEvent("monsters_emerge");
      }
      
      private function startMorphing(... p) : void
      {
         showNextMonster();
      }
      
      private function showNextMonster(index:int = 0) : void
      {
         var monster:Entity = null;
         var tl:Timeline = null;
         var end:Point = null;
         var talk:Function = null;
         var char:Entity = getEntityById(_charIDs[index]);
         if(index < _monsters.length)
         {
            monster = _monsters[index];
            monster.get(Display).moveToBack();
            EntityUtils.positionByEntity(monster,char);
            SceneUtil.setCameraTarget(this,monster);
            TweenUtils.globalTo(this,char.get(Display),1,{"alpha":0},"char" + index);
            TweenUtils.globalFrom(this,monster.get(Display),1.1,{"alpha":0},"monster" + index);
            tl = monster.get(Timeline);
            tl.gotoAndPlay("start");
            tl.handleLabel("end",Command.create(delayNext,index));
            tl.handleLabel("show",Command.create(loadGremlins,index));
            shellApi.triggerEvent("morphSound" + index);
         }
         else
         {
            EntityUtils.positionByEntity(cameraDummy,_monsters[0]);
            end = EntityUtils.getPosition(player);
            SceneUtil.setCameraTarget(this,cameraDummy);
            talk = Command.create(player.get(Dialog).sayById,"seeCarnieMonsters");
            TweenUtils.globalTo(this,cameraDummy.get(Spatial),3,{
               "x":end.x,
               "y":end.y,
               "ease":None.easeNone,
               "onComplete":talk
            },"cam",1);
            player.get(Dialog).complete.addOnce(leaveScene);
         }
      }
      
      private function loadGremlins(index:int = 0) : void
      {
         if(_charIDs[index] == "ralph")
         {
            _monsters[index].get(Display).moveToFront();
            getEntityById("ralphMonsterForm").get(Display).visible = true;
         }
         else if(_charIDs[index] == "macchio")
         {
            getEntityById("macchioMonsterForm").get(Display).visible = true;
         }
      }
      
      private function delayNext(index:int = 0) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1.2,1,Command.create(showNextMonster,index + 1)));
      }
      
      private function leaveScene(... p) : void
      {
         movePlayer("nav1",doDuskSeq);
      }
      
      private function doDuskSeq(... p) : void
      {
         shellApi.triggerEvent("monsters_unleashed",true);
         var tl:Timeline = nightFallsTL.get(Timeline);
         tl.play();
         tl.handleLabel("end",useDoor);
      }
      
      private function useDoor(... p) : void
      {
         var door:Entity = getEntityById("doorWoodsMaze");
         door.get(Door).open = true;
      }
   }
}

