package game.scenes.shrink.carGame.states
{
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.input.Input;
   import game.scenes.shrink.carGame.nodes.TopDownCollisionNode;
   import game.systems.animation.FSMState;
   
   public class TopDownDriverState extends FSMState
   {
      
      private static const DRIVE_OFF_SPEED:Number = 250;
      
      protected static const X:String = "X";
      
      private static const REBOUND:Number = 200;
      
      private static const CURB_BOUNCE:Number = 150;
      
      public static const DRIVE:String = "drive";
      
      public static const FALL:String = "fall";
      
      public static const IN_CULVERT:String = "in_culvert";
      
      public static const JUMP:String = "jump";
      
      public static const SPIN:String = "spin";
      
      public static const STATES:Vector.<String> = new <String>["drive","fall","in_culvert","jump","spin"];
      
      protected var _tiltX:Number;
      
      protected var _tiltY:Number = 0;
      
      protected var _altTiltY:Number;
      
      protected var _jumping:Boolean = false;
      
      protected var _inHole:Boolean = false;
      
      protected var _inCulvert:Boolean = false;
      
      protected var _spinning:Boolean = false;
      
      protected var _culvertPosition:Spatial;
      
      protected var _magnitudeY:Number = 0;
      
      protected var _altMagnitudeY:Number = 0;
      
      protected var _scaleIncrementor:Number = 0.001;
      
      protected var _ySpeedOffset:Number = 0;
      
      protected const magnitudeX:Number = 12;
      
      protected var _chassis:DisplayObject;
      
      protected var _hull:DisplayObject;
      
      protected var _top:DisplayObject;
      
      protected var _roof:DisplayObject;
      
      protected var _hit:DisplayObject;
      
      protected var previousChassisPos:Point;
      
      protected var previousHullPos:Point;
      
      protected var previousTopPos:Point;
      
      protected var previousRoofPos:Point;
      
      public function TopDownDriverState()
      {
         super();
      }
      
      public function init(input:Input = null) : void
      {
         if(input)
         {
            input.inputDown.add(toggleMoveToTargetOn);
            input.inputUp.add(toggleMoveToTargetOff);
         }
         node.motionControl.moveToTarget = false;
         node.motionControlBase.freeMovement = false;
         node.motionControlBase.lockAxis = "X";
         var jeep:DisplayObjectContainer = node.display.displayObject.vehicle.inJeep;
         _chassis = jeep.getChildByName("chassis");
         _hull = jeep.getChildByName("hull");
         _top = jeep.getChildByName("top");
         _roof = jeep.getChildByName("roof");
         setPreviousDisplayPositions();
      }
      
      public function get node() : TopDownCollisionNode
      {
         return TopDownCollisionNode(super._node);
      }
      
      override public function start() : void
      {
      }
      
      override public function update(time:Number) : void
      {
         setPreviousDisplayPositions();
         node.spatial.scaleY = node.spatial.scaleX;
         if(_magnitudeY > 0)
         {
            _magnitudeY -= 0.03;
         }
         else
         {
            _magnitudeY = 0;
         }
         if(_ySpeedOffset > 0)
         {
            _ySpeedOffset--;
         }
         else
         {
            _ySpeedOffset = 0;
         }
      }
      
      protected function carDriveMovement() : void
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump")
         {
            setXTilt();
         }
         _tiltY += node.motion.velocity.y * 0.01;
         _chassis.y = previousChassisPos.y - _magnitudeY / 8 * Math.sin(_tiltY);
         _hull.y = previousHullPos.y + _magnitudeY / 8 * Math.sin(_tiltY);
         _top.y = previousHullPos.y + _magnitudeY / 2 * Math.sin(_tiltY);
         _roof.y = previousRoofPos.y + _magnitudeY * Math.sin(_tiltY);
         _chassis.x = -1.5 * Math.sin(_tiltX);
         _hull.x = 12 / 8 * Math.sin(_tiltX);
         _top.x = 12 / 2 * Math.sin(_tiltX);
         _roof.x = 12 * Math.sin(_tiltX);
      }
      
      protected function setXTilt() : void
      {
         var dampening:Number = NaN;
         var deltaY:Number = Math.abs(node.motionTarget.targetY - node.spatial.y);
         _tiltX = (node.motionTarget.targetY - node.spatial.y) / 300;
         if(!node.motionControl.moveToTarget || deltaY < 40)
         {
            _tiltX = 0;
            if(!node.motionControl.moveToTarget)
            {
               if(node.spatial.rotation != 0 || node.motion.velocity.y != 0)
               {
                  dampening = node.spatial.rotation / 8;
                  if(Math.abs(dampening) < 0.1)
                  {
                     dampening = node.spatial.rotation;
                  }
                  node.spatial.rotation -= dampening;
                  dampening = node.motion.velocity.y / 13;
                  if(Math.abs(dampening) < 0.1)
                  {
                     dampening = node.motion.velocity.y;
                  }
                  node.motion.velocity.y -= dampening;
               }
            }
         }
         if(node.spatial.rotation < -30)
         {
            node.spatial.rotation += 0.4;
         }
         else if(node.spatial.rotation > 30)
         {
            node.spatial.rotation -= 0.4;
         }
         else
         {
            node.spatial.rotation += _tiltX;
         }
      }
      
      override public function check() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "fall")
         {
            switch(node.collider.collisionType)
            {
               case "bump":
                  return bumpHit();
               case "culvert":
                  return culvertHit();
               case "curb":
                  return curbHit();
               case "curbEdge":
                  return curbEdgeHit();
               case "hole":
                  return holeHit();
               case "item":
                  return itemHit();
               case "jump":
                  return jumpHit();
               case "wall":
                  return wallHit();
            }
         }
         return false;
      }
      
      protected function bumpHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump" && state.type != "fall" && state.type != "in_culvert")
         {
            if(!_inCulvert)
            {
               if(_magnitudeY < 0.24)
               {
                  _magnitudeY += 0.08;
               }
               node.timeline.gotoAndPlay("driveOff");
               return true;
            }
         }
         return false;
      }
      
      protected function culvertHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump" && state.type != "in_culvert")
         {
            if(node.spatial.x < node.collider.hitSpatial.x)
            {
               node.fsmControl.setState("in_culvert");
               return true;
            }
         }
         return false;
      }
      
      protected function curbHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "fall" && state.type != "in_culvert")
         {
            if(node.spatial.y > node.collider.hitSpatial.y + node.collider.hitEdge.rectangle.bottom)
            {
               if(state.type == "jump" && node.spatial.y > 250 && node.motion.velocity.y < 0)
               {
                  return false;
               }
               node.motion.velocity.y = 150;
               node.motion.y = node.motion.previousY + 20;
               resetDirection();
               if(node.timeline.currentIndex == 0)
               {
                  node.motionControl.moveToTarget = false;
                  node.motionControl.lockInput = true;
                  _spinning = true;
                  clearHandlers();
                  node.timeline.gotoAndPlay("hitTop");
                  node.timeline.handleLabel("ending",regainControl);
               }
               node.spatial.rotation = 5;
               return true;
            }
         }
         if(_spinning)
         {
            return true;
         }
         return false;
      }
      
      protected function curbEdgeHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump")
         {
            if(_ySpeedOffset < 10)
            {
               _ySpeedOffset += 4;
            }
            if(_magnitudeY < 0.15)
            {
               _magnitudeY += 0.08;
            }
            node.fsmControl.setState("spin");
            resetDirection();
            return true;
         }
         return false;
      }
      
      protected function holeHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump" && node.spatial.x < node.collider.hitSpatial.x)
         {
            node.fsmControl.setState("fall");
            return true;
         }
         return false;
      }
      
      protected function jumpHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump")
         {
            node.fsmControl.setState("jump");
            return true;
         }
         return false;
      }
      
      protected function itemHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump")
         {
            if(node.timeline.playing)
            {
               return false;
            }
            node.motion.velocity.y += Math.random() * 40 - 20;
            node.motionMaster.velocity.x -= 100;
            if(_magnitudeY < 0.24)
            {
               _magnitudeY += 0.08;
            }
            if(node.motionControl.lockInput)
            {
               node.motionControl.lockInput = false;
            }
            clearHandlers();
            resetDirection();
            node.timeline.gotoAndPlay("spin");
            node.timeline.handleLabel("hitTop",resetDrivingAnimation);
         }
         return true;
      }
      
      private function wallHit() : Boolean
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "fall")
         {
            if(node.spatial.x < node.collider.hitSpatial.x + node.collider.hitEdge.rectangle.left)
            {
               if(node.motionMaster.velocity.x < 0)
               {
                  node.motionMaster.velocity.x = 200;
                  node.motionMaster.previousAcceleration.x = 0;
               }
               if(_ySpeedOffset < 20)
               {
                  _ySpeedOffset += 5;
               }
               if(_magnitudeY < 0.15)
               {
                  _magnitudeY += 0.08;
               }
               node.fsmControl.setState("spin");
               return true;
            }
            if(node.spatial.y < node.collider.hitSpatial.y)
            {
               node.motion.velocity.y = -200;
               resetDirection();
            }
            if(node.spatial.y > node.collider.hitSpatial.y)
            {
               node.motion.velocity.y = 200;
               resetDirection();
            }
         }
         return true;
      }
      
      protected function resetDrivingAnimation() : void
      {
         node.spatial.rotation = 0;
         node.timeline.gotoAndStop(0);
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "drive" && state.type != "in_culvert")
         {
            node.fsmControl.setState("drive");
         }
      }
      
      protected function clearHandlers() : void
      {
         while(node.timeline.labelHandlers.length > 0)
         {
            node.timeline.labelHandlers.pop();
         }
      }
      
      protected function regainControl() : void
      {
         node.motionControl.lockInput = false;
         if(node.motionControl.inputStateDown)
         {
            node.motionControl.moveToTarget = true;
         }
         _spinning = false;
      }
      
      protected function toggleMoveToTargetOn(input:Input = null) : void
      {
         var state:TopDownDriverState = node.fsmControl.state as TopDownDriverState;
         if(state.type != "jump" && state.type != "fall" && state.type != "spin")
         {
            node.motionControl.moveToTarget = true;
         }
      }
      
      protected function toggleMoveToTargetOff(input:Input = null) : void
      {
         node.motionControl.moveToTarget = false;
      }
      
      protected function setPreviousDisplayPositions() : void
      {
         previousChassisPos = new Point(_chassis.x,_chassis.y);
         previousHullPos = new Point(_hull.x,_hull.y);
         previousTopPos = new Point(_top.x,_top.y);
         previousRoofPos = new Point(_roof.x,_roof.y);
      }
      
      protected function resetDirection() : void
      {
         _tiltX = 0;
         _tiltY = 0;
         _chassis.y = previousChassisPos.y - _magnitudeY / 8 * Math.sin(_tiltY);
         _hull.y = previousHullPos.y + _magnitudeY / 8 * Math.sin(_tiltY);
         _top.y = previousHullPos.y + _magnitudeY / 2 * Math.sin(_tiltY);
         _roof.y = previousRoofPos.y + _magnitudeY * Math.sin(_tiltY);
         _chassis.x = -1.5 * Math.sin(_tiltX);
         _hull.x = 12 / 8 * Math.sin(_tiltX);
         _top.x = 12 / 2 * Math.sin(_tiltX);
         _roof.x = 12 * Math.sin(_tiltX);
      }
   }
}

