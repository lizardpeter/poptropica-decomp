package game.data.ui.card
{
   import game.data.ConditionalData;
   import game.data.ParamList;
   import game.util.DataUtils;
   
   public class CardAction
   {
      
      public var type:String;
      
      public var params:ParamList;
      
      public var conditional:ConditionalData;
      
      public var tracking:String;
      
      public var blockInventoryClose:Boolean = false;
      
      public const TRACK:String = "track";
      
      public const TRIGGER_EVENT:String = "triggerEvent";
      
      public const REMOVE_EVENT:String = "removeEvent";
      
      public const SET_USER_FIELD:String = "setUserField";
      
      public const REMOVE_ITEM:String = "removeItem";
      
      public const SHOW_ITEM:String = "showItem";
      
      public const GET_ITEM:String = "getItem";
      
      public const GO_TO_URL:String = "gotoUrl";
      
      public const COSTUMIZE:String = "costumize";
      
      public const OPEN_POPUP:String = "openPopup";
      
      public const OPEN_VIDEO_POPUP:String = "openVideoPopup";
      
      public const LOAD_SCENE:String = "loadScene";
      
      public const LOAD_AS2SCENE:String = "loadAS2Scene";
      
      public const APPLY_LOOK:String = "applyLook";
      
      public const APPLY_LOOK_NPC:String = "applyLookNPC";
      
      public const REMOVE_LOOK:String = "removeLook";
      
      public const ACTIVATE_POWER:String = "activatePower";
      
      public const DEACTIVATE_POWER:String = "deactivatePower";
      
      public const ADD_GROUP:String = "addGroup";
      
      public const PRINT_POSTER:String = "printPoster";
      
      public const PLAY_SOUND:String = "playSound";
      
      public function CardAction(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         this.type = DataUtils.getString(param1.attribute("type"));
         this.tracking = DataUtils.getString(param1.attribute("tracking"));
         this.blockInventoryClose = DataUtils.getBoolean(param1.attribute("blockClose"));
         if(param1.hasOwnProperty("parameters"))
         {
            params = new ParamList(XML(param1.parameters));
         }
         if(param1.hasOwnProperty("conditional"))
         {
            conditional = new ConditionalData(XML(param1.conditional));
         }
      }
   }
}

