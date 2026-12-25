package game.proxy
{
   public class GatewayConstants
   {
      
      public static const INVALID_CALL_ID:int = -1;
      
      public static const AMFPHP_DBERROR:int = 3;
      
      public static const AMFPHP_CHANGED:int = 4;
      
      public static const AMFPHP_UNCHANGED:int = 5;
      
      public static const AMFPHP_NOUSER:int = 6;
      
      public static const AMFPHP_SUCCESS:int = 7;
      
      public static const AMFPHP_NOITEM:int = 8;
      
      public static const AMFPHP_NOCREDIT:int = 9;
      
      public static const AMFPHP_NOREASON:int = 10;
      
      public static const AMFPHP_NOTNUM:int = 11;
      
      public static const AMFPHP_NODATA:int = 12;
      
      public static const AMFPHP_NOFIELD:int = 13;
      
      public static const AMFPHP_ALREADY_THERE:int = 14;
      
      public static const AMFPHP_RETURNED:int = 15;
      
      public static const AMFPHP_NOTDATE:int = 16;
      
      public static const AMFPHP_NOT_MEMBER:int = 17;
      
      public static const AMFPHP_EXPIRED_MEMBER:int = 18;
      
      public static const AMFPHP_EMAIL_ERROR:int = 19;
      
      public static const AMFPHP_NOISLAND:int = 20;
      
      public static const AMFPHP_UNDEFINED:int = 21;
      
      public static const AMFPHP_PROBLEM:int = 22;
      
      public static const AMFPHP_MISSING:int = 23;
      
      public static const AMFPHP_PROMO_INVALID:int = 24;
      
      public static const AMFPHP_PCODE_INVALID:int = 25;
      
      public static const AMFPHP_PCODE_VENDOR:int = 26;
      
      public static const AMFPHP_PCODE_EXPIRED:int = 27;
      
      public static const AMFPHP_PCODE_FUTURE:int = 28;
      
      public static const AMFPHP_PCODE_NONMEMBERS_ONLY:int = 29;
      
      public static const AMFPHP_PCODE_MEMBERS_ONLY:int = 30;
      
      public static const AMFPHP_PCODE_USED:int = 31;
      
      public static const AMFPHP_PCODE_USED_BY_USER:int = 32;
      
      public static const AMFPHP_CANNOT_CHANGE:int = 33;
      
      public static const AMFPHP_NOT_FOUND:int = 34;
      
      public static const AMFPHP_WRONG_TYPE:int = 35;
      
      public static const AMFPHP_NO_AVAILABLE_ITEM:int = 36;
      
      public static const AMFPHP_NO_FRIEND:int = 37;
      
      public static const AMFPHP_NOT_FRIEND:int = 38;
      
      public static const AMFPHP_INVALID_PARAM:int = 39;
      
      public static const AMFPHP_CANNOT_FRIEND_SELF:int = 40;
      
      public static const AMFPHP_UNVALIDATED_USER:int = 41;
      
      public static const AMFPHP_NOT_PARTIAL_USER:int = 42;
      
      public static const LOOKUP_FAILED:String = "lookup-failed";
      
      public static const AMFPHP_ITEM_GONE:int = 0;
      
      public static const AMFPHP_ITEM_NORMAL:int = 1;
      
      public static const AMFPHP_ITEM_RENTED:int = 2;
      
      public function GatewayConstants()
      {
         super();
      }
      
      public static function resultNameForCode(param1:int) : String
      {
         var _loc2_:Array = ["","","","database-error","changed","unchanged","no-such-user","success","no-such-item","insufficient-credit","no-such-reason-code","not-a-number","no-data","no-such-field","item-already-there","item-returned","not-a-date","notmember","expired","email-error","no-such-island","undefined-value-sent","problem","missing-param","no-such-promo","no-such-promo-code","wrong-vendor","code-expired","code-not-yet","code-for-nonmember","code-for-member","code-already-used","you-already-used-code","cannot-change-that","not-found","wrong-type","no-available-item","no-such-friend-login","not-friend","invalid-param","cannot-friend-yourself","user-not-validated","not-a-partial-user"];
         var _loc3_:String = _loc2_[param1];
         return _loc3_ ? _loc3_ : "lookup-failed";
      }
   }
}

