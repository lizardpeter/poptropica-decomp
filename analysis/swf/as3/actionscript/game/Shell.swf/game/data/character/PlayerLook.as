package game.data.character
{
   import game.util.DataUtils;
   import game.util.Utils;
   
   public class PlayerLook
   {
      
      public var gender:int;
      
      public var skinColor:Number;
      
      public var hairColor:Number;
      
      public var eyeState:String;
      
      public var marks:String;
      
      public var mouth:String;
      
      public var facial:String;
      
      public var hair:String;
      
      public var pants:String;
      
      public var shirt:String;
      
      public var overpants:String;
      
      public var overshirt:String;
      
      public var item:String;
      
      public var item2:String;
      
      public var pack:String;
      
      public var eyes:String;
      
      public function PlayerLook()
      {
         super();
      }
      
      public static function instanceFromJSON(param1:String) : PlayerLook
      {
         var _loc2_:PlayerLook = new PlayerLook();
         Utils.overlayObjectProperties(JSON.parse(param1),_loc2_);
         return _loc2_;
      }
      
      public function toString() : String
      {
         return "[PlayerLook: gender=" + gender + ", " + "skinColor=" + skinColor + ", " + "hairColor=" + hairColor + ", " + "eyeState=" + eyeState + ", " + "marks=" + marks + ", " + "mouth=" + mouth + ", " + "facial=" + facial + ", " + "hair=" + hair + ", " + "pants=" + pants + ", " + "shirt=" + shirt + ", " + "overpants=" + overpants + ", " + "overshirt=" + overshirt + ", " + "item=" + item + ", " + "item2=" + item2 + ", " + "pack=" + pack + ", " + "eyes=" + eyes + "]";
      }
      
      public function toJSONString() : String
      {
         return DataUtils.toPrunedJSONString(this);
      }
   }
}

