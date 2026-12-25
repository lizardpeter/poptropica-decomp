package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Id;
   import engine.group.Group;
   import engine.systems.AudioSequenceSystem;
   import engine.systems.PositionalAudioSystem;
   import flash.utils.Dictionary;
   import game.data.sound.SoundParser;
   
   public class AudioGroup extends Group
   {
      
      public static const GROUP_ID:String = "audioGroup";
      
      private var _soundData:Dictionary;
      
      public function AudioGroup()
      {
         super();
         super.id = "audioGroup";
      }
      
      public function setupGroup(param1:Group, param2:XML) : void
      {
         var _loc3_:SoundParser = null;
         if(param2)
         {
            _loc3_ = new SoundParser();
            _soundData = _loc3_.parse(param2);
         }
         param1.addSystem(new PositionalAudioSystem(),70);
         param1.addSystem(new AudioSequenceSystem(),70);
         param1.addChildGroup(this);
      }
      
      public function addAudioToAllEntities() : void
      {
         var _loc1_:Entity = null;
         if(_soundData)
         {
            for(var _loc2_:String in _soundData)
            {
               _loc1_ = super.parent.getEntityById(_loc2_);
               if(_loc1_)
               {
                  addAudioToEntity(_loc1_,_loc2_);
               }
            }
         }
      }
      
      public function addAudioToEntity(param1:Entity, param2:String = null) : void
      {
         var _loc5_:Id = null;
         var _loc3_:Dictionary = null;
         if(param2 == null)
         {
            _loc5_ = param1.get(Id);
            if(_loc5_ != null)
            {
               param2 = _loc5_.id;
            }
         }
         var _loc4_:Audio = param1.get(Audio);
         if(_loc4_ == null)
         {
            _loc4_ = new Audio();
            param1.add(_loc4_);
         }
         if(param2 != null)
         {
            if(_soundData != null)
            {
               _loc3_ = _soundData[param2];
               if(_loc3_ != null)
               {
                  _loc4_.allEventAudio = _loc3_;
                  super.shellApi.setupEventTrigger(_loc4_);
               }
            }
            else
            {
               trace("SoundGroup :: Error : Sound data has not been created.  Call \'create(xml)\' first.");
            }
         }
      }
      
      public function get audioData() : Dictionary
      {
         return _soundData;
      }
   }
}

