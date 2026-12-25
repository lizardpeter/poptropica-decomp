package game.scenes.deepDive3.shared.drone.states
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   
   public class DroneNeanderState extends DroneState
   {
      
      private var currentSpatial:Spatial;
      
      private var scanPointOffset:Number = 200;
      
      private var scanPoint:Point;
      
      private var scanTime:int = 0;
      
      private var scanTimeMAX:int = 60;
      
      private var scanNum:int = 0;
      
      private var scanNumMAX:int = 4;
      
      public function DroneNeanderState()
      {
         super();
         super.type = "neander";
      }
      
      override public function start() : void
      {
         this._node.entity.add(new Sleep());
         node.motionControl.moveToTarget = false;
         newSpatial();
         newScanPoint();
      }
      
      override public function update(time:Number) : void
      {
         var reached:Boolean = moveToPoint(scanPoint,true);
         if(reached && scanTime >= scanTimeMAX)
         {
            if(scanNum < scanNumMAX)
            {
               if(currentSpatial == node.drone.targetSpatial)
               {
                  node.drone.scanPlayer.dispatch();
                  flashLight();
               }
               newScanPoint();
               scanTime = 0;
               scanNum++;
            }
            else
            {
               newSpatial();
               newScanPoint();
               scanTime = 0;
               scanNum = 0;
            }
         }
         else if(reached)
         {
            scanTime++;
         }
         if(node.spatial.x < currentSpatial.x)
         {
            node.spatial.scaleX = -1;
         }
         else
         {
            node.spatial.scaleX = 1;
         }
      }
      
      private function newScanPoint() : void
      {
         var angle:Number = Math.random() * 360;
         scanPoint = new Point(currentSpatial.x + scanPointOffset * Math.cos(angle),currentSpatial.y + scanPointOffset * Math.sin(angle));
      }
      
      private function newSpatial() : void
      {
         var index:int = 0;
         if(Math.random() < 0.25)
         {
            currentSpatial = node.drone.targetSpatial;
         }
         else if(node.drone.neanderSpatials.length == 0)
         {
            currentSpatial = new Spatial(100 + Math.random() * node.drone.bounds.width - 200,100 + Math.random() * node.drone.bounds.height - 200);
         }
         else
         {
            index = Math.round(Math.random() * (node.drone.neanderSpatials.length - 1));
            currentSpatial = node.drone.neanderSpatials[index];
         }
      }
   }
}

