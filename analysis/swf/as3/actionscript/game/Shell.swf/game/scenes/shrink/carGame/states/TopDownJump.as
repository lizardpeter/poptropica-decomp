package game.scenes.shrink.carGame.states
{
   public class TopDownJump extends TopDownDriverState
   {
      
      private const SCALE_INCREMENT:Number = 0.009;
      
      public function TopDownJump()
      {
         super();
         super.type = "jump";
      }
      
      override public function start() : void
      {
         _altTiltY = 0;
         _scaleIncrementor = 0.001;
         _altMagnitudeY = 0.1;
         node.motionMaster.maxVelocity.x = 1200;
         super.updateStage = jumpingMovement;
      }
      
      override public function update(time:Number) : void
      {
         super.setPreviousDisplayPositions();
         super.updateStage();
      }
      
      private function jumpingMovement() : void
      {
         _altTiltY += 0.3;
         if(node.collider.collisionType == "jump" && node.collider.hitDisplay.displayObject.hitTestObject(node.display.displayObject))
         {
            node.motionMaster.velocity.x -= 75;
            if(node.spatial.scaleX < 1.4)
            {
               node.spatial.scaleX += 0.009;
            }
            super.carDriveMovement();
         }
         else
         {
            _magnitudeY = 0.1;
            _ySpeedOffset = Math.abs(Math.random() * 5 + 5);
            super.setXTilt();
            _chassis.y = previousChassisPos.y - _altMagnitudeY / 8 * Math.sin(_altTiltY);
            _hull.y = previousHullPos.y + _altMagnitudeY / 8 * Math.sin(_altTiltY);
            _top.y = previousTopPos.y + _altMagnitudeY / 2 * Math.sin(_altTiltY);
            _roof.y = previousRoofPos.y + _altMagnitudeY * Math.sin(_altTiltY);
            _chassis.x = -1.5 * Math.sin(_tiltX);
            _hull.x = 12 / 8 * Math.sin(_tiltX);
            _top.x = 12 / 2 * Math.sin(_tiltX);
            _roof.x = 12 * Math.sin(_tiltX);
            if(!_jumping)
            {
               _jumping = true;
               node.motionControl.moveToTarget = false;
               node.motionControl.lockInput = true;
            }
            if(node.spatial.scaleX > 1)
            {
               _scaleIncrementor += 0.0002;
               node.spatial.scaleX -= _scaleIncrementor;
            }
            else
            {
               node.spatial.rotation = 0;
               _magnitudeY = 0.1;
               _jumping = false;
               node.fsmControl.setState("drive");
               node.motionControl.lockInput = false;
               node.spatial.scaleX = 1;
            }
         }
         node.spatial.scaleY = node.spatial.scaleX;
      }
   }
}

