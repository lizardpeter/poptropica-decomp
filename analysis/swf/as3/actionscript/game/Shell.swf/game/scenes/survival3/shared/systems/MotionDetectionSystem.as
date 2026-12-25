package game.scenes.survival3.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.nodes.MotionNode;
   import game.scenes.survival3.shared.nodes.MotionDetecteeNode;
   import game.scenes.survival3.shared.nodes.MotionDetectionNode;
   
   public class MotionDetectionSystem extends System
   {
      
      private var _motion:NodeList;
      
      private var _motionSensors:NodeList;
      
      public function MotionDetectionSystem()
      {
         super();
         super._defaultPriority = 12;
      }
      
      override public function update(time:Number) : void
      {
         var detector:MotionDetectionNode = null;
         var motionDetected:Boolean = false;
         var detectee:MotionDetecteeNode = null;
         detector = _motionSensors.head;
         while(detector)
         {
            motionDetected = false;
            detectee = _motion.head;
            while(detectee)
            {
               if(detector.hitIds.entities.length > 0)
               {
                  if(detected(detector,detectee) && !detector.motionDetection.motionDetected)
                  {
                     motionDetected = true;
                  }
               }
               detectee = detectee.next;
            }
            if(motionDetected != detector.motionDetection.motionDetected)
            {
               detector.motionDetection.motionDetected = motionDetected;
               detector.motionDetection.detected.dispatch(detector.entity,motionDetected);
            }
            detector = detector.next;
         }
      }
      
      private function detected(detector:MotionDetectionNode, detectee:MotionDetecteeNode) : Boolean
      {
         var i:int = 0;
         var hitId:String = null;
         for(i = 0; i < detector.hitIds.entities.length; )
         {
            hitId = detector.hitIds.entities[i];
            if(hitId == detectee.id.id)
            {
               if(Math.abs(detectee.motion.lastVelocity.x) > detector.motionDetection.minVelDectection.x || Math.abs(detectee.motion.lastVelocity.y) > detector.motionDetection.minVelDectection.y)
               {
                  return true;
               }
            }
            i++;
         }
         return false;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this._motion = systemManager.getNodeList(MotionDetecteeNode);
         this._motionSensors = systemManager.getNodeList(MotionDetectionNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(MotionNode);
         systemManager.releaseNodeList(MotionDetectionNode);
         this._motion = null;
         this._motionSensors = null;
      }
   }
}

