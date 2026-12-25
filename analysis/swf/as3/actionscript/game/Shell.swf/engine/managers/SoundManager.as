package engine.managers
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import engine.components.Audio;
   import engine.data.AudioWrapper;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class SoundManager extends Manager
   {
      
      public static const MUTE_MIXER:Boolean = true;
      
      public static const UNMUTE_MIXER:Boolean = false;
      
      public static const STANDARD_BUTTON_CLICK_FILE:String = "ui_button_click.mp3";
      
      public static const STANDARD_CLOSE_CANCEL_FILE:String = "ui_close_cancel.mp3";
      
      public static const SOUND_PATH:String = "sound/";
      
      public static const AMBIENT_PATH:String = "ambient/";
      
      public static const MUSIC_PATH:String = "music/";
      
      public static const EFFECTS_PATH:String = "effects/";
      
      public static const SPEECH_PATH:String = "speech/";
      
      private var oldMixerVolume:Number;
      
      public var soundLoaded:Signal = new Signal(String);
      
      private var _cache:Dictionary = new Dictionary();
      
      public function SoundManager()
      {
         super();
         oldMixerVolume = SoundMixer.soundTransform.volume;
      }
      
      public function get mixerTransform() : SoundTransform
      {
         return SoundMixer.soundTransform;
      }
      
      public function get mixerVolume() : Number
      {
         return SoundMixer.soundTransform.volume;
      }
      
      public function set mixerVolume(param1:Number) : void
      {
         param1 = Math.max(0,Math.min(param1,1));
         oldMixerVolume = SoundMixer.soundTransform.volume;
         var _loc2_:SoundTransform = SoundMixer.soundTransform;
         _loc2_.volume = param1;
         SoundMixer.soundTransform = _loc2_;
      }
      
      public function muteMixer(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true == param1;
         var _loc3_:Number = _loc2_ ? 0 : oldMixerVolume;
         mixerVolume = _loc3_;
      }
      
      public function playLibrarySound(param1:String, param2:Number = NaN) : void
      {
         if(isNaN(param2))
         {
            param2 = 1;
         }
         var _loc3_:SoundTransform = new SoundTransform(param2);
         play(param1,0,0,_loc3_);
      }
      
      public function preheatUISounds() : void
      {
         playLibrarySound("effects/" + "ui_button_click.mp3",0);
         playLibrarySound("effects/" + "ui_close_cancel.mp3",0);
      }
      
      public function play(param1:String, param2:Number = 0, param3:int = 0, param4:SoundTransform = null, param5:AudioWrapper = null, param6:Audio = null) : void
      {
         var _loc7_:String = null;
         var _loc11_:Object = null;
         var _loc8_:FileManager = null;
         var _loc9_:Sound = null;
         var _loc10_:SoundChannel = null;
         if(!DataUtils.isNull(param1))
         {
            _loc7_ = "sound/" + param1;
            _loc11_ = _cache[param1];
            if(_loc11_ == null)
            {
               _loc8_ = this.shellApi.getManager(FileManager) as FileManager;
               _loc8_.loadFile(_loc8_.contentPrefix + _loc7_,loaded,[param1,param2,param3,param4,param5,param6]);
            }
            else
            {
               _loc9_ = _loc11_.sound;
               _loc10_ = _loc9_.play(param2,param3,param4);
               if(param5 != null && _loc10_ != null)
               {
                  setupWrapper(param5,_loc9_,_loc10_,param6);
               }
            }
         }
      }
      
      public function cache(param1:String, param2:Boolean = false) : void
      {
         var _loc6_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:FileManager = null;
         if(!DataUtils.isNull(param1))
         {
            _loc6_ = _cache[param1];
            if(_loc6_ == null)
            {
               _loc3_ = "sound/" + param1;
               if(param2)
               {
                  _loc4_ = AppConfig.assetHost;
               }
               _loc5_ = this.shellApi.getManager(FileManager) as FileManager;
               _loc5_.loadFile(_loc5_.contentPrefix + _loc3_,addToCache,[param1],null,_loc4_);
            }
         }
      }
      
      public function stop(param1:String, param2:AudioWrapper = null) : void
      {
         if(_cache != null)
         {
            if(param2 != null)
            {
               param2.channel.stop();
            }
         }
      }
      
      public function clearSoundCache() : void
      {
         for each(var _loc1_:Object in _cache)
         {
            _loc1_.sound = null;
            _cache[_loc1_.id] = null;
            delete _cache[_loc1_.id];
         }
      }
      
      override protected function construct() : void
      {
         this.preheatUISounds();
         super.construct();
      }
      
      override protected function destroy() : void
      {
         soundLoaded.removeAll();
         clearSoundCache();
         super.destroy();
      }
      
      private function loaded(param1:Sound, param2:String, param3:Number = 0, param4:int = 0, param5:SoundTransform = null, param6:AudioWrapper = null, param7:Audio = null) : void
      {
         var _loc8_:SoundChannel = null;
         if(param1 != null)
         {
            _loc8_ = param1.play(param3,param4,param5);
            if(param6 != null && _loc8_ != null)
            {
               setupWrapper(param6,param1,_loc8_,param7);
            }
            addToCache(param1,param2);
            this.soundLoaded.dispatch(param2);
         }
         else
         {
            trace("SoundManager :: Error : Sound is null");
         }
      }
      
      private function setupWrapper(param1:AudioWrapper, param2:Sound, param3:SoundChannel, param4:Audio = null) : void
      {
         param1.sound = param2;
         param1.channel = param3;
         param1.playbackComplete = false;
         if(param1.playbackCompleted == null)
         {
            param1.playbackCompleted = new NativeSignal(param1.channel,"soundComplete",Event);
            param1.playbackCompleted.addOnce(param1.handlePlaybackComplete);
         }
         if(param4 != null)
         {
            param4.addToPlaying(param1);
         }
      }
      
      private function addToCache(param1:Sound, param2:String) : void
      {
         var _loc3_:Object = null;
         if(param1 != null)
         {
            _loc3_ = {};
            _loc3_.sound = param1;
            _loc3_.id = param2;
            _cache[param2] = _loc3_;
         }
         else
         {
            trace("SoundManager :: Error : Sound is null");
         }
      }
   }
}

