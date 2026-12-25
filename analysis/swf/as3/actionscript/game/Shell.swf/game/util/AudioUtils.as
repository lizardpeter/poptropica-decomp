package game.util
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.data.AudioWrapper;
   import engine.group.Group;
   import game.components.entity.Sleep;
   
   public class AudioUtils
   {
      
      public static const GLOBAL_SOUND:String = "globalSound";
      
      public function AudioUtils()
      {
         super();
      }
      
      public static function play(param1:Group, param2:*, param3:Number = 1, param4:Boolean = false, param5:* = null, param6:String = null, param7:Number = NaN) : AudioWrapper
      {
         if(param6 == null)
         {
            param6 = "globalSound";
         }
         var _loc8_:Audio = getAudio(param1,param6);
         return _loc8_.play(param2,param4,param5,param3,param7);
      }
      
      public static function playSoundFromEntity(param1:Entity, param2:String, param3:Number = 500, param4:Number = 0, param5:Number = 1, param6:Function = null, param7:Boolean = false) : void
      {
         var _loc8_:Audio = param1.get(Audio);
         if(_loc8_ == null)
         {
            _loc8_ = new Audio();
            param1.add(_loc8_);
         }
         var _loc9_:AudioRange = param1.get(AudioRange);
         if(_loc9_ == null)
         {
            _loc9_ = new AudioRange(param3,param4,param5,param6);
            param1.add(_loc9_);
         }
         _loc8_.play(param2,param7,["position"]);
      }
      
      public static function stop(param1:Group, param2:* = null, param3:String = null) : void
      {
         if(param3 == null)
         {
            param3 = "globalSound";
         }
         var _loc4_:Audio = getAudio(param1,param3);
         if(param2 != null)
         {
            _loc4_.stop(param2);
         }
         else
         {
            _loc4_.stopAll();
         }
      }
      
      public static function getAudio(param1:Group, param2:String = null) : Audio
      {
         var _loc3_:* = null;
         if(param2 == null)
         {
            param2 = "globalSound";
         }
         var _loc4_:Entity = param1.getEntityById(param2);
         if(_loc4_ == null)
         {
            _loc4_ = createSoundEntity(param2);
            param1.addEntity(_loc4_);
         }
         return _loc4_.get(Audio);
      }
      
      public static function createSoundEntity(param1:String = null, param2:Boolean = true) : Entity
      {
         if(param1 == null)
         {
            param1 = "globalSound";
         }
         var _loc5_:Entity = new Entity();
         var _loc4_:Audio = new Audio();
         var _loc3_:Sleep = new Sleep();
         _loc3_.ignoreOffscreenSleep = true;
         _loc5_.ignoreGroupPause = param2;
         _loc5_.add(new Id(param1));
         _loc5_.add(_loc3_);
         _loc5_.add(_loc4_);
         return _loc5_;
      }
   }
}

