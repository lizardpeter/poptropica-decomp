package game.scenes.virusHunter.officeInterior.classes
{
   import ash.core.Entity;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import game.scenes.virusHunter.condoInterior.classes.UpdateManager;
   import game.util.AudioUtils;
   
   public class SecurityGate
   {
      
      private static const Y_MIN:Number = 208;
      
      private static const OPEN_DOOR:String = "door_gate_open_01.mp3";
      
      private static const AIRLOCK:String = "door_airlock_close_01.mp3";
      
      private static const ACCESS_GRANTED:String = "green_light_01.mp3";
      
      public static const OPEN:int = 1;
      
      public static const CLOSED:int = 2;
      
      public static const OPENING:int = 3;
      
      public static const CLOSING:int = 4;
      
      private var Y_MAX:Number;
      
      private var door:MovieClip;
      
      private var barrier:MovieClip;
      
      private var wallHit:Entity;
      
      private var goalY:Number;
      
      public var curState:int;
      
      public var onDoorOpened:Function;
      
      public var onDoorClosed:Function;
      
      private var updater:UpdateManager;
      
      private var scene:Scene;
      
      public function SecurityGate(door:MovieClip, updater:UpdateManager, scene:Scene)
      {
         super();
         this.door = door;
         this.barrier = door.barrier;
         this.updater = updater;
         this.scene = scene;
         curState = 2;
         Y_MAX = barrier.y;
      }
      
      public function update(time:Number) : void
      {
         barrier.y += 4 * (goalY - barrier.y) * time;
         if(Math.abs(goalY - barrier.y) <= 2)
         {
            barrier.y = goalY;
            updater.removeUpdate(this.update);
            moveDone();
         }
      }
      
      public function doOpen(callback:Function = null) : void
      {
         if(callback != null)
         {
            onDoorOpened = callback;
         }
         if(curState == 3)
         {
            return;
         }
         goalY = 208;
         curState = 3;
         AudioUtils.play(scene,"effects/" + "door_gate_open_01.mp3");
         AudioUtils.play(scene,"effects/" + "green_light_01.mp3");
         updater.addUpdate(update);
      }
      
      public function doClose(callback:Function = null) : void
      {
         if(callback != null)
         {
            onDoorClosed = callback;
         }
         if(curState == 4)
         {
            return;
         }
         goalY = Y_MAX;
         curState = 4;
         AudioUtils.play(scene,"effects/" + "door_airlock_close_01.mp3");
         updater.addUpdate(update);
      }
      
      private function moveDone() : void
      {
         if(curState == 3)
         {
            curState = 1;
            if(onDoorOpened != null)
            {
               onDoorOpened(this);
            }
         }
         else if(curState == 4)
         {
            curState = 2;
            if(onDoorClosed != null)
            {
               onDoorClosed(this);
            }
         }
      }
   }
}

