package game.scenes.deepDive3.shared.drone.states
{
   import flash.geom.Point;
   
   public class DroneScanState extends DroneState
   {
      
      private var scanPointOffset:Number = 200;
      
      private var scanPoint:Point;
      
      private var scanTime:int = 0;
      
      private var scanTimeMAX:int = 60;
      
      public function DroneScanState()
      {
         super();
         super.type = "scan";
      }
      
      override public function start() : void
      {
         node.motionControl.moveToTarget = false;
         newScanPoint();
      }
      
      override public function update(time:Number) : void
      {
         faceTargetSpatial();
         var reached:Boolean = moveToPoint(scanPoint,true);
         if(reached && scanTime >= scanTimeMAX)
         {
            node.drone.scanPlayer.dispatch();
            flashLight();
            newScanPoint();
            scanTime = 0;
         }
         else if(reached)
         {
            scanTime++;
         }
      }
      
      private function newScanPoint() : void
      {
         var angle:Number = Math.random() * 360;
         scanPoint = new Point(node.drone.targetSpatial.x + scanPointOffset * Math.cos(angle),node.drone.targetSpatial.y + scanPointOffset * Math.sin(angle));
      }
   }
}

