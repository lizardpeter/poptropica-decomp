package engine.systems
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.data.AudioWrapper;
   import engine.managers.SoundManager;
   import engine.nodes.AudioNode;
   import flash.utils.Dictionary;
   
   public class AudioSystem extends ListIteratingSystem
   {
      
      private var _updateGlobalVolume:Boolean = false;
      
      private var _muted:Boolean = false;
      
      private var _globalVolumeModifiers:Dictionary;
      
      [Inject]
      public var _soundManager:SoundManager;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function AudioSystem()
      {
         super(AudioNode,updateNode,null,nodeRemoved);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:AudioNode = null;
         _loc2_ = nodeList.head;
         while(_loc2_)
         {
            updateNode(_loc2_,param1);
            _loc2_ = _loc2_.next;
         }
         _updateGlobalVolume = false;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _globalVolumeModifiers = new Dictionary();
         _globalVolumeModifiers["ambient"] = _shellApi.profileManager.active.ambientVolume;
         _globalVolumeModifiers["music"] = _shellApi.profileManager.active.musicVolume;
         _globalVolumeModifiers["effects"] = _shellApi.profileManager.active.effectsVolume;
         _updateGlobalVolume = true;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(AudioNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:AudioNode, param2:Number) : void
      {
         if(_muted)
         {
            muteSounds();
         }
         play(param1);
         fade(param1);
         stop(param1);
         updateSounds(param1);
      }
      
      private function nodeRemoved(param1:AudioNode) : void
      {
         var _loc3_:AudioWrapper = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = int(param1.audio._playing.length);
         _loc4_ = _loc2_ - 1;
         while(_loc4_ > -1)
         {
            _loc3_ = param1.audio._playing[_loc4_];
            _loc3_.complete.removeAll();
            if(_loc3_.channel != null)
            {
               _loc3_.channel.stop();
            }
            _loc4_--;
         }
         param1.audio.toPlay = null;
         param1.audio.toStop = null;
         param1.audio.toFade = null;
         param1.audio._playing = null;
         param1.audio._fading = null;
      }
      
      private function updateSounds(param1:AudioNode) : void
      {
         var _loc7_:String = null;
         var _loc5_:AudioWrapper = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.audio._playing.length > 0)
         {
            if(_updateGlobalVolume)
            {
               for(_loc7_ in _globalVolumeModifiers)
               {
                  param1.audio.setVolume(_globalVolumeModifiers[_loc7_],_loc7_);
               }
            }
            _loc2_ = int(param1.audio._playing.length);
            _loc6_ = int(param1.audio._fading.length);
            if(_loc6_ > 0)
            {
               _loc8_ = _loc6_ - 1;
               while(_loc8_ > -1)
               {
                  _loc5_ = param1.audio._fading[_loc8_];
                  _loc3_ = Number(_loc5_.volumeModifiers["fade"]);
                  _loc4_ = _loc5_.fadeTarget - _loc3_;
                  if(Math.abs(_loc4_) > _loc5_.fadeStep)
                  {
                     if(_loc5_.fadeTarget > _loc3_)
                     {
                        param1.audio.setVolume(_loc3_ + _loc5_.fadeStep,"fade",_loc5_.url);
                     }
                     else if(_loc5_.fadeTarget < _loc3_)
                     {
                        param1.audio.setVolume(_loc3_ - _loc5_.fadeStep,"fade",_loc5_.url);
                     }
                  }
                  else
                  {
                     param1.audio.setVolume(_loc5_.fadeTarget,"fade",_loc5_.url);
                     param1.audio._fading.splice(_loc8_,1);
                     if(_loc5_.fadeTarget == 0)
                     {
                        param1.audio.stop(_loc5_.url);
                        stop(param1);
                        if(param1.audio.remove)
                        {
                           param1.entity.group.removeEntity(param1.entity);
                           return;
                        }
                     }
                  }
                  _loc8_--;
               }
            }
            _loc2_ = int(param1.audio._playing.length);
            _loc8_ = _loc2_ - 1;
            while(_loc8_ > -1)
            {
               _loc5_ = param1.audio._playing[_loc8_];
               if(_loc5_.channel != null)
               {
                  if(_loc5_.playbackComplete)
                  {
                     if(!_loc5_.loop)
                     {
                        _loc5_.complete.removeAll();
                        param1.audio._playing.splice(_loc8_,1);
                     }
                  }
               }
               _loc8_--;
            }
         }
      }
      
      private function play(param1:AudioNode) : void
      {
         if(param1.audio.toPlay.length > 0)
         {
            param1.audio.setVolume(_globalVolumeModifiers["ambient"],"ambient");
            param1.audio.setVolume(_globalVolumeModifiers["music"],"music");
            param1.audio.setVolume(_globalVolumeModifiers["effects"],"effects");
            while(param1.audio.toPlay.length > 0)
            {
               playSound(param1.audio,param1.audio.toPlay.pop());
            }
         }
      }
      
      private function fade(param1:AudioNode) : void
      {
         while(param1.audio.toFade.length > 0)
         {
            param1.audio._fading.push(param1.audio.toFade.pop());
         }
      }
      
      private function stop(param1:AudioNode) : void
      {
         var _loc2_:AudioWrapper = null;
         while(param1.audio.toStop.length > 0)
         {
            _loc2_ = param1.audio.toStop.pop();
            _soundManager.stop(_loc2_.url,_loc2_);
            removeWrapper(_loc2_.url,param1.audio._playing);
         }
      }
      
      private function removeWrapper(param1:String, param2:Vector.<AudioWrapper>) : void
      {
         var _loc4_:AudioWrapper = null;
         var _loc5_:int = 0;
         var _loc3_:int = int(param2.length);
         _loc5_ = _loc3_ - 1;
         while(_loc5_ > -1)
         {
            _loc4_ = param2[_loc5_];
            if(_loc4_.url == param1)
            {
               _loc4_.complete.removeAll();
               param2.splice(_loc5_,1);
            }
            _loc5_--;
         }
      }
      
      private function playSound(param1:Audio, param2:AudioWrapper) : AudioWrapper
      {
         var _loc3_:int = 0;
         if(param2.loop)
         {
            _loc3_ = 2147483647;
         }
         _soundManager.play(param2.url,0,_loc3_,param2.transform,param2,param1);
         return param2;
      }
      
      public function getVolume(param1:String) : Number
      {
         var _loc2_:Number = Number(_globalVolumeModifiers[param1]);
         return isNaN(_loc2_) ? NaN : _loc2_;
      }
      
      public function setVolume(param1:Number, param2:String) : void
      {
         _globalVolumeModifiers[param2] = param1;
         _updateGlobalVolume = true;
      }
      
      public function muteSounds() : void
      {
         _muted = true;
         setVolume(0,"music");
         setVolume(0,"ambient");
         setVolume(0,"effects");
      }
      
      public function unMuteSounds() : void
      {
         _muted = false;
         setVolume(_shellApi.profileManager.active.musicVolume,"music");
         setVolume(_shellApi.profileManager.active.ambientVolume,"ambient");
         setVolume(_shellApi.profileManager.active.effectsVolume,"effects");
      }
   }
}

