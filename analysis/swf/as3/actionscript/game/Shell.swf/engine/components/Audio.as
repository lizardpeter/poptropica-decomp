package engine.components
{
   import ash.core.Component;
   import engine.data.AudioWrapper;
   import flash.media.SoundTransform;
   import flash.utils.Dictionary;
   import game.data.sound.SoundData;
   import game.util.ArrayUtils;
   
   public class Audio extends Component
   {
      
      public var toPlay:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
      
      public var toStop:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
      
      public var toFade:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
      
      public var remove:Boolean = false;
      
      public var allEventAudio:Dictionary;
      
      public var currentActions:Dictionary = new Dictionary();
      
      public var _playing:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
      
      public var _fading:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
      
      private var _defaultFadeStep:Number;
      
      public function Audio()
      {
         super();
         this.defaultFadeTime = 1;
      }
      
      public function stop(param1:String, param2:String = null) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:AudioWrapper = null;
         var _loc6_:Vector.<AudioWrapper> = getAllWrappersOfUrl(param1,this._playing);
         _loc6_ = _loc6_.concat(getAllWrappersOfUrl(param1,this._fading));
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc7_ = _loc6_[_loc5_];
            if(param2 == null || _loc7_.volumeModifiers[param2] != null)
            {
               _loc7_.loop = false;
               this.toStop.push(_loc7_);
               _loc4_ = int(this.toPlay.length);
               _loc3_ = _loc4_ - 1;
               while(_loc3_ > -1)
               {
                  if(this.toPlay[_loc3_] == _loc7_)
                  {
                     this.toPlay.splice(_loc3_,1);
                     break;
                  }
                  _loc3_--;
               }
               _loc4_ = int(this.toFade.length);
               _loc3_ = _loc4_ - 1;
               while(_loc3_ > -1)
               {
                  if(this.toFade[_loc3_] == _loc7_)
                  {
                     this.toFade.splice(_loc3_,1);
                     break;
                  }
                  _loc3_--;
               }
            }
            _loc5_++;
         }
      }
      
      public function play(param1:*, param2:Boolean = false, param3:* = null, param4:Number = 1, param5:Number = NaN) : AudioWrapper
      {
         var _loc6_:AudioWrapper = createAudioWrapper(getAsset(param1),param2,param3,param4,param5);
         toPlay.push(_loc6_);
         return _loc6_;
      }
      
      public function fade(param1:String, param2:Number, param3:Number = NaN, param4:Number = NaN, param5:String = null) : void
      {
         var _loc8_:AudioWrapper = null;
         var _loc9_:uint = 0;
         if(isNaN(param3))
         {
            param3 = _defaultFadeStep;
         }
         var _loc6_:Vector.<AudioWrapper> = this._playing.concat(this.toPlay);
         var _loc7_:Vector.<AudioWrapper> = getAllWrappersOfUrl(param1,_loc6_);
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc8_ = _loc7_[_loc9_];
            if(param5 == null || _loc8_.volumeModifiers[param5] != null)
            {
               if(!isNaN(param4))
               {
                  _loc8_.volumeModifiers["fade"] = param4;
               }
               else if(_loc8_.volumeModifiers["fade"] == null)
               {
                  _loc8_.volumeModifiers["fade"] = 1;
               }
               _loc8_.fadeTarget = param2;
               _loc8_.fadeStep = param3;
               toFade.push(_loc8_);
            }
            _loc9_++;
         }
      }
      
      public function isPlaying(param1:String) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc2_:Vector.<AudioWrapper> = this._playing.concat(this.toPlay);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].url.indexOf(param1) > -1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function setVolume(param1:Number, param2:String = null, param3:String = null) : void
      {
         var _loc5_:AudioWrapper = null;
         var _loc4_:Vector.<AudioWrapper> = undefined;
         var _loc6_:uint = 0;
         if(param2 == null)
         {
            param2 = "base";
         }
         if(param3 == null)
         {
            _loc4_ = this._playing.concat(this.toPlay);
         }
         else
         {
            _loc4_ = getAllWrappersOfUrl(param3,this._playing.concat(this.toPlay));
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            if(_loc5_.volumeModifiers[param2] != null)
            {
               if(param3 != null && param3 == _loc5_.url || param3 == null)
               {
                  if(_loc5_.volumeModifiers[param2] != param1)
                  {
                     _loc5_.volumeModifiers[param2] = param1;
                     updateVolume(_loc5_);
                  }
               }
            }
            _loc6_++;
         }
      }
      
      public function setPosition(param1:Number, param2:Number, param3:String = null) : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:AudioWrapper = null;
         var _loc5_:Vector.<AudioWrapper> = undefined;
         var _loc8_:uint = 0;
         var _loc6_:Number = 1;
         if(param3 == null)
         {
            _loc5_ = this._playing.concat(this.toPlay);
         }
         else
         {
            _loc5_ = getAllWrappersOfUrl(param3,this._playing.concat(this.toPlay));
         }
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = _loc5_[_loc8_];
            if(_loc7_.volumeModifiers["position"] != null)
            {
               if(param3 != null && param3 == _loc7_.url || param3 == null)
               {
                  _loc7_.volumeModifiers["position"] = param1;
                  _loc6_ = 1;
                  for each(_loc4_ in _loc7_.volumeModifiers)
                  {
                     _loc6_ *= _loc4_;
                  }
                  _loc7_.transform.volume = _loc6_;
                  _loc7_.transform.pan = param2;
                  if(_loc7_.channel != null)
                  {
                     _loc7_.channel.soundTransform = _loc7_.transform;
                  }
               }
            }
            _loc8_++;
         }
      }
      
      public function stopAll(param1:String = null) : void
      {
         var _loc2_:AudioWrapper = null;
         var _loc3_:uint = 0;
         _loc3_ = 0;
         while(_loc3_ < this._playing.length)
         {
            _loc2_ = this._playing[_loc3_];
            stop(_loc2_.url,param1);
            _loc3_++;
         }
      }
      
      public function fadeAll(param1:Number, param2:Number = NaN, param3:Number = 1, param4:String = null) : void
      {
         var _loc5_:AudioWrapper = null;
         var _loc6_:uint = 0;
         if(isNaN(param2))
         {
            param2 = _defaultFadeStep;
         }
         _loc6_ = 0;
         while(_loc6_ < this._playing.length)
         {
            _loc5_ = this._playing[_loc6_];
            fade(_loc5_.url,param1,param2,param3,param4);
            _loc6_++;
         }
      }
      
      public function eventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         var _loc5_:Dictionary = null;
         var _loc8_:SoundData = null;
         if(this.allEventAudio != null)
         {
            _loc5_ = this.allEventAudio[param1];
            if(_loc5_ != null)
            {
               if(param2)
               {
                  for(var _loc6_:String in _loc5_)
                  {
                     if(param4 == null || param4 == this.currentActions[_loc6_].event)
                     {
                        this.currentActions[_loc6_] = _loc5_[_loc6_];
                     }
                  }
               }
               if(!param3 && param4 == null)
               {
                  for(var _loc7_:String in _loc5_)
                  {
                     _loc8_ = this.currentActions[_loc7_];
                     if(_loc8_.triggeredByEvent == param1)
                     {
                        playFromSoundData(_loc8_);
                     }
                  }
               }
            }
         }
      }
      
      public function getEventAudio(param1:String) : *
      {
         if(this.allEventAudio != null)
         {
            return this.allEventAudio[param1];
         }
         return null;
      }
      
      public function addToPlaying(param1:AudioWrapper) : void
      {
         if(_playing)
         {
            _playing.push(param1);
            updateVolume(param1);
         }
      }
      
      public function playCurrentAction(param1:String) : AudioWrapper
      {
         if(this.currentActions[param1] != null)
         {
            return playFromSoundData(this.currentActions[param1]);
         }
         return null;
      }
      
      public function stopActionAudio(param1:String) : void
      {
         stop(SoundData(this.currentActions[param1]).asset);
      }
      
      public function fadeActionAudio(param1:String, param2:Number = 0) : void
      {
         this.fade(SoundData(this.currentActions[param1]).asset,param2);
      }
      
      public function playFromSoundData(param1:SoundData) : AudioWrapper
      {
         var _loc2_:Vector.<AudioWrapper> = undefined;
         var _loc5_:Array = null;
         var _loc3_:AudioWrapper = null;
         var _loc4_:String = getAsset(param1.asset);
         if(_loc4_ != null)
         {
            if(param1.exclusive || param1.exclusiveType || !param1.allowOverlap)
            {
               _loc2_ = getAllWrappersOfUrl(_loc4_,this._playing);
               _loc2_ = _loc2_.concat(getAllWrappersOfUrl(_loc4_,this.toPlay));
               if(_loc2_.length > 0)
               {
                  return null;
               }
            }
            if(param1.exclusive)
            {
               fadeAll(0,_defaultFadeStep);
            }
            else if(param1.exclusiveType)
            {
               fadeAll(0,_defaultFadeStep,1,param1.type);
            }
            _loc5_ = [param1.type];
            if(param1.modifiers != null)
            {
               _loc5_ = param1.modifiers;
            }
            _loc3_ = play(_loc4_,param1.loop,_loc5_,param1.baseVolume);
            if(param1.fade)
            {
               fade(_loc4_,1,_defaultFadeStep,0);
            }
            return _loc3_;
         }
         return null;
      }
      
      public function set defaultFadeTime(param1:Number) : void
      {
         _defaultFadeStep = 1 / (param1 * 60);
      }
      
      private function getAsset(param1:*) : String
      {
         var _loc2_:String = null;
         if(typeof param1 == "object")
         {
            _loc2_ = ArrayUtils.getRandomElement(param1);
         }
         else
         {
            _loc2_ = param1;
         }
         return _loc2_;
      }
      
      private function getWrapper(param1:String, param2:Vector.<AudioWrapper>) : AudioWrapper
      {
         var _loc3_:uint = 0;
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_].url.indexOf(param1) > -1)
            {
               return param2[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      private function getAllWrappersOfUrl(param1:String, param2:Vector.<AudioWrapper>) : Vector.<AudioWrapper>
      {
         var _loc4_:uint = 0;
         var _loc3_:Vector.<AudioWrapper> = new Vector.<AudioWrapper>();
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            if(param2[_loc4_].url.indexOf(param1) > -1)
            {
               _loc3_.push(param2[_loc4_]);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function updateVolume(param1:AudioWrapper) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = 1;
         for each(_loc2_ in param1.volumeModifiers)
         {
            _loc3_ *= _loc2_;
         }
         if(!isNaN(param1.overrideVolume))
         {
            param1.transform.volume = param1.overrideVolume;
         }
         else
         {
            param1.transform.volume = _loc3_;
         }
         if(param1.channel != null)
         {
            param1.channel.soundTransform = param1.transform;
         }
      }
      
      private function createAudioWrapper(param1:String, param2:Boolean = false, param3:* = null, param4:Number = 1, param5:Number = NaN) : AudioWrapper
      {
         var _loc7_:uint = 0;
         var _loc6_:AudioWrapper = new AudioWrapper();
         _loc6_.loop = param2;
         _loc6_.volumeModifiers = new Dictionary();
         _loc6_.volumeModifiers["base"] = param4;
         _loc6_.overrideVolume = param5;
         if(param3 != null)
         {
            if(typeof param3 == "string")
            {
               _loc6_.volumeModifiers[param3] = 1;
            }
            else if(typeof param3 == "object")
            {
               _loc7_ = 0;
               while(_loc7_ < param3.length)
               {
                  _loc6_.volumeModifiers[param3[_loc7_]] = 1;
                  _loc7_++;
               }
            }
         }
         if(_loc6_.volumeModifiers["music"] == null && _loc6_.volumeModifiers["ambient"] == null && _loc6_.volumeModifiers["effects"] == null)
         {
            if(param1.indexOf("music") > -1)
            {
               _loc6_.volumeModifiers["music"] = 1;
            }
            else if(param1.indexOf("ambient") > -1)
            {
               _loc6_.volumeModifiers["ambient"] = 1;
            }
            else if(param1.indexOf("effects") > -1)
            {
               _loc6_.volumeModifiers["effects"] = 1;
            }
         }
         _loc6_.transform = new SoundTransform();
         _loc6_.url = param1;
         return _loc6_;
      }
   }
}

