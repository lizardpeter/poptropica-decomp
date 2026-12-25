package game.scenes.hub.townhall
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.mocktropica.poptropicaHQ.components.Elevator;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class Townhall extends PlatformerGameScene
   {
      
      private var elevator:Entity;
      
      private var elevatorUpBtn:Entity;
      
      private var elevatorDownBtn:Entity;
      
      private var elevatorFloor:Entity;
      
      public function Townhall()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/townhall/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupElevator();
      }
      
      private function setupElevator() : void
      {
         var i:int = 0;
         var spatial:Spatial = null;
         var target:FollowTarget = null;
         var hit:Entity = null;
         elevator = EntityUtils.createSpatialEntity(this,this._hitContainer["elevator"]);
         elevator.add(new Id("elevator"));
         elevator.add(new Tween());
         this.elevatorFloor = this.getEntityById("elevatorFloor");
         var elev:Elevator = new Elevator(1);
         elev.floors.addAllAt(0,[1450,938]);
         elevator.add(elev);
         var elevatorSpatial:Spatial = elevator.get(Spatial);
         elevatorUpBtn = ButtonCreator.createButtonEntity(MovieClip(MovieClip(_hitContainer)["elevatorUpBtn"]),this);
         elevatorUpBtn.remove(Timeline);
         elevatorUpBtn.get(Interaction).downNative.add(Command.create(moveElevator));
         Display(elevatorUpBtn.get(Display)).isStatic = false;
         elevatorDownBtn = ButtonCreator.createButtonEntity(MovieClip(MovieClip(_hitContainer)["elevatorDownBtn"]),this);
         elevatorDownBtn.remove(Timeline);
         elevatorDownBtn.get(Interaction).downNative.add(Command.create(moveElevator));
         Display(elevatorDownBtn.get(Display)).isStatic = false;
         var hits:Array = ["elevatorFloor","elevatorCeiling"];
         for(i = 0; i < hits.length; )
         {
            hit = this.getEntityById(hits[i]);
            Display(hit.get(Display)).isStatic = false;
            spatial = hit.get(Spatial);
            target = new FollowTarget(elevatorSpatial);
            target.offset = new Point(spatial.x - elevatorSpatial.x,spatial.y - elevatorSpatial.y);
            hit.add(target);
            i++;
         }
      }
      
      private function moveElevator(event:Event) : void
      {
         var isUp:Boolean = false;
         var object:Object = null;
         var elev:Elevator = elevator.get(Elevator);
         var spatial:Spatial = elevator.get(Spatial);
         var tween:Tween = elevator.get(Tween);
         switch(event.currentTarget.name)
         {
            case "elevatorUpBtn":
            case "hallUpBtn":
               isUp = true;
               break;
            case "elevatorDownBtn":
            case "hallDownBtn":
               isUp = false;
         }
         if(elev.isMoving)
         {
            return;
         }
         if(isUp)
         {
            if(elev.floor + 1 > elev.floors.size)
            {
               return;
            }
            elev.floor++;
         }
         else
         {
            if(elev.floor - 1 < 1)
            {
               return;
            }
            elev.floor--;
            if(event.currentTarget.name == "hallDownBtn")
            {
               elev.floor = 1;
            }
         }
         SceneUtil.lockInput(this);
         elev.isMoving = true;
         var y:Number = elev.floors.itemAt(elev.floor - 1);
         if(isUp)
         {
            object = {
               "y":y,
               "ease":Quad.easeInOut,
               "onComplete":moveElevatorComplete,
               "onUpdate":keepInElevator
            };
         }
         else
         {
            object = {
               "y":y,
               "ease":Quad.easeInOut,
               "onComplete":moveElevatorComplete
            };
         }
         tween.to(spatial,4,object);
         AudioUtils.play(this,"effects/servo_large_01_L.mp3",1,true);
      }
      
      private function keepInElevator() : void
      {
         if(player.get(Spatial).x > 1930)
         {
            player.get(Spatial).y = elevatorFloor.get(Spatial).y - 36;
         }
      }
      
      private function moveElevatorComplete() : void
      {
         AudioUtils.stop(this,"effects/servo_large_01_L.mp3");
         elevatorUpBtn.get(Spatial).x = elevator.get(Spatial).x + 73;
         elevatorUpBtn.get(Spatial).y = elevator.get(Spatial).y - 74;
         elevatorDownBtn.get(Spatial).x = elevator.get(Spatial).x + 73;
         elevatorDownBtn.get(Spatial).y = elevator.get(Spatial).y - 49;
         SceneUtil.lockInput(this,false);
         elevator.get(Elevator).isMoving = false;
      }
   }
}

