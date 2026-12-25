package game.scenes.survival4.vanBurenRoom
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Camera;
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
   import game.components.entity.Sleep;
   import game.components.hit.HitTest;
   import game.components.motion.Destination;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.SleepingSitUp;
   import game.data.animation.entity.character.Sword;
   import game.data.animation.entity.character.Tremble;
   import game.particles.emitter.PoofBlast;
   import game.scene.template.ItemGroup;
   import game.scenes.survival4.Survival4Events;
   import game.scenes.survival4.shared.Survival4Scene;
   import game.systems.hit.HitTestSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class VanBurenRoom extends Survival4Scene
   {
      
      private var survival:Survival4Events;
      
      private const CAMERA_RIGHT:Number = 2900;
      
      private const SLEEP:String = "sleeping_01_loop.mp3";
      
      private const ALERT:String = "caught.mp3";
      
      private const OPEN_DOOR:String = "compartment_open_01.mp3";
      
      private const HOOK_KEY:String = "key_jingle_01.mp3";
      
      private var vanBuren:Entity;
      
      private var key:Entity;
      
      private var distanceCheck:Number = 300;
      
      public function VanBurenRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/vanBurenRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         survival = events as Survival4Events;
         shellApi.eventTriggered.add(onEventTriggered);
         setUpAlerts();
         setUpVanBurensDoor();
         setUpVanBuren();
         setUpKey();
         setUpSoftHits();
      }
      
      private function setUpSoftHits() : void
      {
         var softHits:Entity = getEntityById("softPlatform");
         softHits.add(new HitTest(puff));
      }
      
      private function puff(entity:Entity, hitId:String) : void
      {
         var hit:Entity = getEntityById(hitId);
         var spatial:Spatial = hit.get(Spatial);
         var poof:PoofBlast = new PoofBlast();
         poof.init(10,5,10787732);
         EmitterCreator.create(this,_hitContainer,poof,spatial.x,spatial.y + spatial.height / 2);
         trace("poof");
      }
      
      private function setUpKey() : void
      {
         var front:Entity = null;
         var follow:FollowTarget = null;
         var click:Entity = null;
         var interaction:Interaction = null;
         var clip:MovieClip = _hitContainer["key"];
         var frontClip:MovieClip = _hitContainer["frontChain"];
         if(shellApi.checkHasItem("armoryKey"))
         {
            _hitContainer.removeChild(clip);
            _hitContainer.removeChild(frontClip);
            _hitContainer.removeChild(_hitContainer["keyClick"]);
         }
         else
         {
            key = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            DisplayUtils.moveToTop(frontClip);
            front = EntityUtils.createSpatialEntity(this,frontClip,_hitContainer);
            follow = new FollowTarget(key.get(Spatial));
            follow.offset = new Point(0,-45);
            front.add(follow).add(new Id("keyFront"));
            clip = _hitContainer["keyClick"];
            click = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            click.add(new Id(clip.name));
            interaction = InteractionCreator.addToEntity(click,["click"],clip);
            interaction.click.add(cantReach);
            ToolTipCreator.addToEntity(click);
            Display(click.get(Display)).alpha = 0;
         }
      }
      
      private function cantReach(key:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("cant_reach");
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "use_spear")
         {
            if(key != null)
            {
               if(closeToEntity(key))
               {
                  useSpear();
               }
               else
               {
                  Dialog(player.get(Dialog)).sayById("no_use");
               }
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("no_use");
            }
         }
         else if(event == "use_full_pitcher" || event == "use_armory_key" || event == "use_empty_pitcher" || event == "use_tainted_meat" || event == "use_trophy_room_key")
         {
            player.get(Dialog).sayById("no_use");
         }
      }
      
      private function closeToEntity(entity:Entity) : Boolean
      {
         var entitySpatial:Spatial = entity.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         var entityPos:Point = new Point(entitySpatial.x,entitySpatial.y);
         var playerPos:Point = new Point(playerSpatial.x,playerSpatial.y);
         if(Point.distance(entityPos,playerPos) < distanceCheck)
         {
            return true;
         }
         return false;
      }
      
      private function useSpear() : void
      {
         SceneUtil.lockInput(this);
         var destination:Destination = CharUtils.moveToTarget(player,2400,550,true,reachForKey,new Point(25,50));
         destination.validCharStates = new Vector.<String>();
         destination.validCharStates.push("stand");
      }
      
      private function reachForKey(... args) : void
      {
         AudioUtils.play(this,"effects/" + "key_jingle_01.mp3");
         SkinUtils.setSkinPart(player,"item","survival_4_spear",false);
         CharUtils.setAnim(player,Sword);
         CharUtils.setDirection(player,true);
         Timeline(player.get(Timeline)).handleLabel("hold",holdStill);
      }
      
      private function holdStill() : void
      {
         var time:Timeline = player.get(Timeline);
         time.gotoAndStop(time.currentIndex);
         var spatial:Spatial = player.get(Spatial);
         TweenUtils.entityTo(key,Spatial,2,{
            "x":spatial.x + 50,
            "y":spatial.y + 25,
            "ease":Linear.easeNone,
            "onComplete":getKey
         });
      }
      
      private function getKey() : void
      {
         var itemGroup:ItemGroup = getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("armoryKey",null,returnControls);
         removeEntity(key);
         key = null;
         removeEntity(getEntityById("keyFront"));
         removeEntity(getEntityById("keyClick"));
         SkinUtils.emptySkinPart(player,"item",false);
      }
      
      private function returnControls(... args) : void
      {
         SceneUtil.lockInput(this,false);
         FSMControl(player.get(FSMControl)).active = true;
      }
      
      private function setUpVanBuren() : void
      {
         vanBuren = getEntityById("van buren");
         vanBuren.add(new Audio()).add(new AudioRange(2000,0,1,Quad.easeIn)).remove(Sleep);
         Audio(vanBuren.get(Audio)).play("effects/" + "sleeping_01_loop.mp3",true,"position");
      }
      
      private function setUpVanBurensDoor() : void
      {
         var camera:Camera = null;
         var interaction:Interaction = null;
         var clip:MovieClip = _hitContainer["roomDoor"];
         var door:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         door.add(new Id(clip.name));
         TimelineUtils.convertClip(clip,this,door,null,false);
         var time:Timeline = door.get(Timeline);
         var openDoorClip:MovieClip = _hitContainer["openDoor"];
         if(shellApi.checkEvent("opened_van_burens_door"))
         {
            removeEntity(getEntityById("doorWall"));
            _hitContainer.removeChild(openDoorClip);
            time.gotoAndStop("opened");
         }
         else
         {
            time.handleLabel("opened",Command.create(openedDoor,time));
            camera = shellApi.camera.camera;
            camera.resize(camera.viewport.width,camera.viewport.height,shellApi.viewportWidth,camera.area.height);
            door = EntityUtils.createSpatialEntity(this,openDoorClip,_hitContainer);
            door.add(new Id(openDoorClip.name));
            Display(door.get(Display)).alpha = 0;
            interaction = InteractionCreator.addToEntity(door,["click"],openDoorClip);
            interaction.click.add(openDoor);
            ToolTipCreator.addToEntity(door,"exitRight");
         }
      }
      
      private function openDoor(door:Entity) : void
      {
         Timeline(getEntityById("roomDoor").get(Timeline)).play();
         AudioUtils.play(this,"effects/" + "compartment_open_01.mp3");
      }
      
      private function openedDoor(timeline:Timeline) : void
      {
         timeline.gotoAndStop(timeline.currentIndex);
         shellApi.completeEvent("opened_van_burens_door");
         removeEntity(getEntityById("doorWall"));
         removeEntity(getEntityById("openDoor"));
         var camera:Camera = shellApi.camera.camera;
         camera.resize(camera.viewport.width,camera.viewport.height,2900,camera.area.height);
      }
      
      private function setUpAlerts() : void
      {
         addSystem(new HitTestSystem());
         getEntityById("hardFloor1Alert").add(new HitTest(alert,true));
         getEntityById("hardFloor2Alert").add(new HitTest(alert,true));
      }
      
      private function alert(... args) : void
      {
         SceneUtil.setCameraTarget(this,vanBuren,false,0.1);
         SceneUtil.lockInput(this);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,wakeUpVanBuren));
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,alertSounded));
      }
      
      private function wakeUpVanBuren() : void
      {
         Audio(vanBuren.get(Audio)).stop("effects/" + "sleeping_01_loop.mp3","effects");
         AudioUtils.play(this,"music/" + "caught.mp3");
         CharUtils.setAnim(vanBuren,SleepingSitUp);
      }
      
      override public function alertSounded() : void
      {
         var itemGroup:ItemGroup = null;
         if(shellApi.checkHasItem("armoryKey"))
         {
            shellApi.removeItem("armoryKey");
            itemGroup = getGroupById("itemGroup") as ItemGroup;
            itemGroup.takeItem("armoryKey","van buren");
         }
         SceneUtil.setCameraTarget(this,player);
         CharUtils.setAnim(player,Tremble);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,popup));
      }
      
      private function popup() : void
      {
         SceneUtil.lockInput(this,false);
         var popup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         popup.configData("mvbPopup.swf","scenes/survival4/shared/mvbPopup/");
         popup.updateText("You woke up Myron Van Buren! Try to avoid making noise.","Try Again");
         popup.removed.add(retry);
         addChildGroup(popup);
      }
      
      private function retry(... args) : void
      {
         shellApi.loadScene(VanBurenRoom);
      }
   }
}

