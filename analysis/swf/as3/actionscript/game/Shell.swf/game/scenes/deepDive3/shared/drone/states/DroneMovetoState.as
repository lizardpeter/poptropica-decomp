package game.scenes.deepDive3.shared.drone.states
{
   import flash.geom.Point;
   
   public class DroneMovetoState extends DroneState
   {
      
      public function DroneMovetoState()
      {
         super();
         super.type = "moveto";
      }
      
      override public function start() : void
      {
         node.motionControl.moveToTarget = false;
      }
      
      override public function update(time:Number) : void
      {
         faceTargetSpatial();
         moveToPoint(new Point(node.drone.targetSpatial.x,node.drone.targetSpatial.y));
      }
   }
}

