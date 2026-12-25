package game.scene
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.components.Id;
   import engine.data.AudioWrapper;
   import engine.group.Group;
   import engine.systems.AudioSystem;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.data.sound.SoundData;
   import game.data.sound.SoundParser;
   
   public class SceneSound
   {
      
      public static const SCENE_SOUND:String = "sceneSound";
      
      private var _audioComponent:Audio;
      
      private var FADE_STEP:Number;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function SceneSound()
      {
         super();
      }
      
      public function initScene(param1:XML, param2:Group) : void
      {
         var _loc3_:Dictionary = null;
         var _loc4_:SoundParser = null;
         param2.addSystem(new AudioSystem(),70);
         if(param1 != null)
         {
            _loc4_ = new SoundParser();
            _loc3_ = _loc4_.parse(param1);
         }
         setupAudio(_loc3_,param2);
      }
      
      public function exitScene() : void
      {
         storeAudio();
      }
      
      private function storeAudio() : void
      {
         var _loc3_:* = null;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Audio = null;
         var _loc4_:Audio = _audioComponent;
         if(_loc4_ != null)
         {
            _loc2_ = new Audio();
            _loc2_._playing = _loc4_._playing.slice();
            _loc4_._playing.length = 0;
            _loc2_.allEventAudio = _loc4_.allEventAudio;
            _shellApi.setupEventTrigger(_loc2_);
            _audioComponent = _loc2_;
         }
      }
      
      private function setupAudio(param1:Dictionary, param2:Group) : void
      {
         var _loc11_:Entity = null;
         var _loc9_:Audio = null;
         var _loc7_:Sleep = null;
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc12_:Audio = null;
         var _loc8_:int = 0;
         var _loc6_:AudioWrapper = null;
         var _loc3_:SoundData = null;
         var _loc10_:SoundData = null;
         var _loc13_:int = 0;
         if(param1 != null)
         {
            if(param1["sceneSound"] != null)
            {
               _loc11_ = param2.getEntityById("sceneSound");
               _loc9_ = new Audio();
               _loc7_ = new Sleep();
               _loc7_.ignoreOffscreenSleep = true;
               _loc5_ = false;
               _loc4_ = false;
               _loc9_.allEventAudio = param1["sceneSound"];
               _shellApi.setupEventTrigger(_loc9_);
               if(_loc11_ == null)
               {
                  _loc11_ = new Entity();
                  _loc11_.add(new Id("sceneSound"));
                  _loc11_.add(_loc7_);
                  param2.addEntity(_loc11_);
               }
               _loc11_.ignoreGroupPause = true;
               _loc12_ = _audioComponent;
               if(_loc12_ != null)
               {
                  if(_loc12_._playing)
                  {
                     _loc8_ = int(_loc12_._playing.length);
                     _loc3_ = _loc9_.currentActions["music"];
                     _loc10_ = _loc9_.currentActions["ambient"];
                     _loc13_ = _loc8_ - 1;
                     while(_loc13_ > -1)
                     {
                        _loc6_ = _loc12_._playing[_loc13_];
                        if(_loc3_ != null)
                        {
                           if(_loc6_.url == _loc3_.asset)
                           {
                              _loc12_._playing.splice(_loc13_,1);
                              _loc9_._playing.push(_loc6_);
                              if(_loc6_.volumeModifiers["base"] != _loc3_.baseVolume)
                              {
                                 _loc9_.setVolume(_loc3_.baseVolume,"base",_loc3_.asset);
                              }
                              _loc5_ = true;
                           }
                        }
                        if(_loc10_ != null)
                        {
                           if(_loc6_.url == _loc10_.asset)
                           {
                              _loc12_._playing.splice(_loc13_,1);
                              _loc9_._playing.push(_loc6_);
                              if(_loc6_.volumeModifiers["base"] != _loc10_.baseVolume)
                              {
                                 _loc9_.setVolume(_loc10_.baseVolume,"base",_loc10_.asset);
                              }
                              _loc4_ = true;
                           }
                        }
                        _loc13_--;
                     }
                     fadeOutAudio(param2);
                  }
               }
               if(!_loc5_)
               {
                  _loc9_.playCurrentAction("music");
               }
               if(!_loc4_)
               {
                  _loc9_.playCurrentAction("ambient");
               }
               _audioComponent = _loc9_;
               _loc11_.add(_audioComponent);
               return;
            }
         }
         fadeOutAudio(param2);
         _audioComponent = null;
      }
      
      private function fadeOutAudio(param1:Group) : void
      {
         var _loc3_:Entity = null;
         var _loc2_:Sleep = null;
         var _loc4_:Audio = _audioComponent;
         if(_loc4_ != null)
         {
            if(_loc4_._playing != null)
            {
               if(_loc4_._playing.length > 0)
               {
                  _loc3_ = new Entity();
                  _loc2_ = new Sleep();
                  _loc2_.ignoreOffscreenSleep = true;
                  _loc3_.ignoreGroupPause = true;
                  _loc3_.add(_loc2_);
                  _loc3_.add(new Id("old_ sceneSound"));
                  param1.addEntity(_loc3_);
                  _loc3_.add(_loc4_);
                  _loc4_.fadeAll(0);
                  _loc4_.remove = true;
               }
            }
         }
      }
   }
}

