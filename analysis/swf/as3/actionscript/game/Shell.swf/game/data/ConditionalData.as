package game.data
{
   import game.util.DataUtils;
   
   public class ConditionalData
   {
      
      public static const IN_ISLAND:String = "inIsland";
      
      public static const IN_SCENE:String = "inScene";
      
      public static const CHECK_EVENTS:String = "checkEvents";
      
      public static const HAS_ABILITY:String = "hasAbility";
      
      public static const HAS_PART:String = "hasPart";
      
      public static const HAS_LOOK:String = "hasLook";
      
      public static const USED_ITEM:String = "usedItem";
      
      public static const CHECK_TRIBE:String = "checkTribe";
      
      public static const CHECK_USER_FIELD:String = "checkUserField";
      
      public static const CHECK_IF_MOBILE:String = "checkIfMobile";
      
      public static const CHECK_GENDER:String = "checkGender";
      
      public static const CHECK_LANGUAGE:String = "checkLanguage";
      
      public var id:String;
      
      public var type:String;
      
      public var isTrue:Boolean = false;
      
      public var paramList:ParamList;
      
      public var value:*;
      
      public function ConditionalData(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         this.id = DataUtils.getString(param1.attribute("id"));
         this.isTrue = DataUtils.getBoolean(param1.attribute("isTrue"));
         this.type = DataUtils.getString(param1.attribute("type"));
         if(!DataUtils.validString(id) && DataUtils.validString(type))
         {
            id = type;
         }
         if(param1.hasOwnProperty("parameters"))
         {
            paramList = new ParamList(XML(param1.parameters));
         }
      }
      
      public function duplicate() : ConditionalData
      {
         var _loc1_:ConditionalData = new ConditionalData();
         _loc1_.id = id;
         _loc1_.type = type;
         _loc1_.isTrue = isTrue;
         _loc1_.value = value;
         _loc1_.paramList = paramList.duplicate();
         return _loc1_;
      }
   }
}

