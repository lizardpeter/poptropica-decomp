package game.systems.motion
{
   import ash.core.Engine;
   import engine.components.Audio;
   import engine.components.Motion;
   import flash.utils.Dictionary;
   import game.data.sound.SoundData;
   import game.nodes.motion.VehicleMotionNode;
   import game.systems.GameSystem;
   
   public class VehicleMotionSystem extends GameSystem
   {
      
      public function VehicleMotionSystem()
      {
         super(VehicleMotionNode,updateNode);
         super._defaultPriority = 15;
      }
      
      private function updateNode(param1:VehicleMotionNode, param2:Number) : void
      {
         var _loc3_:Motion = param1.motion;
         if(_loc3_.acceleration.length == 0)
         {
            _loc3_.friction.x = param1.motionControlBase.stoppingFriction;
            _loc3_.friction.y = param1.motionControlBase.stoppingFriction;
            if(param1.vehicle.onlyRotateOnAccelerate)
            {
               param1.accelerateToTargetRotation.lock = true;
            }
            stopAudio(param1);
         }
         else
         {
            _loc3_.friction.x = param1.motionControlBase.accelerationFriction;
            _loc3_.friction.y = param1.motionControlBase.accelerationFriction;
            if(param1.vehicle.onlyRotateOnAccelerate)
            {
               param1.accelerateToTargetRotation.lock = false;
            }
            playAudio(param1);
         }
         if(param1.perspectiveAnimation)
         {
            param1.perspectiveAnimation.step = _loc3_.velocity.length * param2 * param1.perspectiveAnimation.velocityMultiplier + param1.perspectiveAnimation.baseStep;
         }
      }
      
      private function playAudio(param1:VehicleMotionNode) : void
      {
         var _loc4_:Dictionary = null;
         var _loc2_:SoundData = null;
         var _loc3_:Audio = param1.audio;
         if(_loc3_)
         {
            _loc4_ = _loc3_.currentActions;
            _loc2_ = _loc4_["move"];
            if(_loc2_ != null)
            {
               if(!_loc3_.isPlaying(_loc2_.asset))
               {
                  param1.vehicle.engineSoundFadeOut = false;
                  _loc3_.play(_loc2_.asset,true,["effects","position"]);
                  _loc3_.fade(_loc2_.asset,1);
               }
            }
         }
      }
      
      private function stopAudio(param1:VehicleMotionNode) : void
      {
         var _loc3_:Audio = null;
         var _loc4_:Dictionary = null;
         var _loc2_:SoundData = null;
         if(!param1.vehicle.engineSoundFadeOut)
         {
            _loc3_ = param1.audio;
            if(_loc3_)
            {
               _loc4_ = _loc3_.currentActions;
               _loc2_ = _loc4_["move"];
               if(_loc2_ != null)
               {
                  if(_loc3_.isPlaying(_loc2_.asset))
                  {
                     _loc3_.fade(_loc2_.asset,0);
                     param1.vehicle.engineSoundFadeOut = true;
                  }
               }
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(VehicleMotionNode);
         super.removeFromEngine(param1);
      }
   }
}

