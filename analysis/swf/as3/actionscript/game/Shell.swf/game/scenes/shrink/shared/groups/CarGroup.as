package game.scenes.shrink.shared.groups
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Platform;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.creators.ui.ToolTipCreator;
   import game.scene.template.ItemGroup;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.shared.Systems.CarControlSystem.CarControl;
   import game.scenes.shrink.shared.Systems.CarControlSystem.CarControlSystem;
   import game.scenes.shrink.shared.Systems.CarSystem.Car;
   import game.scenes.shrink.shared.Systems.CarSystem.CarSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class CarGroup extends Group
   {
      
      private const CAR_URL:String = "scenes/shrink/shared/car.swf";
      
      private const START_SCENE:String = "LivingRoomShrunk";
      
      private var container:DisplayObjectContainer;
      
      private var _events:ShrinkEvents;
      
      private var player:Entity;
      
      private var scene:Scene;
      
      private var car:Entity;
      
      private var startPoint:Point;
      
      public var carSetUp:Signal;
      
      public var gotInOrOutOfCar:Signal;
      
      public function CarGroup(container:DisplayObjectContainer, scene:Scene, startPoint:Point = null)
      {
         super();
         carSetUp = new Signal(Entity);
         gotInOrOutOfCar = new Signal(Boolean);
         this.container = container;
         this.scene = scene;
         shellApi = this.scene.shellApi;
         player = shellApi.player;
         findStartPosition(startPoint);
      }
      
      private function findStartPosition(point:Point) : void
      {
         if(shellApi.checkEvent("in_car"))
         {
            loadCar(null,new Point(player.get(Spatial).x,scene.sceneData.bounds.bottom - 100));
            return;
         }
         shellApi.getUserField("car",shellApi.island,Command.create(loadCar,point),true);
      }
      
      private function loadCar(saveString:String = null, point:Point = null) : void
      {
         var carInfo:Array = null;
         if(!DataUtils.validString(saveString) && point == null)
         {
            return;
         }
         if(DataUtils.validString(saveString))
         {
            carInfo = saveString.split(",");
            if(carInfo[0] != shellApi.sceneName)
            {
               return;
            }
            startPoint = new Point(carInfo[1],scene.sceneData.bounds.bottom - 100);
         }
         else
         {
            startPoint = point;
         }
         shellApi.loadFiles([shellApi.assetPrefix + "scenes/shrink/shared/car.swf"],onCarLoaded);
      }
      
      public function onCarLoaded() : void
      {
         var p:int = 0;
         var plat:MovieClip = null;
         var entity:Entity = null;
         var follow:FollowTarget = null;
         var i:int = 0;
         var names:Array = null;
         var interact:MovieClip = null;
         var n:int = 0;
         var ent:Entity = null;
         var interaction:Interaction = null;
         addSystem(new CarSystem());
         addSystem(new CarControlSystem());
         var clip:MovieClip = shellApi.getFile(shellApi.assetPrefix + "scenes/shrink/shared/car.swf");
         BitmapUtils.convertContainer(clip);
         clip = clip.car;
         clip.x = startPoint.x;
         clip.y = startPoint.y;
         var body:MovieClip = clip["body"]["bodyVector"];
         body.mouseChildren = body.mouseEnabled = false;
         var carRect:Rectangle = clip.getRect(clip);
         car = EntityUtils.createMovingEntity(parent,clip,container);
         DisplayUtils.moveToOverUnder(clip,EntityUtils.getDisplayObject(player),false);
         car.add(new Car(clip,parent)).add(new CarControl(player.get(Motion))).add(new Id("car")).add(new CurrentHit()).add(new WallCollider()).add(new BitmapCollider()).add(new SceneCollider()).add(new Audio()).add(new Edge(carRect.left,carRect.top,carRect.width,carRect.height));
         var motion:Motion = car.get(Motion);
         motion.friction = new Point(500,1000);
         for(p = 1; p <= 2; )
         {
            plat = clip["platform" + p];
            plat.mouseEnabled = plat.mouseChildren = false;
            entity = EntityUtils.createSpatialEntity(parent,plat,container);
            follow = new FollowTarget(car.get(Spatial));
            follow.offset = new Point(plat.x,plat.y);
            entity.add(new Platform()).add(follow);
            Display(entity.get(Display)).alpha = 0;
            p++;
         }
         var interactionNames:Array = ["hit","body.battery","body.hatch"];
         var interactionFunctions:Array = [clickDoor,clickBattery,clickHatch];
         for(i = 0; i < interactionNames.length; )
         {
            names = String(interactionNames[i]).split(".");
            interact = clip;
            for(n = 0; n < names.length; )
            {
               interact = interact[names[n]];
               n++;
            }
            ent = EntityUtils.createSpatialEntity(parent,interact,interact.parent);
            interaction = InteractionCreator.addToEntity(ent,["click"],interact);
            ToolTipCreator.addToEntity(ent);
            interaction.click.add(interactionFunctions[i]);
            ent.add(new Id(clip.name + "_" + interact.name));
            i++;
         }
         if(!shellApi.checkEvent("car_has_battery"))
         {
            Spatial(parent.getEntityById("car_hatch").get(Spatial)).rotation = 15;
            Display(parent.getEntityById("car_battery").get(Display)).visible = false;
         }
         Display(parent.getEntityById("car_hit").get(Display)).alpha = 0;
         if(shellApi.checkEvent("in_car"))
         {
            getInCar();
         }
         carSetUp.dispatch(car);
      }
      
      private function clickDoor(door:Entity) : void
      {
         if(shellApi.checkHasItem("remote_control"))
         {
            if(shellApi.checkEvent("car_has_battery"))
            {
               if(shellApi.checkEvent("in_car"))
               {
                  getOutCar();
               }
               else
               {
                  getIn();
               }
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("needs_" + "battery");
            }
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("needs_" + "remote_control");
         }
      }
      
      private function getIn() : void
      {
         var carSpatial:Spatial = car.get(Spatial);
         CharUtils.moveToTarget(player,carSpatial.x,carSpatial.y,false,getInCar).ignorePlatformTarget = true;
      }
      
      private function getInCar(... args) : void
      {
         shellApi.completeEvent("in_car");
         Display(player.get(Display)).visible = false;
         player.add(new FollowTarget(car.get(Spatial)));
         FollowTarget(player.get(FollowTarget)).offset = new Point(-75,75);
         CarControl(car.get(CarControl)).inCar = true;
         gotInOrOutOfCar.dispatch(true);
      }
      
      private function getOutCar() : void
      {
         shellApi.removeEvent("in_car");
         Display(player.get(Display)).visible = true;
         player.remove(FollowTarget);
         var carSaveString:String = shellApi.sceneName + "," + car.get(Spatial).x;
         shellApi.setUserField("car",carSaveString,shellApi.island,true);
         CarControl(car.get(CarControl)).inCar = false;
         gotInOrOutOfCar.dispatch(false);
      }
      
      private function clickBattery(battery:Entity) : void
      {
         shellApi.triggerEvent("grab_battery");
         Display(battery.get(Display)).visible = false;
         ItemGroup(getGroupById("itemGroup")).showAndGetItem("battery");
         shellApi.removeEvent("car_has_battery");
      }
      
      private function clickHatch(hatch:Entity) : void
      {
         if(!shellApi.checkEvent("car_has_battery"))
         {
            return;
         }
         Dialog(player.get(Dialog)).sayById("needs_" + "screw_driver");
      }
   }
}

