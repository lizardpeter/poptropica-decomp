package game.systems.audio
{
   import ash.core.Engine;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitAudioData;
   import game.data.sound.SoundData;
   import game.nodes.audio.HitAudioNode;
   import game.systems.GameSystem;
   
   public class HitAudioSystem extends GameSystem
   {
      
      public function HitAudioSystem()
      {
         super(HitAudioNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(HitAudioNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:HitAudioNode, param2:Number) : void
      {
         var _loc5_:HitAudioData = null;
         var _loc4_:SoundData = null;
         var _loc3_:Boolean = false;
         if(param1.currentHit.hit != null)
         {
            if(param1.hitAudio.active)
            {
               param1.hitAudio.active = false;
               if(param1.hitAudio.hitEntity != param1.currentHit.hit)
               {
                  param1.hitAudio.hitEntity = param1.currentHit.hit;
                  param1.hitAudio.soundData = null;
               }
               if(param1.hitAudio.soundData)
               {
                  if(param1.hitAudio.soundData.action == param1.hitAudio.action)
                  {
                     _loc4_ = param1.hitAudio.soundData;
                  }
                  else
                  {
                     _loc3_ = true;
                  }
               }
               else
               {
                  _loc3_ = true;
               }
               if(_loc3_)
               {
                  _loc5_ = param1.currentHit.hit.get(HitAudioData);
                  if(_loc5_ != null)
                  {
                     if(_loc5_.currentActions != null)
                     {
                        if(_loc5_.currentActions[param1.hitAudio.action] != null)
                        {
                           _loc4_ = _loc5_.currentActions[param1.hitAudio.action];
                        }
                     }
                  }
               }
               if(_loc4_)
               {
                  _loc4_.modifiers = ["effects","velocity","position"];
                  param1.audio.playFromSoundData(_loc4_);
                  param1.hitAudio.soundData = _loc4_;
               }
            }
         }
      }
   }
}

