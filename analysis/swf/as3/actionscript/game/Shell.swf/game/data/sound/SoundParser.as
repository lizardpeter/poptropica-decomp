package game.data.sound
{
   import flash.utils.Dictionary;
   import game.util.ArrayUtils;
   import game.util.DataUtils;
   
   public class SoundParser
   {
      
      public static const SCENE_SOUND:String = "sceneSound";
      
      public function SoundParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc6_:String = null;
         var _loc4_:String = null;
         var _loc5_:uint = 0;
         var _loc2_:Dictionary = new Dictionary(true);
         var _loc3_:XMLList = param1.children();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length())
         {
            _loc6_ = DataUtils.getString(_loc3_[_loc5_].attribute("type"));
            _loc4_ = DataUtils.useString(_loc3_[_loc5_].attribute("action"),_loc6_);
            parseSound(_loc3_[_loc5_],_loc2_,_loc6_,_loc4_);
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function parseSound(param1:XML, param2:Dictionary, param3:String, param4:String) : void
      {
         var _loc7_:SoundData = null;
         var _loc8_:uint = 0;
         var _loc5_:XMLList = param1.children();
         var _loc6_:Dictionary = new Dictionary();
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length())
         {
            _loc7_ = parseAsset(_loc5_[_loc8_],param3,param4);
            if(param2[_loc7_.id] == null)
            {
               param2[_loc7_.id] = new Dictionary();
            }
            if(param4 == null)
            {
               param4 = param3;
            }
            if(param2[_loc7_.id][_loc7_.event] == null)
            {
               param2[_loc7_.id][_loc7_.event] = new Dictionary();
            }
            if(param2[_loc7_.id][_loc7_.event][param4] == null)
            {
               param2[_loc7_.id][_loc7_.event][param4] = new Dictionary();
            }
            param2[_loc7_.id][_loc7_.event][param4] = _loc7_;
            _loc8_++;
         }
      }
      
      public function parseAsset(param1:XML, param2:String, param3:String) : SoundData
      {
         var _loc5_:String = "";
         var _loc6_:Boolean = DataUtils.useBoolean(param1.attribute("absoluteUrl"),false);
         var _loc4_:SoundData = new SoundData();
         var _loc7_:String = param1.children()[0];
         if(!_loc6_)
         {
            if(param2 == "effects")
            {
               _loc5_ = "effects/";
            }
            else if(param2 == "ambient")
            {
               _loc5_ = "ambient/";
            }
            else if(param2 == "music")
            {
               _loc5_ = "music/";
            }
         }
         if(_loc7_.indexOf(",") > -1)
         {
            _loc4_.asset = DataUtils.getArray(_loc7_);
            ArrayUtils.addPrefix(_loc4_.asset,_loc5_);
         }
         else if(_loc7_ != "none")
         {
            _loc4_.asset = _loc5_ + DataUtils.getString(_loc7_);
         }
         _loc4_.type = param2;
         _loc4_.action = param3;
         _loc4_.event = DataUtils.getString(param1.attribute("event"));
         _loc4_.triggeredByEvent = DataUtils.getString(param1.attribute("triggeredByEvent"));
         _loc4_.id = DataUtils.useString(param1.attribute("id"),"sceneSound");
         _loc4_.loop = DataUtils.getBoolean(param1.attribute("loop"));
         _loc4_.fade = DataUtils.getBoolean(param1.attribute("fade"));
         _loc4_.exclusiveType = DataUtils.getBoolean(param1.attribute("exclusiveType"));
         _loc4_.exclusive = DataUtils.getBoolean(param1.attribute("exclusive"));
         _loc4_.allowOverlap = DataUtils.useBoolean(param1.attribute("allowOverlap"),true);
         _loc4_.baseVolume = DataUtils.useNumber(param1.attribute("baseVolume"),1);
         _loc4_.absoluteUrl = _loc6_;
         if(!DataUtils.isNull(param1.attribute("modifiers")))
         {
            _loc4_.modifiers = DataUtils.getArray(param1.attribute("modifiers"));
         }
         if(_loc4_.event == null)
         {
            if(_loc4_.triggeredByEvent != null)
            {
               _loc4_.event = _loc4_.triggeredByEvent;
            }
            else
            {
               _loc4_.event = "default";
            }
         }
         return _loc4_;
      }
   }
}

