package game.data.character
{
   import flash.utils.Dictionary;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.SkinPart;
   import game.util.DataUtils;
   import game.util.SkinUtils;
   
   public class LookData
   {
      
      private var _lookAspectDatas:Dictionary;
      
      public var variant:String = "human";
      
      public var id:String;
      
      public function LookData(param1:XML = null)
      {
         super();
         _lookAspectDatas = new Dictionary();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function applyAspect(param1:LookAspectData) : void
      {
         if(param1)
         {
            if(DataUtils.isValidStringOrNumber(param1.value))
            {
               _lookAspectDatas[param1.id] = param1;
            }
         }
      }
      
      public function getAspect(param1:String) : LookAspectData
      {
         return _lookAspectDatas[param1] as LookAspectData;
      }
      
      public function getValue(param1:String) : *
      {
         var _loc2_:LookAspectData = getAspect(param1);
         if(_loc2_ != null)
         {
            return _loc2_.value;
         }
         return null;
      }
      
      public function setValue(param1:String, param2:*) : void
      {
         var _loc3_:LookAspectData = getAspect(param1);
         if(_loc3_ != null)
         {
            if(DataUtils.isValidStringOrNumber(param2))
            {
               _loc3_.value = param2;
            }
         }
         else
         {
            applyAspect(new LookAspectData(param1,param2));
         }
      }
      
      public function fillValue(param1:String, param2:*) : void
      {
         var _loc3_:LookAspectData = getAspect(param1);
         if(_loc3_ == null)
         {
            applyAspect(new LookAspectData(param1,param2));
         }
      }
      
      public function applyLook(param1:String = "", param2:Number = NaN, param3:Number = NaN, param4:String = "", param5:String = "", param6:String = "", param7:String = "", param8:String = "", param9:String = "", param10:String = "", param11:String = "", param12:String = "", param13:String = "", param14:String = "", param15:String = "", param16:String = "") : void
      {
         if(DataUtils.validString(param1))
         {
            applyAspect(new LookAspectData("gender",DataUtils.getString(param1)));
         }
         if(!isNaN(param2))
         {
            applyAspect(new LookAspectData("skinColor",param2));
         }
         if(!isNaN(param3))
         {
            applyAspect(new LookAspectData("hairColor",param3));
         }
         if(DataUtils.validString(param4))
         {
            applyAspect(new LookAspectData("eyeState",DataUtils.getString(param4)));
         }
         if(param5 != "")
         {
            applyAspect(new LookAspectData("marks",DataUtils.getString(param5)));
         }
         if(param6 != "")
         {
            applyAspect(new LookAspectData("mouth",DataUtils.getString(param6)));
         }
         if(param7 != "")
         {
            applyAspect(new LookAspectData("facial",DataUtils.getString(param7)));
         }
         if(param8 != "")
         {
            applyAspect(new LookAspectData("hair",DataUtils.getString(param8)));
         }
         if(param9 != "")
         {
            applyAspect(new LookAspectData("pants",DataUtils.getString(param9)));
         }
         if(param10 != "")
         {
            applyAspect(new LookAspectData("shirt",DataUtils.getString(param10)));
         }
         if(param11 != "")
         {
            applyAspect(new LookAspectData("overpants",DataUtils.getString(param11)));
         }
         if(param12 != "")
         {
            applyAspect(new LookAspectData("overshirt",DataUtils.getString(param12)));
         }
         if(param13 != "")
         {
            applyAspect(new LookAspectData("item",DataUtils.getString(param13)));
         }
         if(param14 != "")
         {
            applyAspect(new LookAspectData("pack",DataUtils.getString(param14)));
         }
         if(param15 != "")
         {
            applyAspect(new LookAspectData("eyes",DataUtils.getString(param15)));
         }
         if(param16 != "")
         {
            applyAspect(new LookAspectData("item2",DataUtils.getString(param16)));
         }
      }
      
      public function emptyAllFill() : void
      {
         fillValue("marks","empty");
         fillValue("facial","empty");
         fillValue("overpants","empty");
         fillValue("overshirt","empty");
         fillValue("item","empty");
         fillValue("pack","empty");
         fillValue("item2","empty");
      }
      
      public function applyBaseLook(param1:LookData) : void
      {
         applyAspect(param1.getAspect("gender"));
         fillValue("skinColor",param1.getValue("skinColor"));
         fillValue("hairColor",param1.getValue("hairColor"));
         fillValue("mouth",param1.getValue("mouth"));
         fillValue("shirt",param1.getValue("shirt"));
         fillValue("pants",param1.getValue("pants"));
         fillValue("hair",param1.getValue("hair"));
         fillValue("eyes",param1.getValue("eyes"));
      }
      
      public function applySkin(param1:Skin, param2:Boolean = true) : void
      {
         var _loc3_:SkinPart = null;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc4_:uint = SkinUtils.LOOK_ASPECTS.length;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = SkinUtils.LOOK_ASPECTS[_loc5_];
            _loc3_ = param1.getSkinPart(_loc6_);
            if(_loc3_)
            {
               if(param2)
               {
                  applyAspect(new LookAspectData(_loc6_,_loc3_.permanent));
               }
               else
               {
                  applyAspect(new LookAspectData(_loc6_,_loc3_.value));
               }
            }
            _loc5_++;
         }
      }
      
      public function duplicate() : LookData
      {
         var _loc1_:LookData = new LookData();
         _loc1_.fill(this);
         _loc1_.variant = variant;
         return _loc1_;
      }
      
      public function merge(param1:LookData) : LookData
      {
         var _loc2_:LookAspectData = null;
         if(param1)
         {
            for each(var _loc3_:LookAspectData in param1._lookAspectDatas)
            {
               _loc2_ = getAspect(_loc3_.id);
               if(_loc2_ == null)
               {
                  applyAspect(_loc3_.duplicate());
               }
               else
               {
                  _loc2_.value = _loc3_.value;
               }
            }
         }
         return this;
      }
      
      public function fill(param1:LookData) : void
      {
         for each(var _loc2_:LookAspectData in param1._lookAspectDatas)
         {
            if(getAspect(_loc2_.id) == null)
            {
               applyAspect(_loc2_.duplicate());
            }
         }
      }
      
      public function remove(param1:LookData) : void
      {
         for each(var _loc2_:LookAspectData in param1._lookAspectDatas)
         {
            if(getAspect(_loc2_.id) != null)
            {
               _loc2_.value = "empty";
            }
         }
      }
      
      public function removeLookAspect(param1:String, param2:*, param3:Boolean = true) : Boolean
      {
         var _loc4_:LookAspectData = getAspect(param1);
         if(getAspect(param1) != null)
         {
            if(_loc4_.value == param2)
            {
               if(param3)
               {
                  _loc4_.value = SkinUtils.getDefaultPart(param1);
               }
               else
               {
                  _loc4_.value = "empty";
               }
               return true;
            }
         }
         return false;
      }
      
      public function fillWithEmpty() : void
      {
         var _loc2_:String = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < SkinUtils.LOOK_ASPECTS.length)
         {
            _loc2_ = SkinUtils.LOOK_ASPECTS[_loc1_];
            if(getAspect(_loc2_) == null)
            {
               applyAspect(new LookAspectData(_loc2_,"empty"));
            }
            _loc1_++;
         }
      }
      
      private function parse(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         if(param1.hasOwnProperty("gender"))
         {
            applyAspect(new LookAspectData("gender",DataUtils.getString(param1.gender)));
         }
         if(param1.hasOwnProperty("skinColor"))
         {
            applyAspect(new LookAspectData("skinColor",DataUtils.getNumber(param1.skinColor)));
         }
         if(param1.hasOwnProperty("hairColor"))
         {
            applyAspect(new LookAspectData("hairColor",DataUtils.getNumber(param1.hairColor)));
         }
         if(param1.hasOwnProperty("eyeState"))
         {
            applyAspect(new LookAspectData("eyeState",DataUtils.getString(param1.eyeState)));
         }
         if(param1.hasOwnProperty("eyes"))
         {
            applyAspect(new LookAspectData("eyes",DataUtils.getString(param1.eyes)));
         }
         if(param1.hasOwnProperty("marks"))
         {
            applyAspect(new LookAspectData("marks",DataUtils.getString(param1.marks)));
         }
         if(param1.hasOwnProperty("mouth"))
         {
            applyAspect(new LookAspectData("mouth",DataUtils.getString(param1.mouth)));
         }
         if(param1.hasOwnProperty("facial"))
         {
            applyAspect(new LookAspectData("facial",DataUtils.getString(param1.facial)));
         }
         if(param1.hasOwnProperty("hair"))
         {
            applyAspect(new LookAspectData("hair",DataUtils.getString(param1.hair)));
         }
         if(param1.hasOwnProperty("pants"))
         {
            applyAspect(new LookAspectData("pants",DataUtils.getString(param1.pants)));
         }
         if(param1.hasOwnProperty("shirt"))
         {
            applyAspect(new LookAspectData("shirt",DataUtils.getString(param1.shirt)));
         }
         if(param1.hasOwnProperty("overpants"))
         {
            applyAspect(new LookAspectData("overpants",DataUtils.getString(param1.overpants)));
         }
         if(param1.hasOwnProperty("overshirt"))
         {
            applyAspect(new LookAspectData("overshirt",DataUtils.getString(param1.overshirt)));
         }
         if(param1.hasOwnProperty("item"))
         {
            applyAspect(new LookAspectData("item",DataUtils.getString(param1.item)));
         }
         if(param1.hasOwnProperty("item2"))
         {
            applyAspect(new LookAspectData("item2",DataUtils.getString(param1.item2)));
         }
         if(param1.hasOwnProperty("pack"))
         {
            applyAspect(new LookAspectData("pack",DataUtils.getString(param1.pack)));
         }
      }
      
      public function toString() : String
      {
         var _loc1_:String = "\n";
         for each(var _loc2_:LookAspectData in _lookAspectDatas)
         {
            _loc1_ += _loc2_.id + ": " + _loc2_.value + "\n";
         }
         return _loc1_;
      }
      
      public function get lookAspects() : Dictionary
      {
         return _lookAspectDatas;
      }
   }
}

